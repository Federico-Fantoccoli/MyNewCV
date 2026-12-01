# Run latexmk from the repository root so input and image paths are consistent.
$pdf_mode = 4;    # build with LuaLaTeX
$lualatex = 'lualatex -interaction=nonstopmode -halt-on-error -file-line-error -synctex=1 %O %S';
$aux_dir = 'build';   # logs and temporary files
$out_dir = '.';       # cv.pdf goes next to cv.tex, so it can be committed
@default_files = ('cv.tex');
