# Lõi I2C master tối giản (nhánh của `../i2c`)

Bản cắt gọn của lõi I2C chống treo bus. Mục đích: bỏ đi càng nhiều càng tốt để xem lõi còn giải được bài toán
bus treo không, và ghi lại chỗ nào bắt đầu thiếu. Những chỗ thiếu là lý do nâng cấp lên bản đầy đủ ở `../i2c`.

Còn lại: CPU ra lệnh từng byte (STA, WR, RD, NACK, STO, RECOVER), timeout cho mọi lần chờ, gỡ SDA kẹt bằng tối đa
9 xung khi CPU ra lệnh, phân xử và đồng bộ clock khi có nhiều master. Đã bỏ: FIFO, lệnh cả giao dịch, ngắt,
tự gỡ trong START, gỡ mức 2, giám sát khi rảnh, PSLVERR, thanh ghi timing riêng.

Tài liệu: [docs/i2c_min.html](docs/i2c_min.html) (đặc tả và kiến trúc gộp một trang).

| Bước | Kết quả |
|---|---|
| RTL | 6 module, 609 dòng, lint Verilator sạch |
| Mô phỏng RTL | 16/16 bài V-01..V-16 PASS, 0 vi phạm timing, 3/3 lỗi cài bị bắt |
| Tổng hợp Yosys sky130 | 1 291 cell, 214 flip-flop, 11 592 µm², 0 latch |
| STA 50 MHz | setup xấu nhất +4,54 ns (ss), hold xấu nhất +0,22 ns (ff) |
| GLS | 16/16 bài PASS trên netlist |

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
