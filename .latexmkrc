# latexmk 配置 —— 在本目录下直接运行 `latexmk` 即可完整编译
# vim: set ft=perl:

# xelatex -> xdvipdfmx
$pdf_mode = 5;
$xelatex  = 'xelatex -synctex=1 -shell-escape -file-line-error -interaction=nonstopmode %O %S';
$xdvipdfmx = 'xdvipdfmx -q -E -o %D %O %S';

# 有 .bib 就自动处理参考文献（njuthesis 用 biblatex + biber）
$bibtex_use = 2;

# 不带参数时默认编译 main.tex
@default_files = ('main.tex');

# 连续编译失败 3 次就停，避免死循环
$max_repeat = 5;

# 中间产物清理后缀
$clean_ext = 'synctex.gz run.xml bbl-SAVE-ERROR xdv loe lol lof thm out toc bcf blg';

$show_time = 1;
