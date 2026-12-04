# 论文工程

南京大学学位论文写作目录，基于 [njuthesis](https://github.com/nju-lug/NJUThesis) v1.5.1。

## 编译

```bash
latexmk -xelatex main.tex     # 完整编译（推荐）
latexmk -c                    # 清理中间文件
```

Windows 下也可以直接双击 `build.cmd`（`build.cmd clean` 清理，`build.cmd wordcount` 统计字数）。

VS Code 安装 LaTeX Workshop 后保存即编译，`Ctrl+Alt+V` 预览 PDF，`Ctrl+Alt+J` 正反向跳转。

## 目录结构

```
thesis/
├── main.tex                 主控文件（文档类选项、宏包、\include 各章）
├── njuthesis-setup.def      个人信息、封面配置、参考文献与图片路径
├── refs.bib                 参考文献库
├── chapters/                各章正文（具体章节组织以 main.tex 为准）
├── figures/                 图片目录（已在 njuthesis-setup.def 加入搜索路径）
├── _template/               上游模板参考 clone（已被 .gitignore 忽略）
├── .latexmkrc
└── .vscode/settings.json    LaTeX Workshop 配置
```

## 注意事项与踩坑记录

- **`\njusetup` 内不要留空值**：写成 `supervisor = {}` 等空串会导致模板封面排版死循环；未定字段请填可见占位符。
- **`\documentclass[...]` 方括号内不能有空行**：空行会被解析为 `\par` 并中断选项解析。
- **保留根目录 4 个校徽校名 PDF**（`nju-emblem-*.pdf`、`nju-name-*.pdf`），它们由 `_template/source/` 拷贝而来，编译封面时必需。
- **首次编译耗时较长属正常现象**：MiKTeX basic 会在首次编译时按需下载宏包并更新文件名数据库。
- **已知无害警告**：
  - `You have requested release 2026/06/01 of LaTeX`：`ctex` 期望更新的内核，不影响正常编译。
  - `Empty bibliography`：正文尚未添加 `\cite` 时出现，引用文献后自动消失。

## 参考

- 用户手册：http://mirrors.ctan.org/macros/unicodetex/latex/njuthesis/njuthesis.pdf
- 上游模板源码（tag `v1.5.1`）：`_template/`
