# 北京大学研究生学位论文模板 (PKU Thesis Template)

基于 `pkuthss` 文档类的北京大学研究生学位论文 LaTeX 模板，已现代化为
**XeLaTeX + ctex + chinesebst** 工具链（UTF-8 源文件，无需 GBK 转换）。

## 编译

需要一个较新的 TeX 发行版（如 TeX Live 2020+），包含 `ctex`、`xeCJK`、
`algorithm2e`、`multirow`、`standalone`/`tikz` 等宏包。

```sh
make          # 编译插图 + 正文，生成 thesis.pdf
make clean    # 清除中间文件
```

`make` 会依次执行：

1. `imgs/`  —— 生成校徽/校名图（`pkulogo`、`pkuword`，需要 Ghostscript `gs`）；
2. `figs`   —— 编译 `figures/*.tex` 独立插图为 PDF；
3. `doc`    —— `xelatex → bibtex → xelatex → xelatex` 四遍编译正文。

也可在编辑器中直接以 XeLaTeX 编译 `thesis.tex`。

## 目录结构

```
thesis.tex          主文件：封面信息 + 各章 \include
pkuthss.cls         文档类
pkuthss.def         文档类定义
chinesebst.bst      GB/T 7714 参考文献样式
Makefile            构建脚本
chaps/
  mydefs.tex        宏包加载与自定义命令（数学符号、定理环境、hyperref 等）
  abstract.tex      中文摘要
  eabstract.tex     英文摘要
  1.tex             第一章（绪论）—— 演示章节、脚注、引用、插图
  2.tex             第二章（研究方法）—— 演示公式、定义/定理、算法
  3.tex             第三章（实验与分析）—— 演示表格、多子图
  conclusion.tex    结论
  bib.bib           参考文献数据库（BibTeX）
  researchfruit.tex 攻读学位期间发表的学术论文
  thanks.tex        致谢
figures/
  example.tex       示例插图源文件（standalone + TikZ）
  example.pdf       编译产物
imgs/               校徽、校名图源文件（PostScript）
```

## 使用步骤

1. 在 `thesis.tex` 顶部填写封面信息（中英文标题、作者、学号、院系、专业、
   导师、关键词等）。
2. 在 `chaps/abstract.tex` 与 `chaps/eabstract.tex` 中撰写中英文摘要。
3. 按需增删章节：在 `chaps/` 下新建 `4.tex`、`5.tex` 等，并在 `thesis.tex`
   的 `\mainmatter` 区块用 `\include{chaps/4}` 引入。
4. 在 `chaps/bib.bib` 中添加参考文献条目，正文用 `\cite{key}` 引用。
5. 把插图放入 `figures/`（支持 PDF/PNG/JPG，或 `.tex` 独立 TikZ 图）。
6. `make` 编译。

## 模板演示了哪些功能

- 中英文双语封面与摘要；
- 自动目录、图表索引；
- 章/节/小节多级标题（`secnumdepth=3`）；
- 插图与表格的中英文双语题注（`\bicaption`）、交叉引用（`\label`/`\ref`）；
- 行内/独立/多行对齐公式（`amsmath`）；
- 定义/定理环境（按章编号）；
- 中文标题算法排版（`algorithm2e`）；
- 有序/无序列表、脚注；
- 跨行表格（`multirow`）、并排多子图（`minipage`）；
- GB/T 7714 中文参考文献（`chinesebst` + BibTeX）；
- 攻读学位期间成果、致谢等学位论文规范章节。

## 备注

工具链已从旧的 `pdflatex + gbk2uni + convlof` 流程迁移到 XeLaTeX，源文件
统一为 UTF-8，无需再做编码转换；`ccmap`、`CJKbookmarks` 等 pdfTeX 专用 hack
已移除，PDF 书签与 ToUnicode 由 XeLaTeX 原生处理。
