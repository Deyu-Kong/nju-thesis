# 论文工程

南京大学学位论文写作目录，基于 [njuthesis](https://github.com/nju-lug/NJUThesis) v1.5.1。

## 编译

```bash
latexmk -xelatex main.tex     # 完整编译（推荐）
latexmk -c                    # 清理中间文件
```

Windows 下也可以直接双击 `build.cmd`（`build.cmd clean` 清理）。

VS Code 里装 LaTeX Workshop，保存即编译，`Ctrl+Alt+V` 看 PDF，`Ctrl+Alt+J` 正反向跳转。

## 目录

```
thesis/
├── main.tex                 主控文件：文档类选项、宏包、\include 各章
├── njuthesis-setup.def      个人信息、参考文献、图片路径
├── refs.bib                 参考文献库
├── chapters/
│   ├── 01-introduction.tex          绪论
│   ├── 02-related-work.tex          相关工作
│   ├── 03-internal-state-signals.tex 内部状态信号提取   ← 主线一
│   ├── 04-resource-allocation.tex   资源分配决策       ← 主线二
│   ├── 05-compute-decision.tex      推理计算决策       ← 主线三
│   ├── 06-evaluation.tex            系统实现与实验
│   └── 07-conclusion.tex            总结与展望
├── _template/               上游模板 clone（不纳入版本库，可删）
├── figures/                 图片（已在 setup.def 里加入搜索路径）
├── .latexmkrc
└── .vscode/settings.json    LaTeX Workshop 配置
```

## 首次使用要改的地方

1. `main.tex` 开头的 `type = master` → 确认是硕士/博士/本科
2. `njuthesis-setup.def` 里所有 `TODO` 占位符：题目、姓名、学号、院系、专业、导师
3. `main.tex` 里的 `\usepackage` 按需保留，不用的一律删掉（少一个宏包少一类冲突）

## 踩过的坑（别重踩）

**`\njusetup` 里不要留空值。** 写 `supervisor = {}` 这类空串会让模板在封面排版处
死循环：编译卡住、CPU 占满、日志停止增长，看起来像卡死。信息没定就填可见的占位符
（`{学号}`、`{院系}`），定稿再替换。

**`\documentclass[...]` 方括号内不能有空行。** 空行等于 `\par`，会中断选项解析，
报 `Paragraph ended before \@fileswith@ptions was complete`。

**模板需要 4 个校徽校名 PDF**（`nju-emblem-*.pdf`、`nju-name-*.pdf`），已放在本目录，
不要删。它们的来源是 `_template/source/`。

**首次编译慢是正常的。** MiKTeX basic 版会在编译时按需下载宏包并重建文件名数据库，
CPU 占满、日志不动，等几分钟到十几分钟即可，不是卡死。

**已知无害警告：**
- `You have requested release 2026/06/01 of LaTeX` —— ctex 2.6.5 期望更新的内核，
  当前 MiKTeX 25.12 内核是 2025-11-01，能正常工作，升级发行版后自动消失
- `Empty bibliography` —— 正文还没有 `\cite`，引了文献就没了

## 版本控制

本目录是独立 git 仓库。建议：

```bash
git init
git add .
git commit -m "初始化论文工程"
# 之后每写完一节就提交一次，粒度以"能编译通过"为准
```

想备份到 GitHub 就 `git remote add origin git@github.com:<用户名>/<仓库名>.git`，**建议设为私有仓库**。

## 参考

- 用户手册：http://mirrors.ctan.org/macros/unicodetex/latex/njuthesis/njuthesis.pdf
- 模板源码（上游 clone）：`_template/`，可 `git -C _template pull` 追更新。
  `examples/`、`test/`、`llmdoc/` 和 `template/njuthesis-sample.*` 已删除（示例文件，用不到）；
  真需要时重新 clone 一份 NJUThesis 即可，不必在论文仓库里留副本
