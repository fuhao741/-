% !Mode:: "TeX:UTF-8"
%本模板在武汉大学硕士学位论文模板基础上修改，感谢原作者的工作！http://aff.whu.edu.cn/huangzh/
\NeedsTeXFormat{LaTeX2e}[1999/12/01]
\ProvidesClass{IMUSTBachelor}[2018/10/12]

\newif\iflib\libfalse
\DeclareOption{forlib}{\libtrue}
\newif\ifprint\printfalse
\DeclareOption{forprint}{\printtrue}
\ProcessOptions

\iflib
\LoadClass[a4paper,zihao=-4,twoside,openany]{ctexbook}
\else
\LoadClass[a4paper,zihao=-4,oneside,openany ]{ctexbook}
\fi

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions
%------------------------ Page layout ----------------------------------
\RequirePackage{fancyhdr,hyperref}
\hypersetup{pdfencoding=auto}  %%% 
\hypersetup{citecolor=magenta,linkcolor=blue}
\RequirePackage[top=2.5truecm,bottom=2.5truecm,left=3truecm,right=2.5truecm,
%includehead,%includefoot,
xetex]{geometry}    % 页面设置%

\newtoks\StudentNumber   %学号
\newtoks\ClassName       %班级
\newtoks\Cmajor          %学科专业中文名
\newtoks\Csupervisor     %指导教师中文名
\newtoks\Cschoolname      %学院中文名
\newtoks\expName         %实验题目


%===============================================页眉设置=====================================================%
\renewcommand{\headrulewidth}{0.5pt}    %在页眉下画一个0.5pt宽的分隔线
\renewcommand{\footrulewidth}{0pt}      % 在页脚不画分隔线。

\let\ps@oldplain\ps@plain

\fancyhf{}  %清除以前对页眉页脚的设置
\fancyhead[CO]{\zihao{5}山东大学·移动通信·仿真实验报告}   %偶数页页眉居中位置的设置. 不填则为空.
\fancyhead[CO]{\zihao{5}山东大学·移动通信·仿真实验报告}    %L,C,R 是左中右; O,E 是奇偶. 可以自己组合调整.
\fancyfoot[C]{\zihao{5}-\thepage -}                     %页面下侧的设置. 大括号内置空, 表示什么也不填. 反之, 没有此命令的话, 会在页脚出现页码
\newcommand{\fancyfancy}{\fancypagestyle{plain}{%
		\fancyhf{}
		\fancyhead[CE]{\zihao{5}山东大学·移动通信·仿真实验报告}  %偶数页页眉居中位置的设置. 不填则为空.
		\fancyhead[CO]{\zihao{5}山东大学·移动通信·仿真实验报告}    %L,C,R 是左中右; O,E 是奇偶. 可以自己组合调整.
		\fancyfoot[C]{\zihao{5}-\thepage -} }} 

\newcommand{\tabincell}[2]{\begin{tabular}
		{@{}#1@{}}#2\end{tabular}}
\setlength{\topmargin}{-0.9cm}
\setlength{\footskip}{8mm}

%%=====封面===================== 
\def\maketitle{%
	\null
	\thispagestyle{empty}%
	%\vspace*{-2cm}
	\begin{center}\leavevmode
		\par
		\vspace{0cm} %插入空白
		\begin{center}
			\includegraphics[height=3.5cm]{SDU1.png} %%
		\end{center}
		
		\vspace{0.8cm}
		
		{\heiti \zihao{-1} \makebox[8cm][s]{\the\Cschoolname}}\\
		\vspace{0.0cm}   
		{\kaishu \zihao{2} \@title \par}%
		%    \vspace{2cm}
		\vfill\vfill\vfill
		{\songti \zihao{3} 
			\renewcommand\arraystretch{1}
			\hspace{0cm}
			\begin{tabular}{lc}				
				\makebox[4.5em][s]{题目:} &  {\underline{\makebox[16em]{\the\expName}}} \\
				\makebox[4.5em][s]{学生姓名:} & {\underline{\makebox[16em]{\@author}}} \\
				\makebox[4.5em][s]{学号:} & {\underline{\makebox[16em]{\the\StudentNumber}}}\\
	            \makebox[4.5em][s]{专业:} & {\underline{\makebox[16em]{\the\Cmajor}}}\\
	            \makebox[4.5em][s]{班级:} & {\underline{\makebox[16em]{\the\ClassName}}}\\
	            \makebox[4.5em][s]{指导教师:} & {\underline{\makebox[16em]{\the\Csupervisor}}}\\
			\end{tabular}   
		}
		\par
		\vspace{3.6cm}
		{
			{\songti \zihao{-3} \@date \par}%
		}
     	\vspace{1.5cm}
	\end{center}%
	%  \null
	%   \cleardoublepage
}

%------------------------ Abstract & Keywords -------------------------
\newcommand\cnabstractname{}
\newcommand\enabstractname{}
\newcommand\cnkeywords[1]{ {\songti\bfseries\zihao{-4}\cnkeywordsname: }#1}
\newcommand\cnkeywordsname{关键词}
\newcommand\enkeywords[1]{ {\bfseries\zihao{-4}\enkeywordsname: }#1}
\newcommand\enkeywordsname{Key words}


\newenvironment{cnabstract}{
	\newpage
	%\songti \zihao{-3}{\the\CTitle}
	\chapter* {}   %%%
	\songti\zihao{-4}
	\@afterheading}
{\par}

\newenvironment{enabstract}{
	\newpage
	%\chapter{\enabstractname}
	\zihao{-4}
	\@afterheading}
{\par}

\AtBeginDocument{\vskip-2cm}
\setmainfont{Times New Roman}


%%------------------------常用宏包-----------------------------------
\RequirePackage{amsmath,amssymb}% AMSLaTeX宏包.
\RequirePackage[amsmath,thmmarks]{ntheorem}
\RequirePackage{graphicx}                 % 图形
\RequirePackage{color,xcolor}             %支持彩色
%\RequirePackage{cite} % 参考文献引用, 得到形如 [3-7] 的样式.
%\RequirePackage[backend=biber,bibstyle=gb7714-2015,citestyle=gb7714-2015,seconds=true]{biblatex}
\usepackage[backend=biber,style=gb7714-2015]{biblatex}
\usepackage{booktabs}
\RequirePackage{url}
\RequirePackage{enumerate}
\usepackage{listings}
\newfontfamily\courier{Courier New}

\lstset{
	%linewidth=1\textwidth,
	numbers=left, %设置行号位置 
	basicstyle=\small\courier,
	numberstyle=\tiny\courier, %设置行号大小  
	keywordstyle=\color{blue}\courier, %设置关键字颜色  
	%identifierstyle=\bf，
        rulesepcolor= \color{blue!70},             % 代码块边框颜色
	commentstyle=\it\color[cmyk]{1,0,1,0}\courier, %设置注释颜色 
	stringstyle=\it\color[RGB]{128,0,0}\courier,
	%framexleftmargin=10mm,
	frame=shadowbox, %设置边框格式  
	%backgroundcolor=\color[RGB]{245,245,244},
	%escapeinside=``, %逃逸字符(1左面的键)，用于显示中文  
	breaklines, %自动折行  
	extendedchars=false, %解决代码跨页时，章节标题，页眉等汉字不显示的问题  
	xleftmargin=0em,xrightmargin=0em, aboveskip=1em, %设置边距  
	tabsize=4, %设置tab空格数  
	showspaces=false %不显示空格  
}  

\RequirePackage{flowchart}
\usepackage{tikz}
\usetikzlibrary{shapes.geometric, arrows}
\usetikzlibrary{calc}


%\thispagestyle{empty}
% 流程图定义基本形状
\tikzstyle{top} = [circle, minimum height=0cm,text centered, draw=white ]
\tikzstyle{startstop} = [terminal, minimum width=2cm, minimum height=1cm,text centered, draw=black ]
\tikzstyle{io} = [trapezium, trapezium left angle=70, trapezium right angle=110, minimum width=3cm, minimum height=1cm, text centered, draw=black]
\tikzstyle{process} = [rectangle, minimum width=5cm, minimum height=1cm, text centered, draw=black]
\tikzstyle{decision} = [diamond, shape aspect=3,minimum width=3cm, minimum height=1cm, text centered, draw=black]
\tikzstyle{arrow} = [thick,->,>=stealth]

%%----------------------- Theorems -----------------------------------
\theoremstyle{plain}
\theoremheaderfont{\heiti}
\theorembodyfont{\songti} \theoremindent0em
%\theorempreskip{0pt}
%\theorempostskip{0pt}
%\theoremseparator{\hspace{1em}}
\theoremnumbering{arabic}
%\theoremsymbol{} %定理结束时自动添加的标志
\newtheorem{theorem}{\hspace{2em}定理}[section]
\newtheorem{definition}{\hspace{2em}定义}[section]
\newtheorem{lemma}{\hspace{2em}引理}[section]
\newtheorem{corollary}{\hspace{2em}推论}[section]
\newtheorem{proposition}{\hspace{2em}性质}[section]
\newtheorem{example}{\hspace{2em}例}[section]
\newtheorem{remark}{\hspace{2em}注}[section]

\theoremstyle{nonumberplain}
\theoremheaderfont{\heiti}
\theorembodyfont{\normalfont \rm \songti}
\theoremindent0em \theoremseparator{\hspace{1em}}
\theoremsymbol{$\square$}
\newtheorem{proof}{\hspace{2em}证明}

%%%---  Publications -------------------------------
\newenvironment{publications}[1]
{\renewcommand\bibname{}\begin{thebibliography}{#1}}
	{\end{thebibliography}}

%%%--- \upcite ----------------------------------------
%\newcommand{\upcite}[1]{\textsuperscript{\cite{#1}}}  %自定义新命令\upcite, 使参考文献引用以上标出现

%%%%%%%--判断是否需要彩色链接-----------------------------
\iflib
\hypersetup{allcolors=black}
\else
\fi
%%%%%%%-------------------------------------------------
%%%%%%%--判断是否需要彩色链接-----------------------------
\ifprint
%\hypersetup{allcolors=black}
  \hypersetup{hidelinks}
\else
\fi
%%%%%%%-------------------------------------------------
%%%===  suppress extra inter-line spacing in \list environments
\makeatletter \setlength\partopsep{0pt}
\def\@listI{\leftmargin\leftmargini
	\parsep 0pt
	\topsep \parsep
	\itemsep \parsep}
\@listI
\def\@listii {\leftmargin\leftmarginii
	\labelwidth\leftmarginii
	\advance\labelwidth-\labelsep
	\parsep    \z@ \@plus\z@  \@minus\z@
	\topsep    \parsep
	\itemsep   \parsep}
\def\@listiii{\leftmargin\leftmarginiii
	\labelwidth\leftmarginiii
	\advance\labelwidth-\labelsep
	\parsep    \z@ \@plus\z@  \@minus\z@
	\topsep    \parsep
	\itemsep   \parsep}
\def\@listiv{\leftmargin\leftmarginiv
	\labelwidth\leftmarginiv
	\advance\labelwidth-\labelsep
	\parsep    \z@ \@plus\z@  \@minus\z@
	\topsep    \parsep
	\itemsep   \parsep}
\def\@listv{\leftmargin\leftmarginv
	\labelwidth\leftmarginv
	\advance\labelwidth-\labelsep
	\parsep    \z@ \@plus\z@  \@minus\z@
	\topsep    \parsep
	\itemsep   \parsep}
\def\@listvi{\leftmargin\leftmarginvi
	\labelwidth\leftmarginvi
	\advance\labelwidth-\labelsep
	\parsep    \z@ \@plus\z@  \@minus\z@
	\topsep    \parsep
	\itemsep   \parsep}
%
% Change default margins for \list environments
\setlength\leftmargini   {2\ccwd} \setlength\leftmarginii
{\leftmargini} \setlength\leftmarginiii {\leftmargini}
\setlength\leftmarginiv  {\leftmargini} \setlength\leftmarginv
{\ccwd} \setlength\leftmarginvi  {\ccwd} \setlength\leftmargin
{\leftmargini} \setlength\labelsep      {.5\ccwd}
\setlength\labelwidth    {\leftmargini}
%
\setlength\listparindent{2\ccwd}
% Change \listparindent to 2\ccwd in \list
\def\list#1#2{\ifnum \@listdepth >5\relax \@toodeep
	\else \global\advance\@listdepth\@ne \fi
	\rightmargin \z@ \listparindent2\ccwd \itemindent \z@
	\csname @list\romannumeral\the\@listdepth\endcsname
	\def\@itemlabel{#1}\let\makelabel\@mklab \@nmbrlistfalse #2\relax
	\@trivlist
	\parskip\parsep \parindent\listparindent
	\advance\linewidth -\rightmargin \advance\linewidth -\leftmargin
	\advance\@totalleftmargin \leftmargin
	\parshape \@ne \@totalleftmargin \linewidth
	\ignorespaces}

\makeatother
\usepackage{enumitem} 
\setenumerate{fullwidth,itemindent=2em,listparindent=2em,itemsep=0ex,partopsep=0pt,parsep=0ex}
%---------------------------------------------------
\renewcommand{\contentsname}{目\qquad 录}
\RequirePackage{tocloft} 
\renewcommand\cftchapfont{\zihao{-4}}
\renewcommand\cfttoctitlefont{\hfill\songti\bfseries\zihao{-3}}
\renewcommand\cftaftertoctitle{\hfill}
\newcommand\acknowledgement{\backmatter\chapter[致谢]{\ziju{2}致谢}}
\renewcommand{\cftchapdotsep}{\cftdotsep}
\makeatletter
\renewcommand{\cftdot}{$\cdot$}
\renewcommand{\cftdotsep}{1}
\setlength{\cftbeforetoctitleskip}{-10pt}
\setlength{\cftaftertoctitleskip}{20pt} 
\setlength{\cftbeforechapskip}{0pt}
\makeatother


%%% ---- 章节标题设置 ----- %%%%
\CTEXsetup[nameformat={\songti\zihao{-3}\bfseries},titleformat={\songti\zihao{-3}\bfseries\raggedright},%
number={\arabic{chapter}},name={,},afterskip={12pt},beforeskip={12pt},aftername={~}]{chapter}
\CTEXsetup[format+={\songti\zihao{4}\bfseries\raggedright},aftername={~}]{section}
\CTEXsetup[format+={\songti\zihao{-4}\bfseries\raggedright},aftername={~~}]{subsection}
\CTEXsetup[format+={\songti\zihao{-4}\bfseries\raggedright},aftername={~~}]{subsubsection}
\CTEXoptions[bibname={\songti\zihao{-3}\bfseries 参考文献}]

\setcounter{tocdepth}{4}
\setcounter{secnumdepth}{4}
%\RequirePackage[font=small]{caption}

%%% ---- 图表标题设置 ----- %%%%
\RequirePackage[labelsep=quad]{caption} %% 序号之后空一格写标题
\renewcommand\figurename{\zihao{5} 图}
\renewcommand\tablename{\zihao{5} 表} 
\usepackage{caption}
%\captionsetup{font={small}}
\DeclareCaptionFont{zhten}{\songti\fontsize{10.5}{12}\selectfont}
\captionsetup{font = zhten}
%\renewcommand {\thetable} {\arabic{table}}
%\renewcommand {\thefigure} {\arabic{figure}}
%设置图表连续编号
\usepackage{remreset}
\makeatletter
\@removefromreset{table}{chapter}
\@removefromreset{figure}{chapter}
\makeatother
\renewcommand{\thetable}{\arabic{table}}
\renewcommand{\thefigure}{\arabic{figure}}

%%%=== 图片路径=== %%%
\graphicspath{{figures/}}        % 图片放在 figures 文件夹.

%\CTEXsetup[beforeskip={-20pt}]{chapter}
\usepackage{titlesec}
\RequirePackage[title,titletoc]{appendix}

\linespread{1.6} %实测1页30行，与word小四号字30行一致
\usepackage{xpatch}

\allowdisplaybreaks
\endlinechar `\^^M
\endinput



