\NeedsTeXFormat{LaTeX2e}[1995/12/01]
\ProvidesClass{pkuthss}
  [2026/06/17 v2.0 Peking University
   dissertation document class (XeLaTeX/ctex 2.x modernized)]

% Modernized for TeX Live 2026: XeLaTeX + ctex 2.x + xeCJK, UTF-8 sources.
% The legacy [GB] option (GBK encoding) is obsolete and silently ignored.
\DeclareOption{GB}{}% no-op: sources are UTF-8 under XeLaTeX now
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

\if@twoside
\LoadClass[a4paper,fntef,fancyhdr,zihao=-4,UTF8]{ctexbook}
\else
\LoadClass[a4paper,fntef,fancyhdr,zihao=-4,UTF8,oneside]{ctexbook}
\fi

\RequirePackage{ifpdf}
\RequirePackage{graphicx}
\RequirePackage{geometry}
\RequirePackage{xeCJKfntef}% provides \CJKunderline under XeLaTeX

\geometry{a4paper,centering,height=240mm,width=150mm,%
          includeheadfoot,headheight=12.65pt}

% bicaption
\def\bicaption{%
  \@ifnextchar[%]
    {\@bicaption}
    {\@@bicaption}}
%
\def\@bicaption[#1]#2#3{%
  \begingroup
    \caption[#1]{#2}
    % \vskip -\abovecaptionskip
    % \vskip -\belowcaptionskip
    \contcaption{#3}
  \endgroup}
%
\def\@@bicaption#1#2{%
  \begingroup
    \caption{#1}
    % \vskip -\abovecaptionskip
    % \vskip -\belowcaptionskip
    \contcaption{#2}
  \endgroup}
%
\newcommand{\contcaption}{%
  \addtocounter{\@captype}{\m@ne}%
  \refstepcounter{\@captype}%
  \@contcaption\@captype}
%
\long\def\@contcaption#1#2{%
  \par
  \begingroup
    \@parboxrestore
    \normalsize
    \def\tablename{Table}
    \def\figurename{Fig.}
    \@makecaption{\csname fnum@#1\endcsname}{\ignorespaces #2}\par
  \endgroup}         


\def\@bfdottedtocline#1#2#3#4#5{%
\ifnum #1>\c@tocdepth \else
  \vskip \z@ \@plus.2\p@
  {\leftskip #2\relax \rightskip \@tocrmarg \parfillskip -\rightskip
   \parindent #2\relax\@afterindenttrue
   \interlinepenalty\@M
   \leavevmode \bfseries
   \@tempdima #3\relax
   \advance\leftskip \@tempdima \null\nobreak\hskip -\leftskip
   {#4}\normalfont\nobreak
   \leaders\hbox{$\m@th
      \mkern \@dotsep mu\hbox{.}\mkern \@dotsep
      mu$}\hfill
   \nobreak
   \hb@xt@\@pnumwidth{\hfil\normalfont \normalcolor #5}%
   \par}%
\fi}

\newcommand{\newtableofcontents}{
  \thesisclearpage
  \makeatletter
  \def\@dotsep{0.1}
  \renewcommand*\l@chapter{\@bfdottedtocline{0}{0em}{1.5em}}  
  \makeatother
  \tableofcontents
  \addcontentsline{toc}{chapter}{\contentsname}}
        
\newcommand{\listoffigtabs}{
  \thesisclearpage
  \renewcommand{\listfigurename}{\bf\heiti\listfigstabsname}
  \makeatletter
  \renewcommand\ext@table{lof}
  \makeatother
  \listoffigures
  \addcontentsline{toc}{chapter}{\listfigurename}}

\setlength{\parskip}{0.5ex plus 0.25ex minus 0.25ex}
\renewcommand{\baselinestretch}{1.5}
\renewcommand{\floatpagefraction}{0.80}
\ctexset{
  chapter/format = {\bf\heiti\zihao{-3}\centering},
  chapter/beforeskip = {3ex},
  chapter/afterskip = {1ex plus .2ex},
  section/format = {\bf\heiti\zihao{4}},
  section/beforeskip = {3ex plus 1ex minus .2ex},
  section/afterskip = {1ex plus .2ex},
  subsection/format = {\bf\heiti\zihao{-4}},
  subsection/beforeskip = {2.5ex plus 1ex minus .2ex},
  subsection/afterskip = {1ex plus .2ex},
  subsubsection/format = {\bf\heiti\zihao{-4}},
  subsubsection/number = {\chinese{subsubsection}},
  subsubsection/beforeskip = {2.5ex plus 1ex minus .2ex},
  subsubsection/afterskip = {1ex plus .2ex},
}
%\renewcommand{\thesubsubsection}{\CJKnumber{\value{subsubsection}}}

% make all sub titles flash left
% original
% \fancypagestyle{plain}{%
%   \fancyhf{}%
%   \renewcommand{\headrulewidth}{0pt}}
% \pagestyle{fancy}
%   \fancyhf{}
%   \fancyhead[LE]{\small\songti\rightmark}
%   \fancyhead[RO]{\small\songti\leftmark}
%   \fancyhead[LO,RE]{\small\songti\university\thesisname}
%   \fancyfoot[RO,LE]{\small --~\thepage~--}
         
\newcommand\lab[1]{\def\@lab{#1}}
\newcommand\degree[1]{\def\@degree{#1}}
\newcommand\fancytitle[1]{\def\@fancytitle{#1}}
\renewcommand\year[1]{\def\@year{#1}}
\renewcommand\month[1]{\def\@month{#1}}


%\def\footleader{\leaders\hbox to .1em{\hss.\hss}\hfill}
\def\footleader{\leaders\hbox to 3pt{\vrule height.5pt width2pt depth.5pt}\hfill}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{1pt}
  \renewcommand{\footrule}{\vbox to 0pt{\hbox to \headwidth{\footleader}\vss}}
  \fancyhead[C]{\footnotesize\songti\headmark}
  \fancyfoot[C]{\footnotesize\songti\footmark\\ \small --~\thepage~--}}
\pagestyle{fancy}
  \fancyhf{}
  \renewcommand{\headrulewidth}{1pt}
  \renewcommand{\footrule}{\vbox to 0pt{\hbox to \headwidth{\footleader}\vss}}
  \fancyhead[C]{\footnotesize\songti\headmark}
  \fancyfoot[C]{\footnotesize\songti\footmark\\ \small --~\thepage~--}

\def\cleardoublepage{\clearpage\if@twoside \ifodd\c@page\else
 \hbox{}
 \vspace*{\fill}
 \begin{center}
  %This page intentionally contains only this sentence.
 \end{center}
 \vspace{\fill}
 \thispagestyle{empty}
 \newpage
 \if@twocolumn\hbox{}\newpage\fi\fi\fi}
  
\newcommand{\fillinblank}[2]{\CJKunderline{\makebox[#1]{#2}}}
\newcommand{\thesisclearpage}{\clearpage%
  \if@twoside{\cleardoublepage}\fi}

\newcommand\school[1]{\def\@school{#1}}
\newcommand\supervisor[1]{\def\@supervisor{#1}}
\newcommand\major[1]{\def\@major{#1}}
\newcommand\studentid[1]{\def\@studentid{#1}}
\newcommand\direction[1]{\def\@direction{#1}}
% Parse the \\-separated \@title and typeset each line on its own
% fixed-width (16em) underline blank. Terminated by the \@nil sentinel;
% an empty trailing segment (from the appended \\) is skipped.
\def\pku@titlelines#1\\{%
  \def\pku@tmp{#1}%
  \ifx\pku@tmp\@empty\else
    \fillinblank{16em}{#1}\par
  \fi
  \pku@titlelines@next}
\def\pku@titlelines@next{%
  \@ifnextchar\@nil{\@gobble}{\pku@titlelines}}
\renewcommand\maketitle{%
  \begin{titlepage}\enlargethispage{30pt}
  \vskip10pt\hskip10pt
  \includegraphics[height=0.09\textheight]{imgs/pkulogo}\hskip16mm
  \includegraphics[height=.1\textheight]{imgs/pkuword}
  \vskip 32pt
  \begin{center}
    {\xeCJKsetup{CJKglue={\hskip 5pt}}%
      \zihao{-0}\bf\heiti\thesisname}
    \vskip 102pt\zihao{2}{\songti\label@title}%
    \begin{minipage}[t]{16em}\centering\bf\songti
      % Render each \\-separated title line on its own fixed-width underline
      % (\fillinblank), matching the legacy fill-in-the-blank cover layout.
      \expandafter\pku@titlelines\@title\\\@nil
    \end{minipage}\par
    \vskip 70pt\zihao{3}\songti
    \begin{tabular}{l@{\extracolsep{2pt}}c}
      \label@author     & \fillinblank{280pt}{\kaishu\@author}   \\[2pt]
      \label@studentid  & \fillinblank{280pt}{\kaishu\@studentid}\\[2pt]
      \label@school     & \fillinblank{280pt}{\kaishu\@school}   \\[2pt]
      \label@major      & \fillinblank{280pt}{\kaishu\@major}    \\[2pt]
      \label@direction  & \fillinblank{280pt}{\kaishu\@direction}\\[2pt]
      \label@supervisor & \fillinblank{280pt}{\kaishu\@supervisor}
    \end{tabular}
    \vfill {\zihao{-2}\kaishu\@date}
  \end{center}
  \end{titlepage}
  \thesisclearpage\thispagestyle{empty}
  \begin{center}
    \zihao{2}{\bf\label@copyright}\vskip 15pt
  \end{center}
  \zihao{3}\label@copycontent\vskip 15pt
  \zihao{-4}\normalfont}

\newcommand\keywords[1]{\def\@keywords{#1}}
\newcommand\ekeywords[1]{\def\@ekeywords{#1}}
\newcommand\etitle[1]{\def\@etitle{#1}}
\newcommand\eauthor[1]{\def\@eauthor{#1}}
\newcommand\esupervisor[1]{\def\@esupervisor{#1}}
\newcommand\emajor[1]{\def\@emajor{#1}}
\newcommand{\putonbottom}[1]{\begin{figure}[b!]%
\begin{minipage}{\textwidth}#1\end{minipage}\end{figure}}
\newenvironment{abstract}
  {\thesisclearpage
   \phantomsection
   \begin{center}
     \vspace*{-10pt}\zihao{3}\bf\@fancytitle \\[20pt]
     \zihao{-4}\rm\@author\quad\@major\\
     \label@supervisor\quad\@supervisor\\[30pt]
     \zihao{4}\bf\abstractname\vskip 30pt
   \end{center}
   \addcontentsline{toc}{chapter}{\cnabstractname}
   \phantomsection}
  {\putonbottom{\textbf{\label@keywords}\@keywords}}
\newenvironment{eabstract}
  {\thesisclearpage
    \phantomsection
   \begin{center}
     \vspace*{-10pt}\zihao{-2}\sf\@etitle \\[20pt]
     \small\bf\@eauthor\quad(\@emajor)\\
     \rm Supervised by \textbf{\@esupervisor}\\[15pt]
     \zihao{4}\bf Abstract\vskip 15pt
   \end{center}
   \addcontentsline{toc}{chapter}{\enabstractname}}
  {\putonbottom{\textbf{Keywords:} \@ekeywords}}

\newenvironment{introduction}%
  {\chapter*{\introductionname}
   \markboth{\introductionname}{}
   \addcontentsline{toc}{chapter}{\introductionname}}{}

\newenvironment{conclusion}%
  {\chapter*{\conclusionname}
   \markboth{\conclusionname}{}
   \addcontentsline{toc}{chapter}{\conclusionname}}{}

\renewenvironment{appendix}%
  {\chapter*{\appendixname}
   \markboth{\appendixname}{}
   \renewcommand{\thesection}{\Alph{section}}
   \addcontentsline{toc}{chapter}{\appendixname}}{}

\newenvironment{acknowledgement}%
  {\chapter*{\acknowledgename}
   \markboth{\acknowledgename}{}
   \addcontentsline{toc}{chapter}{\acknowledgename}}{}

\newcommand\finaldeclares{%
  \thesisclearpage
  \thispagestyle{empty}
  \begin{center}
    \zihao{3}\bf\songti\label@origandauth \vskip 32pt
    \zihao{4}\bf\songti\label@original
  \end{center}
  \zihao{-4}\label@origcontent \vskip 20pt
  \hfill\label@authorsign\hspace{6em}\label@origdate
  \vskip 38pt
  \begin{center}
    \zihao{4}{\bf\songti\label@authorization}\\
    \zihao{-5}{\songti\label@authaddition}\vskip 5pt
  \end{center}
  \zihao{-4}\label@authcontent \vskip 40pt
  \hfill\label@authorsign\hspace{6em}
  \label@supervisorsign\hbox{\hspace{8em}} \vskip 3pt  %%check
  \hfill\label@origdate\hbox{\hspace{12em}}}

\bibliographystyle{chinesebst}
%\bibliographystyle{unsrt}
\setcounter{secnumdepth}{3}
\newcommand{\pkubib}[1]{
  \zihao{5}
  \nocite{*}
  \ctexset{bibname={\pkubibname}}
  \bibliography{#1}
  \addcontentsline{toc}{chapter}{\pkubibname}
  \zihao{-4}}

% Under XeLaTeX + xeCJK the legacy \begin{CJK*}{GBK}{song} wrapper and the
% high-byte ~-activation hack are obsolete (they corrupt UTF-8). xeCJK handles
% CJK spacing/punctuation automatically; ~ keeps its standard nbsp meaning.
\AtBeginDocument{\sloppy}
\AtEndDocument{\finaldeclares}

\AtEndOfClass{\input{pkuthss.def}}

\endinput
