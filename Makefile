# Makefile biên dịch Thuyết minh NCKH Sinh viên (XeLaTeX + BibTeX)
MAIN      := main
BUILD_DIR := build
OUTPUT    ?= PPNCKH_MSSV1_MSSV2_MSSV3.pdf

.PHONY: all pdf export clean distclean

all: pdf

pdf:
	@mkdir -p $(BUILD_DIR)
	latexmk $(MAIN).tex
	@cp $(BUILD_DIR)/$(MAIN).pdf $(MAIN).pdf
	@echo "Đã biên dịch thành công: $(MAIN).pdf"

# Xuất file đúng quy định đặt tên nộp bài: make export OUTPUT=PPNCKH_3124...pdf
export: pdf
	@cp $(MAIN).pdf $(OUTPUT)
	@echo "Đã xuất file nộp bài: $(OUTPUT)"

clean:
	latexmk -C
	rm -rf $(BUILD_DIR)

distclean: clean
	rm -f $(MAIN).pdf PPNCKH_*.pdf
