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

Tài liệu:

- [docs/i2c_min.html](docs/i2c_min.html): đặc tả và kết quả của bản tối giản này (v0.3).
- [docs/ban_day_du/01_spec.html](docs/ban_day_du/01_spec.html): spec v1.0 của bản đầy đủ (`../i2c`), gồm yêu cầu, nguồn trích dẫn và lý do từng quyết định.
- [docs/ban_day_du/02_arch.html](docs/ban_day_du/02_arch.html), [bản PDF](docs/ban_day_du/02_arch.pdf): kiến trúc bản đầy đủ, gồm sơ đồ khối, vai trò từng module và lưu đồ hoạt động.

Hai tài liệu của bản đầy đủ chép từ `../i2c/docs/`; link qua lại giữa chúng đã đổi sang file cạnh bên.
Bản tối giản trước đó (thanh ghi DIV, không ngắt) lưu ở [_archive/2026-12-03_ban_div](_archive/2026-12-03_ban_div/).

| Bước | Kết quả |
|---|---|
| RTL | 6 module, 714 dòng, lint Verilator sạch |
| Mô phỏng RTL | 20/20 bài TC-01..TC-20 PASS, 0 vi phạm timing, 111 lệnh đúng quy ước kết thúc, 6/6 lỗi cài bị bắt |
| Tổng hợp Yosys sky130 | 1 515 cell, 263 flip-flop, 14 057 µm², 0 latch |
| STA 50 MHz | setup xấu nhất +4,18 ns (ss), hold xấu nhất +0,22 ns (ff) |
| GLS | 20/20 bài PASS trên netlist |

Chạy lại:

```bash
./sim/run.sh
```

```bash
./synth/run.sh
```

```bash
./synth/sta.sh
```

```bash
./synth/gls.sh
```
