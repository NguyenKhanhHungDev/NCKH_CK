# Khung LaTeX — Thuyết minh Đề tài NCKH Sinh viên (ĐH Sài Gòn)

Khung LaTeX chuẩn hóa cho đồ án cuối kỳ môn **Phương pháp nghiên cứu khoa học trong CNTT** (Khoa CNTT — Trường Đại học Sài Gòn), tuân thủ:
- Biểu mẫu `Thuyet minh de tai NCKHSV 2025.docx` (đầy đủ 16 mục + khung ký xác nhận).
- Trang bìa chuẩn có khung viền và logo Trường Đại học Sài Gòn.
- Trích dẫn tài liệu tham khảo tự động đúng **chuẩn học thuật IEEE** (`BibTeX` + `IEEEtran`, tương thích cả máy cục bộ lẫn Overleaf).

## Cấu trúc thư mục

```text
.
├── main.tex                          # File chính
├── config/
│   ├── preamble.tex                  # Cấu hình font, căn lề, IEEE, macro checkbox
│   └── metadata.tex                  # Thông tin đề tài, nhóm SV, GVHD, ngày tháng
├── sections/
│   ├── 00_bia.tex                    # Trang bìa
│   ├── 01_thong_tin_chung.tex        # Quốc hiệu, Tiêu ngữ, Mục 1–7
│   ├── 02_tong_quan_cap_thiet.tex    # Mục 8–9
│   ├── 03_muc_tieu_pham_vi_pp.tex    # Mục 10–12
│   ├── 04_noi_dung_tien_do_sp.tex    # Mục 13–15
│   └── 05_kinh_phi_xac_nhan.tex      # Mục 16 & phần ký xác nhận
├── assets/
│   └── logo_sgu.png                  # Logo Trường Đại học Sài Gòn
├── references.bib                    # Tài liệu tham khảo (chuẩn IEEE)
├── .latexmkrc                        # Cấu hình biên dịch XeLaTeX + BibTeX
└── Makefile                          # Lệnh build nhanh
```

## Cách sử dụng

1. **Điền thông tin đề tài & nhóm:** Mở `config/metadata.tex`, cập nhật tên đề tài, thông tin 3 thành viên, GVHD và bỏ dấu `%` ở đúng ô `Lĩnh vực nghiên cứu` và `Loại đề tài`.
2. **Viết nội dung từng mục:** Mở các file trong `sections/`, thay thế các đoạn `\placeholder{...}` bằng nội dung thật.
3. **Thêm tài liệu tham khảo IEEE:** Thêm các mục BibTeX vào `references.bib` và trích dẫn trong bài bằng `\cite{key}`.
4. **Biên dịch ra PDF:**
   ```bash
   make
   ```
   Xuất đúng tên file nộp bài theo quy định (`PPNCKH_MSSV1_MSSV2_MSSV3.pdf`):
   ```bash
   make export OUTPUT=PPNCKH_MSSV1_MSSV2_MSSV3.pdf
   ```
