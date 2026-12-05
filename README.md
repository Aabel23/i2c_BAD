# Lõi I2C master tối giản (nhánh của `../i2c`)

Bản tối giản của đồ án, làm theo bản nháp "Đặc tả thiết kế lõi IP I2C Master (v0.1)" của nhóm: CPU ra lệnh
từng byte (STA, STO, WR, RD, NACK, RECOVER), PRESCALE, TIMEOUT tính bằng chu kỳ pclk, cờ FLAGS ghi 1 để xóa,
INT_EN và ngắt mức, soft reset, CMD_REJ, bộ lọc gai bật tắt được, tự gỡ bus (AUTO_REC), phân xử nhiều master.
Đủ FR-01..FR-16 của bản nháp. Những chỗ bản tối giản không làm được (mục 11 của tài liệu) là lý do nâng cấp
lên bản đầy đủ ở `../i2c`.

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

- [docs/i2c_min.html](docs/i2c_min.html): đặc tả và kết quả của bản tối giản này (v0.3).
- [docs/testbench.html](docs/testbench.html): cấu trúc testbench, mô tả từng bài TC-01..TC-22, độ phủ chức năng, lỗi cài thử, kiểm chứng hình thức.
- [docs/rang_buoc_timing.html](docs/rang_buoc_timing.html): ràng buộc timing `synth/i2c_min.sdc`, cách tính từng con số, kết quả STA ba góc, việc bàn giao cho backend. Số liệu trong tài liệu này là của netlist trước lần sửa ngày 05/12; sẽ cập nhật ở bước sửa DRV.
- [docs/ban_day_du/01_spec.html](docs/ban_day_du/01_spec.html): spec v1.0 của bản đầy đủ (`../i2c`), gồm yêu cầu, nguồn trích dẫn và lý do từng quyết định.
- [docs/ban_day_du/02_arch.html](docs/ban_day_du/02_arch.html), [bản PDF](docs/ban_day_du/02_arch.pdf): kiến trúc bản đầy đủ, gồm sơ đồ khối, vai trò từng module và lưu đồ hoạt động.

Hai tài liệu của bản đầy đủ chép từ `../i2c/docs/`; link qua lại giữa chúng đã đổi sang file cạnh bên.
Bản tối giản trước đó (thanh ghi DIV, không ngắt) lưu ở [_archive/2026-12-03_ban_div](_archive/2026-12-03_ban_div/).

Thư mục:

```
rtl/            6 module Verilog, filelist.f (thứ tự biên dịch)
tb/             testbench, bộ đo độ phủ, script kiểm chứng run_*.sh
tb/formal/      file SymbiYosys cho kiểm chứng hình thức
log/rtl/        nhật ký lint, mô phỏng, lỗi cài thử, hình thức
synth/          ràng buộc timing, script tổng hợp, STA, GLS, netlist và báo cáo
docs/           tài liệu
```

| Bước | Kết quả |
|---|---|
| RTL | 6 module, 722 dòng (chưa kể khối thuộc tính hình thức), lint Verilator `-Wall` sạch |
| Mô phỏng RTL | 22/22 bài TC-01..TC-22 PASS, 0 vi phạm timing giao thức, 126 lệnh đúng quy ước kết thúc |
| Độ phủ chức năng | 62/62 mục |
| Lỗi cài thử | 9/9 bị bắt |
| Kiểm chứng hình thức | 5 tính chất (thả bus, kết thúc lệnh) chứng minh cho mọi chuỗi đầu vào; tìm được vết tới 4 cờ lỗi (ARB_LOST, TIMEOUT, BUS_STUCK, REC_DONE) |
| Tổng hợp Yosys sky130 | theo ràng buộc timing và danh sách cell của PDK: 1 589 cell, 263 flip-flop, 17 752 µm², 0 latch |
| STA 50 MHz | theo `synth/i2c_min.sdc`: setup xấu nhất +4,12 ns (ss), hold xấu nhất +0,034 ns (ff), recovery và removal đạt; còn vi phạm DRV ở net `presetn` (lái thẳng 263 flop) và một net chạm đúng giới hạn 0,75 ns |
| GLS | 22/22 bài PASS trên netlist |

Chạy lại, từ thư mục gốc:

```bash
tb/run_rtl.sh
```

```bash
tb/run_mutants.sh
```

```bash
tb/run_formal.sh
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
