# Thuyết minh Đề tài NCKH Sinh viên — Môn PPNCKH trong CNTT (ĐH Sài Gòn)

Dự án LaTeX hoàn chỉnh cho đồ án cuối kỳ môn **Phương pháp nghiên cứu khoa học trong CNTT** (Khoa Công nghệ thông tin — Trường Đại học Sài Gòn).

- **Đề tài:** *Nhận thức và thái độ của sinh viên tại TP. Hồ Chí Minh đối với việc ứng dụng AI trong học tập.*
- **Nhóm thực hiện (5 thành viên):** Nguyễn Khánh Hưng (Chủ nhiệm), Bùi Hoàng Việt, Phạm Lê Tấn Phát, Nguyễn Phúc Thắng, Võ Ngọc Minh Châu.
- **Chuẩn trình bày:** Đúng biểu mẫu *Thuyết minh đề tài NCKH cấp trường của sinh viên* (16 mục, cỡ chữ `13pt`, giãn dòng `1.15`, trang bìa có logo SGU và khung ký xác nhận), trích dẫn đầy đủ theo **chuẩn học thuật IEEE** trong Mục 8a/8b (kèm `references.bib` lưu trữ).

---

## 1. Cấu trúc thư mục

```text
.
├── main.tex                          # File gốc ghép toàn bộ báo cáo
├── main.pdf                          # Bản PDF đã biên dịch sẵn
├── config/
│   ├── preamble.tex                  # Cấu hình giấy A4, căn lề, font tiếng Việt, IEEE
│   └── metadata.tex                  # Thông tin đề tài, 5 thành viên, GVHD, ngày tháng
├── sections/
│   ├── 00_bia.tex                    # Trang bìa có khung viền & logo SGU
│   ├── 01_thong_tin_chung.tex        # Quốc hiệu, Tiêu ngữ, Mục 1–7
│   ├── 02_tong_quan_cap_thiet.tex    # Mục 8–9
│   ├── 03_muc_tieu_pham_vi_pp.tex    # Mục 10–12
│   ├── 04_noi_dung_tien_do_sp.tex    # Mục 13–15
│   └── 05_kinh_phi_xac_nhan.tex      # Mục 16 (Kinh phí) & Khung ký xác nhận
├── assets/
│   └── logo_sgu.png                  # Logo Trường Đại học Sài Gòn
├── .vscode/
│   ├── settings.json                 # Cấu hình tự động XeLaTeX + BibTeX cho VS Code
│   └── extensions.json               # Gợi ý cài extension LaTeX Workshop
├── references.bib                    # Bản lưu BibTeX của 10 tài liệu tham khảo chuẩn IEEE
├── .latexmkrc                        # Cấu hình biên dịch XeLaTeX + BibTeX
└── Makefile                          # Lệnh biên dịch & xuất file nộp bài nhanh
```

---

## 2. Cần cài đặt những gì để dùng & mở LaTeX trên VS Code?

Dự án dùng **XeLaTeX** để hiển thị dấu tiếng Việt mượt mà (cỡ chữ `13pt`, giãn dòng `1.15` theo mẫu SGU). Để chỉnh sửa và xem trực tiếp PDF trong **VS Code**, bạn cần cài **3 thứ**:

### Bước 1: Cài bộ biên dịch LaTeX (chọn theo hệ điều hành)

#### Cách A — Linux (Arch / Ubuntu / Debian) — gọn nhẹ với TinyTeX *(đang dùng trên máy này)*
1. Cài **TinyTeX** (nhẹ ~200MB, không cần tải TeX Live 4GB):
   ```bash
   wget -qO- "https://yihui.org/tinytex/install-bin-unix.sh" | sh
   ```
   *(Mở lại terminal để nhận lệnh `xelatex`, `bibtex`, `latexmk`, `tlmgr` trong `PATH`.)*
2. Cài thêm các gói LaTeX mà dự án sử dụng:
   ```bash
   tlmgr install latexmk fontspec polyglossia geometry setspace amsmath \
     xcolor tools multirow makecell enumitem pgf fancyhdr url \
     hyperref etoolbox koma-script
   ```
3. Cài font **Liberation Serif** (tương đương Times New Roman, hỗ trợ đầy đủ tiếng Việt) và `perl` (cho `latexmk`):
   - **Arch Linux / Manjaro:**
     ```bash
     sudo pacman -S ttf-liberation perl make
     ```
   - **Ubuntu / Debian:**
     ```bash
     sudo apt update && sudo apt install -y fonts-liberation perl make
     ```

*(Ngoài ra trên Linux bạn cũng có thể cài `texlive` đầy đủ từ kho gói của distro nếu không muốn dùng TinyTeX.)*

#### Cách B — Windows
1. Cài **TeX Live** (https://tug.org/texlive/) hoặc **MiKTeX** (https://miktex.org/download — nhớ bật chế độ *Install missing packages on-the-fly: Yes*).
2. Cài **Strawberry Perl** (https://strawberryperl.com/) nếu muốn dùng `latexmk` *(nếu không cài Perl, vẫn chạy bình thường bằng công thức số 2 `XeLaTeX + BibTeX (không cần latexmk)` trong VS Code)*.
3. **Font chữ trên Windows:** Mở `config/preamble.tex`, nếu máy chưa cài `Liberation Serif` thì đổi dòng `\setmainfont{Liberation Serif}` thành:
   ```latex
   \setmainfont{Times New Roman}
   ```

#### Cách C — macOS
1. Cài **MacTeX** (`brew install --cask mactex`) hoặc **TinyTeX** (cùng lệnh như Linux ở trên).
2. Nếu chưa có `Liberation Serif`, đổi `\setmainfont{Liberation Serif}` trong `config/preamble.tex` thành `\setmainfont{Times New Roman}`.

---

### Bước 2: Cài Extension trên VS Code
1. Mở **VS Code** → vào mục **Extensions** (`Ctrl + Shift + X`).
2. Tìm và cài extension: **LaTeX Workshop** (tác giả: `James Yu`, mã: `James-Yu.latex-workshop`).
   *(Khi mở thư mục này bằng VS Code, cửa sổ sẽ tự hiện thông báo gợi ý cài **LaTeX Workshop** nhờ file `.vscode/extensions.json`.)*

### Bước 3: Kiểm tra cài đặt đã nhận chưa
Mở Terminal trong VS Code (`Ctrl + ~`) và chạy:
```bash
xelatex --version
bibtex --version
latexmk --version
```
Nếu cả 3 lệnh đều hiện phiên bản là đã sẵn sàng.

---

## 3. Cách mở, chỉnh sửa và xem PDF trực tiếp trên VS Code

Dự án đã có sẵn file `.vscode/settings.json` cấu hình sẵn **XeLaTeX + BibTeX** và tự biên dịch khi lưu.

1. **Mở dự án:** Mở thư mục `NCKH_CK` bằng VS Code (`File` → `Open Folder...`).
2. **Mở file gốc:** Mở `main.tex` (hoặc bất kỳ file nào trong `config/`, `sections/`).
3. **Biên dịch ra PDF:**
   - **Cách nhanh nhất:** Chỉ cần nhấn **`Ctrl + S`** để lưu — **LaTeX Workshop** sẽ tự động biên dịch (nhờ `autoBuild.run: onSave`).
   - Hoặc nhấn tổ hợp phím **`Ctrl + Alt + B`** (hoặc bấm biểu tượng **▶ Build LaTeX project** ở góc trên bên phải).
   - *Mẹo cho Windows không có `latexmk`:* Mở biểu tượng **TeX** ở thanh công cụ bên trái → `Build LaTeX project` → chọn **`Recipe: XeLaTeX + BibTeX (không cần latexmk)`**.
4. **Mở xem PDF song song ngay trong VS Code:**
   - Nhấn tổ hợp phím **`Ctrl + Alt + V`** (hoặc bấm biểu tượng **View LaTeX PDF** ở góc trên bên phải).
   - File PDF sẽ mở ở tab bên cạnh và **tự động cập nhật** mỗi lần bạn lưu file `.tex`.
   - **Nhảy nhanh giữa code và PDF (SyncTeX):**
     - Từ code `.tex` → PDF: nhấn `Ctrl + Alt + J`.
     - Từ PDF → dòng code `.tex`: giữ `Ctrl` + click chuột trái vào vị trí cần sửa trên PDF.

---

## 4. Cách chạy bằng dòng lệnh (Terminal) & xuất file nộp bài

Khi muốn cập nhật file `main.pdf` ở thư mục gốc (vì VS Code xuất vào `build/main.pdf`):

```bash
# Biên dịch và tự động chép ra main.pdf ở thư mục gốc
make

# Xuất file PDF theo đúng cú pháp đặt tên nộp bài của môn học
make export OUTPUT=PPNCKH_MSSV1_MSSV2_MSSV3.pdf

# Dọn sạch thư mục tạm build/
make clean
```

*(Nếu không có `make`, chỉ cần chạy trực tiếp `latexmk main.tex`, file PDF nằm tại `build/main.pdf`.)*

---

## 5. Cách chỉnh sửa nhanh thông tin nhóm & nội dung

- **Điền lớp, SĐT, email, GVHD, ngày nộp:** Chỉ cần sửa trong `config/metadata.tex` (tự cập nhật đồng bộ từ trang bìa đến nội dung).
- **Sửa nội dung từng mục:** Chỉnh trực tiếp các file tương ứng trong thư mục `sections/`.
- **Thêm/sửa tài liệu tham khảo IEEE:** Chỉnh danh mục `[1]`–`[5]` (trong nước) và `[6]`–`[10]` (ngoài nước) trong `sections/02_tong_quan_cap_thiet.tex` (đồng bộ với bản lưu `references.bib`).

---

## 6. Cách thay thế không cần cài đặt (Overleaf)

Nếu thành viên trong nhóm không muốn cài LaTeX trên máy:
1. Nén toàn bộ thư mục dự án thành file `.zip` rồi tải lên **Overleaf** (`New Project` → `Upload Project`).
2. Vào **Menu** (góc trên bên trái Overleaf) → mục **Compiler** đổi từ `pdfLaTeX` sang **`XeLaTeX`**.
3. Nhấn **Recompile** để xem và tải file PDF.
