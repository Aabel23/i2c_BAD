# Lõi I2C master tự gỡ bus

Thiết kế chính của đồ án, làm theo bản nháp "Đặc tả thiết kế lõi IP I2C Master (v0.1)" của nhóm: CPU ra lệnh
từng byte (STA, STO, WR, RD, NACK, RECOVER), PRESCALE, TIMEOUT tính bằng chu kỳ pclk, cờ FLAGS ghi 1 để xóa,
INT_EN và ngắt mức, soft reset, CMD_REJ, bộ lọc gai bật tắt được, tự gỡ bus (AUTO_REC), phân xử nhiều master.
Đủ 16 yêu cầu chức năng của bản nháp. Những chỗ lõi chưa làm được và hướng khắc phục nằm ở mục 11 của đặc tả.

Bản 0.3 thêm bốn cải tiến so với bản nháp (mục 12 của tài liệu), để lõi không bao giờ giữ bus vô hạn:

- Gặp NACK sau `WR` thì lõi tự phát STOP, kết thúc với `DONE` + `NACK`.
- Ghi 0 vào `TIMEOUT` bị bỏ qua, nên không tắt được timeout.
- Lõi giữ bus mà CPU không ra lệnh trong `TIMEOUT` chu kỳ thì tự phát STOP và bật `TIMEOUT`.
- Mỗi xung gỡ bus là một lần thử STOP; dừng ngay khi SDA lên, tối đa 9 lần.

`VERSION` đọc ra `0x0000_0002` để phần mềm biết lõi đã khác bản nháp v0.1.

Ngày 05/12/2026 thêm một sửa lỗi (mục 12.5 của tài liệu): STOP được tính là thành công nếu SDA lên bất kỳ lúc
nào trong khoảng nghỉ sau STOP. Bản cũ chỉ đọc SDA một lần, 1 tick sau khi thả, nên ở `PRESCALE` nhỏ trên bus
lên chậm thì một STOP đúng vẫn bị báo `ARB_LOST`.

Tài liệu:

- [docs/i2c_min.html](docs/i2c_min.html): đặc tả và kết quả của lõi (v0.3).
- [docs/testbench.html](docs/testbench.html): cấu trúc testbench, mô tả từng bài TC-01..TC-22, độ phủ chức năng, lỗi cài thử.
- [docs/bao_cao/bao_cao.pdf](docs/bao_cao/bao_cao.pdf): báo cáo seminar LaTeX (nguồn `docs/bao_cao/bao_cao.tex`, biên dịch bằng XeLaTeX), số liệu cuối cùng.
- [docs/rang_buoc_timing.html](docs/rang_buoc_timing.html): ràng buộc timing `synth/i2c_min.sdc`, cách tính từng con số, kết quả STA ba góc, việc bàn giao cho backend. Số liệu trong tài liệu này là của netlist ngày 04/12, chưa có cây buffer reset; số mới nằm trong báo cáo.
- [docs/ban_day_du/01_spec.html](docs/ban_day_du/01_spec.html): spec v1.0 của thiết kế trước có FIFO (`../i2c`), giữ để tham khảo cho hướng phát triển.
- [docs/ban_day_du/02_arch.html](docs/ban_day_du/02_arch.html), [bản PDF](docs/ban_day_du/02_arch.pdf): kiến trúc của thiết kế trước đó, cùng mục đích tham khảo.

Hai tài liệu đó chép từ `../i2c/docs/`; link qua lại giữa chúng đã đổi sang file cạnh bên.
Phiên bản đầu của lõi này (thanh ghi DIV, không ngắt) lưu ở [_archive/2026-12-03_ban_div](_archive/2026-12-03_ban_div/).

Thư mục:

```
rtl/            6 module Verilog, filelist.f (thứ tự biên dịch)
tb/             testbench, bộ đo độ phủ, script kiểm chứng run_*.sh
log/rtl/        nhật ký lint, mô phỏng, lỗi cài thử
synth/          ràng buộc timing, tổng hợp, cây buffer, sửa luật thiết kế, STA, GLS, netlist
docs/           tài liệu
```

| Bước | Kết quả |
|---|---|
| RTL | 6 module, 765 dòng, lint Verilator `-Wall` sạch |
| Mô phỏng RTL | 22/22 bài TC-01..TC-22 PASS, 0 vi phạm timing giao thức, 126 lệnh đúng quy ước kết thúc |
| Độ phủ chức năng | 62/62 mục |
| Lỗi cài thử | 9/9 bị bắt |
| Tổng hợp | Yosys theo ràng buộc timing và danh sách cell của PDK, rồi cây buffer cho net fanout lớn (`synth/fanout_tree.py`) và sửa luật thiết kế bằng OpenROAD (`synth/repair.tcl`): 1 624 cell, 263 flip-flop, 18 036 µm², 0 latch |
| STA 50 MHz | theo `synth/i2c_min.sdc`: setup xấu nhất +4,23 ns (ss), hold xấu nhất +0,034 ns (ff), recovery và removal đạt, 0 vi phạm luật thiết kế ở ba góc; Fmax 63 MHz ở ss; công suất ước lượng 0,98 mW ở tt |
| GLS | 22/22 bài PASS trên netlist |

Công cụ: Verilator 5.053 (lint), Icarus Verilog 14.0 (mô phỏng RTL và netlist), Yosys 0.69 (tổng hợp),
OpenROAD 26Q4 gồm OpenSTA (sửa luật thiết kế, STA), PDK sky130A.

Chạy lại, từ thư mục gốc:

```bash
tb/run_rtl.sh
```

```bash
tb/run_mutants.sh
```

```bash
synth/run.sh
```

```bash
synth/sta.sh
```

```bash
synth/sweep.sh
```

```bash
synth/gls.sh
```
