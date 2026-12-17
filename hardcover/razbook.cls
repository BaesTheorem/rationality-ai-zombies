% razbook.cls
% Book class for a two-volume 6 x 9 in hardcover of "Rationality: From AI to
% Zombies". It replaces macros.tex and the preamble of the upstream main files.
% Build with LuaLaTeX (see hardcover/README.md).
%
% Options
%   garamond | charter | libertinus   type design (see hardcover/README.md)
%   newpage | flow | runon            how an essay starts (default: newpage)
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{razbook}[2026/12/16 v0.1 Rationality: From AI to Zombies, 6 x 9 in]

\newcommand*\raz@design{garamond}
\DeclareOption{garamond}{\renewcommand*\raz@design{garamond}}
\DeclareOption{charter}{\renewcommand*\raz@design{charter}}
\DeclareOption{libertinus}{\renewcommand*\raz@design{libertinus}}
% Essay starts: newpage (default), runon, or flow (same page when at least
% \raz@flowlines lines remain on it).
\newcommand*\raz@essaymode{newpage}
\DeclareOption{newpage}{\renewcommand*\raz@essaymode{newpage}}
\DeclareOption{runon}{\renewcommand*\raz@essaymode{runon}}
\DeclareOption{flow}{\renewcommand*\raz@essaymode{flow}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{memoir}}
\ProcessOptions\relax
\LoadClass[10pt,twoside,openright]{memoir}

\RequirePackage{etoolbox}
\RequirePackage{amsmath}
\RequirePackage[math-style=TeX]{unicode-math}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{array}
\RequirePackage{hhline}
\RequirePackage{xurl}
\RequirePackage{microtype}

% ---------------------------------------------------------------- type sizes
% \raz@pt body size, \raz@bl leading, \raz@lines lines in the type block.
% The sizes give each design almost the same x-height.
\newcommand*\raz@pt{11}
\newcommand*\raz@bl{13.2}
\newcommand*\raz@lines{40}
\ifdefstring{\raz@design}{charter}{\renewcommand*\raz@pt{9.5}}{}
\ifdefstring{\raz@design}{libertinus}{\renewcommand*\raz@pt{10.3}}{}

% For tests of other sizes: \def\razpt{..}\def\razbl{..}\def\razlines{..}
% before \documentclass.
\ifdefined\razpt \let\raz@pt\razpt \fi
\ifdefined\razbl \let\raz@bl\razbl \fi
\ifdefined\razlines \let\raz@lines\razlines \fi

\newcommand*\raz@fs[3]{% #1 size command, #2 size factor, #3 leading factor
  \@setfontsize#1{\fpeval{round(#2*\raz@pt,2)}}{\fpeval{round(#3*\raz@bl,2)}}}
\renewcommand\normalsize{%
  \@setfontsize\normalsize{\raz@pt}{\raz@bl}%
  \abovedisplayskip 0.6\baselineskip \@plus 2\p@ \@minus 2\p@
  \abovedisplayshortskip 0.3\baselineskip \@plus 2\p@
  \belowdisplayshortskip 0.5\baselineskip \@plus 2\p@ \@minus 2\p@
  \belowdisplayskip \abovedisplayskip
  \let\@listi\@listI}
\normalsize
\renewcommand\small{\raz@fs\small{0.92}{0.93}%
  \abovedisplayskip 0.5\baselineskip \@plus 2\p@ \@minus 2\p@
  \belowdisplayskip \abovedisplayskip
  \abovedisplayshortskip 0.3\baselineskip \@plus 2\p@
  \belowdisplayshortskip \abovedisplayshortskip}
\renewcommand\footnotesize{\raz@fs\footnotesize{0.83}{0.81}%
  \abovedisplayskip 0.5\baselineskip \@plus 2\p@ \@minus 2\p@
  \belowdisplayskip \abovedisplayskip
  \abovedisplayshortskip 0.3\baselineskip \@plus 2\p@
  \belowdisplayshortskip \abovedisplayshortskip}
\renewcommand\scriptsize{\raz@fs\scriptsize{0.73}{0.72}}
\renewcommand\tiny{\raz@fs\tiny{0.6}{0.6}}
\renewcommand\large{\raz@fs\large{1.18}{1.15}}
\renewcommand\Large{\raz@fs\Large{1.45}{1.3}}
\renewcommand\LARGE{\raz@fs\LARGE{1.82}{1.6}}
\renewcommand\huge{\raz@fs\huge{2.3}{2.0}}
\renewcommand\Huge{\raz@fs\Huge{3.0}{2.5}}

% --------------------------------------------------------------- page layout
% Trim 6 x 9 in (432 x 648 pt). Lulu: 0.5 in safety margin on all sides and a
% wider inside margin for a thick glued block.
\setstocksize{9in}{6in}
\settrimmedsize{\stockheight}{\stockwidth}{*}
\settrims{0pt}{0pt}
\settypeblocksize{\dimexpr\raz@lines\baselineskip\relax}{306pt}{*}
\setlrmargins{81pt}{*}{*}          % spine 1.125 in, thus fore edge 0.625 in
\setulmargins{64pt}{*}{*}
\setheadfoot{\baselineskip}{18pt}
\setheaderspaces{*}{13pt}{*}
\checkandfixthelayout[lines]
\setlength{\parindent}{1.1em}
\setlength{\parskip}{0pt}
\raggedbottom
\frenchspacing

% --------------------------------------------------------------------- fonts
\defaultfontfeatures{Ligatures=TeX}
\newcommand*\raz@inconsolata{%
  \setmonofont{Inconsolatazi4}[Extension=.otf,UprightFont=*-Regular,
    BoldFont=*-Bold,Scale=MatchLowercase,Ligatures={NoCommon,NoRequired}]}
\newcommand*\raz@fira{%
  \setsansfont{FiraSans}[Extension=.otf,UprightFont=*-Book,
    ItalicFont=*-BookItalic,BoldFont=*-SemiBold,
    BoldItalicFont=*-SemiBoldItalic,Scale=MatchLowercase]}
% razbook.lua has the font feature razone (the figure one of EB Garamond)
% and the node list functions for dashes and monospace paragraphs.
\directlua{dofile(assert(kpse.find_file('razbook.lua', 'tex')))}
\ifdefstring{\raz@design}{garamond}{%
  \setmainfont{EBGaramond}[Extension=.otf,UprightFont=*-Regular,
    ItalicFont=*-Italic,BoldFont=*-SemiBold,BoldItalicFont=*-SemiBoldItalic,
    Numbers={OldStyle,Proportional},RawFeature=+razone]
  \newfontfamily\razlining{EBGaramond}[Extension=.otf,UprightFont=*-Regular,
    ItalicFont=*-Italic,BoldFont=*-SemiBold,Numbers={Lining,Proportional}]
  \newfontfamily\razdisplay{EBGaramond}[Extension=.otf,UprightFont=*-Regular,
    ItalicFont=*-Italic,BoldFont=*-Medium,Numbers={Lining,Proportional}]
  \raz@fira\raz@inconsolata
  \setmathfont{Garamond-Math.otf}[StylisticSet={7,9}]
}{}
\ifdefstring{\raz@design}{charter}{%
  \setmainfont{XCharter}[Extension=.otf,UprightFont=*-Roman,
    ItalicFont=*-Italic,BoldFont=*-Bold,BoldItalicFont=*-BoldItalic]
  \newfontfamily\razlining{XCharter}[Extension=.otf,UprightFont=*-Roman,
    ItalicFont=*-Italic,BoldFont=*-Bold]
  \raz@fira\raz@inconsolata
  \newfontfamily\razdisplay{FiraSans}[Extension=.otf,UprightFont=*-Light,
    ItalicFont=*-LightItalic,BoldFont=*-SemiBold]
  \setmathfont{XCharter-Math.otf}
}{}
\ifdefstring{\raz@design}{libertinus}{%
  \setmainfont{LibertinusSerif}[Extension=.otf,UprightFont=*-Regular,
    ItalicFont=*-Italic,BoldFont=*-Semibold,BoldItalicFont=*-SemiboldItalic]
  \newfontfamily\razlining{LibertinusSerif}[Extension=.otf,
    UprightFont=*-Regular,ItalicFont=*-Italic,BoldFont=*-Semibold]
  \setsansfont{LibertinusSans}[Extension=.otf,UprightFont=*-Regular,
    ItalicFont=*-Italic,BoldFont=*-Bold]
  \setmonofont{LibertinusMono-Regular.otf}[Scale=MatchLowercase,
    Ligatures={NoCommon,NoRequired}]
  \newfontfamily\razdisplay{LibertinusSerifDisplay-Regular.otf}
  \setmathfont{LibertinusMath-Regular.otf}
}{}
\DeclareMathOperator{\cov}{cov}
% \Box is the provability operator in one essay. The kernel has only a stub.
\AtBeginDocument{\renewcommand\Box{\mdlgwhtsquare}}

\microtypesetup{protrusion=true,expansion=true,stretch=15,shrink=15,
  tracking=true}
\SetTracking[spacing={25*,166,}]{encoding=*,shape=sc}{60}
\newcommand*\razcaps[1]{\textls[90]{\MakeUppercase{#1}}}
\urlstyle{same}

% Break and justification settings for a narrow measure.
\tolerance=600
\emergencystretch=1.2em
\hyphenpenalty=60
\clubpenalty=10000
\widowpenalty=10000
\displaywidowpenalty=10000
\@clubpenalty=\clubpenalty

% The longest compound of the book. LuaTeX does not hyphenate the parts of a
% compound word, and no line can hold this one without a break in a part.
\hyphenation{how{-}{}{-}to{-}{}{-}pro-gram{-}{}{-}a{-}{}{-}su-per-in-tel-li-gence}

% A paragraph in the monospace font is set ragged right (see razbook.lua).
\newskip\raz@saverightskip
\newcommand*\raz@monopar{%
  \raz@saverightskip\rightskip
  \rightskip=\glueexpr\rightskip + 0pt plus 1fil\relax
  \AddToHookNext{para/after}{\rightskip\raz@saverightskip}}
\AddToHook{para/end}{\ifnum\directlua{razbook.monopar()}=\@ne \raz@monopar \fi}
% An identifier in the monospace font can break after an underscore.
\AtBeginDocument{\edef\raz@ttfamily{\ttdefault}}
\NewCommandCopy{\raz@underscore}{\_}
\DeclareRobustCommand{\_}{%
  \raz@underscore
  \ifmmode\else\ifx\f@family\raz@ttfamily
    \penalty\exhyphenpenalty\hskip\z@skip
  \fi\fi}

% ------------------------------------------------------------ running heads
\newcommand*\raz@booktitle{}
\newcommand*\raz@headfont{\footnotesize}
\makepagestyle{raz}
\ifdefstring{\raz@design}{charter}{%
  \makeevenhead{raz}{{\raz@headfont\sffamily\bfseries\thepage}\quad
    {\raz@headfont\sffamily\leftmark}}{}{}
  \makeoddhead{raz}{}{}{{\raz@headfont\sffamily\rightmark}\quad
    {\raz@headfont\sffamily\bfseries\thepage}}
}{%
  \makeevenhead{raz}{\raz@headfont\razlining\thepage}
    {\raz@headfont\scshape\MakeLowercase{\leftmark}}{}
  \makeoddhead{raz}{}{\raz@headfont\itshape\rightmark}
    {\raz@headfont\razlining\thepage}
}
\makepagestyle{razopen}
\ifdefstring{\raz@design}{charter}{%
  \makeevenfoot{razopen}{\raz@headfont\sffamily\bfseries\thepage}{}{}
  \makeoddfoot{razopen}{}{}{\raz@headfont\sffamily\bfseries\thepage}
}{%
  \makeevenfoot{razopen}{}{\raz@headfont\razlining\thepage}{}
  \makeoddfoot{razopen}{}{\raz@headfont\razlining\thepage}{}
}
\pagestyle{raz}
\aliaspagestyle{chapter}{razopen}
\aliaspagestyle{plain}{razopen}

% ------------------------------------------------------- contents (per volume)
% Entries go to the file with extension \raz@tocext, so that each volume has
% its own table of contents from a single run.
\newcommand*\raz@tocext{toc}
\newcommand*\razusetoc[1]{\renewcommand*\raz@tocext{#1}}
\newcommand\razcontents[1]{% #1 = file extension
  \clearpage
  \thispagestyle{razopen}%
  \markboth{Contents}{Contents}%
  \raz@fronthead{Contents}%
  \begingroup
  \parindent\z@ \parskip\z@
  \@starttoc{#1}%
  \endgroup}
\setlength{\cftbeforepartskip}{1.4\baselineskip}
\setlength{\cftbeforechapterskip}{0.8\baselineskip}
\setlength{\cftbeforesectionskip}{0pt}
\renewcommand{\cftpartfont}{\normalfont\normalsize\scshape}
\renewcommand{\cftpartpagefont}{\normalfont\razlining}
\renewcommand{\cftpartleader}{\hfill}
\renewcommand{\cftpartafterpnum}{\par\nobreak}
\renewcommand{\cftchapterfont}{\normalfont\itshape}
\renewcommand{\cftchapterpagefont}{\normalfont\razlining}
\renewcommand{\cftchapterleader}{\hfill}
\renewcommand{\cftchapterafterpnum}{\par\nobreak\vskip 0.2\baselineskip}
\renewcommand{\cftsectionfont}{\normalfont\small}
\renewcommand{\cftsectionpagefont}{\normalfont\small\razlining}
\renewcommand{\cftsectionleader}{\hfill}
\setlength{\cftpartnumwidth}{2.4em}
\setlength{\cftchapterindent}{0pt}
\setlength{\cftchapternumwidth}{2.4em}
\setlength{\cftsectionindent}{0pt}
\setlength{\cftsectionnumwidth}{2.4em}
\setrmarg{3.6em}
\setpnumwidth{2.4em}
\setcounter{tocdepth}{1}
\setcounter{secnumdepth}{1}

% ------------------------------------------------------------------ headings
% Three levels: Book (\part), lettered part (\chapter), essay (\mysection).
\renewcommand\thepart{\Roman{part}}
\renewcommand\thechapter{\Alph{chapter}}
\newcounter{mysection}
\renewcommand\thesection{\arabic{mysection}}
\renewcommand\thefigure{\arabic{mysection}.\arabic{figure}}

\ifdefstring{\raz@design}{garamond}{%
  \newcommand\raz@bookdivider[2]{%
    \null\vskip 0.22\textheight
    \begin{center}
      {\large\razcaps{Book #1}\par}
      \vskip 1.6\baselineskip
      {\Huge\razdisplay #2\par}
    \end{center}}
  \newcommand\raz@seqdivider[2]{%
    \null\vskip 0.24\textheight
    \begin{center}
      {\fontsize{54}{54}\selectfont\razdisplay #1\par}
      \vskip 2.2\baselineskip
      {\LARGE\razdisplay\itshape #2\par}
    \end{center}}
  \newcommand\raz@essayhead[2]{%
    \begin{center}
      \ifblank{#1}{}{{\large\razlining #1\par}\vskip 0.5\baselineskip}
      {\Large\razdisplay\raggedright\centering #2\par}
    \end{center}}
  \newcommand\raz@fronthead[1]{%
    \begin{center}{\Large\razdisplay #1\par}\end{center}
    \vskip 1.5\baselineskip}
}{}
\ifdefstring{\raz@design}{charter}{%
  \newcommand\raz@bookdivider[2]{%
    \null\vskip 0.18\textheight
    {\raggedright
      {\small\sffamily\bfseries\razcaps{Book #1}\par}
      \vskip 0.8\baselineskip
      \hrule height 1.2pt
      \vskip 1.3\baselineskip
      {\Huge\razdisplay #2\par}}}
  \newcommand\raz@seqdivider[2]{%
    \null\vskip 0.18\textheight
    {\raggedright
      {\fontsize{72}{72}\selectfont\razdisplay\bfseries #1\par}
      \vskip 1.4\baselineskip
      {\LARGE\razdisplay #2\par}}}
  \newcommand\raz@essayhead[2]{%
    {\raggedright
      \ifblank{#1}{}{{\large\sffamily\bfseries #1\par}\vskip 0.25\baselineskip}
      {\Large\sffamily\bfseries #2\par}}
    \vskip 0.9\baselineskip}
  \newcommand\raz@fronthead[1]{%
    {\raggedright\Large\sffamily\bfseries #1\par}
    \vskip 1.6\baselineskip}
}{}
\ifdefstring{\raz@design}{libertinus}{%
  \newcommand\raz@bookdivider[2]{%
    \null\vskip 0.3\textheight
    {\raggedleft
      {\normalsize\razcaps{Book #1}\par}
      \vskip 1.2\baselineskip
      {\Huge\razdisplay #2\par}}}
  \newcommand\raz@seqdivider[2]{%
    \null\vskip 0.3\textheight
    {\raggedleft
      {\fontsize{60}{60}\selectfont\razdisplay #1\par}
      \vskip 1.6\baselineskip
      {\LARGE\razdisplay #2\par}}}
  \newcommand\raz@essayhead[2]{%
    {\raggedright
      \ifblank{#1}{}{\makebox[0pt][r]{\Large\razdisplay #1\hskip 1em}}%
      {\Large\razdisplay #2\par}}
    \vskip 1.1\baselineskip}
  \newcommand\raz@fronthead[1]{%
    {\raggedright\Large\razdisplay #1\par}
    \vskip 1.6\baselineskip}
}{}

\renewcommand\part[1]{%
  \cleardoublepage
  \thispagestyle{empty}%
  \refstepcounter{part}%
  \addcontentsline{\raz@tocext}{part}{\protect\numberline{\thepart}#1}%
  \renewcommand*\raz@booktitle{#1}%
  \markboth{#1}{#1}%
  \raz@bookdivider{\thepart}{#1}%
  \cleardoublepage}
\renewcommand\chapter[1]{%
  \cleardoublepage
  \thispagestyle{empty}%
  \refstepcounter{chapter}%
  \addcontentsline{\raz@tocext}{chapter}{\protect\numberline{\thechapter}#1}%
  \raz@seqdivider{\thechapter}{#1}%
  \cleardoublepage}

\newcommand*\raz@flowlines{16}
\ifdefined\razflowlines \let\raz@flowlines\razflowlines \fi
\newcommand*\raz@newpagestart{%
  \clearpage
  \thispagestyle{razopen}%
  \null\vskip 1.2\baselineskip}
\newcommand*\raz@samepagestart[1]{% #1 = lines that must remain on the page
  \par
  \ifdim\pagetotal>\z@
    \ifdim\dimexpr\pagegoal-\pagetotal\relax<#1\baselineskip
      \raz@newpagestart
    \else
      \addvspace{2.6\baselineskip}%
    \fi
  \else
    \raz@newpagestart
  \fi}
\newcommand*\raz@essaybreak{%
  \ifdefstring{\raz@essaymode}{newpage}{\raz@newpagestart}{}%
  \ifdefstring{\raz@essaymode}{runon}{\raz@samepagestart{9}}{}%
  \ifdefstring{\raz@essaymode}{flow}{\raz@samepagestart{\raz@flowlines}}{}}
\newcommand*\raz@afterhead{\par\nobreak\@afterindentfalse\@afterheading}

% Numbered essay.
\newcommand{\mysection}[1]{%
  \raz@essaybreak
  \refstepcounter{mysection}%
  \setcounter{footnote}{0}\setcounter{figure}{0}%
  \addcontentsline{\raz@tocext}{section}{\protect\numberline{\themysection}#1}%
  \markright{#1}%
  \raz@essayhead{\themysection}{#1}%
  \raz@afterhead}
\newcommand*\raz@marks[1]{%
  \ifx\raz@booktitle\@empty \markboth{#1}{#1}\else \markright{#1}\fi}
\newif\ifraz@backmatter \raz@backmatterfalse
% Essay with no number.
\newcommand{\mysectionnn}[1]{%
  \raz@essaybreak
  \setcounter{footnote}{0}%
  \addcontentsline{\raz@tocext}{section}{\protect\numberline{}#1}%
  \raz@marks{#1}%
  \raz@essayhead{}{#1}%
  \ifraz@backmatter \par\nobreak\raz@biblayout \else \raz@afterhead \fi}
% Essay with no number and a short title: #1 short, #2 long.
\newcommand{\mysectiontwo}[2]{%
  \raz@essaybreak
  \setcounter{footnote}{0}%
  \addcontentsline{\raz@tocext}{section}{\protect\numberline{}#1}%
  \raz@marks{#1}%
  \begingroup
  \renewcommand\newline{\par\vskip 0.35\baselineskip\normalsize\normalfont\itshape}%
  \raz@essayhead{}{#2}%
  \endgroup
  \raz@afterhead}

\setsecnumdepth{section}
\setsubsecheadstyle{\normalfont\normalsize\itshape\raggedright}
\ifdefstring{\raz@design}{charter}{%
  \setsubsecheadstyle{\normalfont\small\sffamily\bfseries\raggedright}}{}
\setbeforesubsecskip{-1.3\baselineskip \@plus -2pt \@minus -1pt}
\setaftersubsecskip{0.5\baselineskip}

% ---------------------------------------------------------- text environments
\renewenvironment{quote}{%
  \list{}{\leftmargin=1.5em \rightmargin=1.5em \topsep=0.55\baselineskip
    \partopsep=0pt \parsep=0.3\baselineskip \itemsep=0pt \listparindent=0pt
    \itemindent=0pt}\small\item\relax}{\endlist}
\renewenvironment{quotation}{%
  \list{}{\leftmargin=1.5em \rightmargin=1.5em \topsep=0.55\baselineskip
    \partopsep=0pt \parsep=0pt \itemsep=0pt \listparindent=1.1em
    \itemindent=0pt}\small\item\relax}{\endlist}
\firmlists
\setlength{\leftmargini}{1.6em}
\setlength{\leftmarginii}{1.4em}

% Footnotes: numbered again from 1 in each essay.
\renewcommand{\foottextfont}{\footnotesize}
\setlength{\footmarkwidth}{1.4em}
\setlength{\footmarksep}{0em}
\setlength{\footparindent}{1em}
\footmarkstyle{\razlining #1.\hfill}
\renewcommand*{\footnoterule}{\kern-3pt\hrule width 4pc height 0.3pt\kern 2.7pt}
\setlength{\skip\footins}{1.1\baselineskip \@plus 4pt \@minus 2pt}
\interfootnotelinepenalty=300

% ------------------------------------------------------ macros of the source
\newcommand{\hr}{\begin{center}\rule{0.3\linewidth}{0.3pt}\end{center}}
\newcommand{\myendsectiontext}{}
\newcommand{\supercomma}{\textsuperscript{,}}
\newcommand{\degree}{$^\circ$}
\newcommand{\footback}[1]{\addtocounter{footnote}{-#1}}
\newcommand{\footnext}{\addtocounter{footnote}{1}}
% memoir has a comment environment. The source uses \comment{n} for the
% note numbers of the e-book, which this edition does not print.
\renewcommand{\comment}[1]{}
\newcommand{\whencolumns}[2]{#1}
% A display that is too wide for this measure in its one-column form.
\newcommand{\whennarrow}[2]{#2}
% The interior prints in black only. The six colored words of the source
% (the Stroop examples) become two grays.
\definecolor{red}{gray}{0.35}
\definecolor{green}{gray}{0.55}

% Images: the source gives a scale for a 345 pt measure. Keep the proportion
% and never let an image be wider than the line. An image that starts a
% paragraph of normal text stands alone in the source, so it goes in the center.
\newcommand*\raz@graphic[2]{% #1 scale for the upstream measure, #2 file
  \ifvmode
    \ifdim\parindent>\z@ \noindent\hfil \else \leavevmode \fi
  \fi
  \begingroup
  \setbox\z@\hbox{\includegraphics[scale=\fpeval{#1*306/345}]{#2}}%
  \ifdim\wd\z@>\linewidth
    \includegraphics[width=\linewidth]{#2}%
  \else
    \box\z@
  \fi
  \endgroup}
\newcommand{\mygraphics}[1]{\raz@graphic{0.25}{#1}}
\newcommand{\mygraphicss}[2]{\raz@graphic{#2}{#1}}
\captionnamefont{\small\scshape}
\captiontitlefont{\small\itshape}
\captiondelim{\quad}
\newcommand{\myfigure}[2]{%
  \begin{figure}[htbp]\centering\mygraphics{#1}\caption{}\label{#2}\end{figure}}
\newcommand{\myfigurec}[3]{%
  \begin{figure}[htbp]\centering\mygraphics{#1}\caption{#3}\label{#2}\end{figure}}

% ------------------------------------------------------ volumes, front matter
% One run sets the two volumes. The page numbers continue from Volume I to
% Volume II. \razsplitmark writes the number of pages before each volume to
% the log, and bin/build-hardcover divides the PDF at those pages.
\newcommand*\razsplitmark[1]{%
  \typeout{RAZSPLIT #1 \the\ReadonlyShipoutCounter}}
\newcounter{razsavedpage}
\setcounter{razsavedpage}{1}
\newcommand*\raz@align{\centering}
\ifdefstring{\raz@design}{charter}{\renewcommand*\raz@align{\raggedright}}{}
\ifdefstring{\raz@design}{libertinus}{\renewcommand*\raz@align{\raggedleft}}{}
\newcommand*\raz@typeface{EB Garamond}
\ifdefstring{\raz@design}{charter}{\renewcommand*\raz@typeface{XCharter and Fira Sans}}{}
\ifdefstring{\raz@design}{libertinus}{\renewcommand*\raz@typeface{Libertinus Serif}}{}

\newcommand\raz@halftitle{%
  \null\vskip 0.2\textheight
  {\raz@align
    {\LARGE\razdisplay Rationality\par}
    \vskip 0.5\baselineskip
    {\normalsize\itshape From AI to Zombies\par}}}
\newcommand\raz@setpage{%
  \null\vskip 0.2\textheight
  {\raz@align\small
    {\razcaps{Volume I}\par}\vskip 0.5\baselineskip
    Book I\quad Map and Territory\par
    Book II\quad How to Actually Change Your Mind\par
    Book III\quad The Machine in the Ghost\par
    \vskip 1.5\baselineskip
    {\razcaps{Volume II}\par}\vskip 0.5\baselineskip
    Book IV\quad Mere Reality\par
    Book V\quad Mere Goodness\par
    Book VI\quad Becoming Stronger\par}}
\newcommand\raz@titlepage[2]{% #1 volume numeral, #2 the books in the volume
  \null\vskip 0.1\textheight
  {\raz@align
    {\fontsize{40}{44}\selectfont\razdisplay Rationality\par}
    \vskip 0.9\baselineskip
    {\Large\razdisplay\itshape From AI to Zombies\par}
    \vskip 3.2\baselineskip
    {\large\razdisplay Eliezer Yudkowsky\par}
    \vfill
    {\normalsize\razcaps{Volume #1}\par}
    \vskip 0.8\baselineskip
    {\normalsize\itshape #2\par}
    \vskip 0.05\textheight}}
\newcommand\raz@copyrightpage{%
  \null\vfill
  {\footnotesize\raggedright\parindent\z@\parskip 0.7\baselineskip
    \textit{Rationality: From AI to Zombies}\\ by Eliezer Yudkowsky\par
    Published in 2015 as an e-book by the Machine Intelligence Research
    Institute, Berkeley 94704, United States of America.\\
    \url{intelligence.org/rationality-ai-zombies}\par
    The Machine Intelligence Research Institute gratefully acknowledges the
    generous support of all those involved in the publication of this book,
    and the donors who support MIRI's work in general.\par
    Released under the Creative Commons
    Attribution-NonCommercial-ShareAlike 3.0 Unported license
    (CC BY-NC-SA 3.0).\\
    \url{creativecommons.org/licenses/by-nc-sa/3.0}\par
    This two-volume print layout was made in 2026. It is not a publication
    of the Machine Intelligence Research Institute, and it is not for sale.
    The text comes from the \LaTeX{} version at
    \url{github.com/jrincayc/rationality-ai-zombies}, which lists its changes
    to the 2015 edition. This layout adds a new page design and the division
    into two volumes with continuous page numbers. The layout files have the
    same license and are at
    \url{github.com/BaesTheorem/rationality-ai-zombies}.\par
    Source version: \input{version.tex}\par
    Set in \raz@typeface{} with Lua\LaTeX.\par}}

% \razvolume{numeral}{contents file extension}{books in the volume}
\newcommand\razvolume[3]{%
  \cleardoublepage
  \razsplitmark{vol#1}%
  \setcounter{razsavedpage}{\value{page}}%
  \razusetoc{#2}%
  \renewcommand*\raz@booktitle{}%
  \pagenumbering{roman}%
  \pagestyle{empty}%
  \raz@halftitle \clearpage
  \raz@setpage \clearpage
  \raz@titlepage{#1}{#3}\clearpage
  \raz@copyrightpage \cleardoublepage
  \pagestyle{raz}}
% The first page of the body of a volume. The arabic numbers continue.
\newcommand\razbody{%
  \cleardoublepage
  \pagenumbering{arabic}%
  \setcounter{page}{\value{razsavedpage}}}
\newcommand\razend{\cleardoublepage\razsplitmark{end}}
% A short list of the books and parts of the other volume.
\newcommand\raz@outlinehead[1]{%
  \par\addvspace{2.2\baselineskip}%
  {\raz@align\small\razcaps{#1}\par}%
  \nobreak\vskip 0.3\baselineskip}
\newcommand\razoutline[2]{% #1 heading, #2 contents file extension
  \raz@outlinehead{#1}%
  \begingroup
  \c@tocdepth\z@ \parindent\z@ \parskip\z@
  \@input{\jobname.#2}%
  \endgroup}
% \@starttoc empties the contents file when it opens it for output. Thus the
% outline of Volume I that Volume II shows must be set before that moment.
\newsavebox\raz@outlinebox
\newcommand\razsaveoutline[1]{% #1 contents file extension
  \global\setbox\raz@outlinebox\vbox{%
    \hsize\textwidth \c@tocdepth\z@ \parindent\z@ \parskip\z@
    \@input{\jobname.#1}}}
\newcommand\razsavedoutline[1]{% #1 heading
  \raz@outlinehead{#1}%
  \unvbox\raz@outlinebox}

% Back matter: the bibliography has entries with a hanging indent.
\newcommand*\raz@biblayout{%
  \small\raggedright
  \setlength{\leftskip}{1.5em}\setlength{\parindent}{-1.5em}%
  \setlength{\parskip}{0.25\baselineskip}}
\newcommand\razbackmatter{%
  \clearpage
  \renewcommand*\raz@booktitle{}%
  \raz@backmattertrue}
\endinput
