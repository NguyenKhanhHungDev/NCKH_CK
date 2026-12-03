$pdf_mode = 5;          # Sử dụng xelatex
$xelatex = 'xelatex -interaction=nonstopmode -halt-on-error -synctex=1 %O %S';
$bibtex  = 'bibtex %O %B';
$bibtex_use = 2;
$out_dir = 'build';
