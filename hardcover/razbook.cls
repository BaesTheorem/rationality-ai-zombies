% razbook.cls
% Book class for a one-volume US Letter hardcover of "Rationality: From AI to
% Zombies", in two columns. It replaces macros.tex and the preamble of the
% upstream main files. Build with LuaLaTeX (see hardcover/README.md and
% hardcover/DESIGN.md).
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{razbook}[2026/12/17 v0.2 Rationality: From AI to Zombies, US Letter]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{memoir}}
\ProcessOptions\relax
\LoadClass[10pt,twoside,openright,twocolumn]{memoir}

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
% \raz@pt body size, \raz@bl leading, \raz@lines lines in a column.
\newcommand*\raz@pt{10.5}
\newcommand*\raz@bl{12.6}
\newcommand*\raz@lines{52}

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
% Trim 8.5 x 11 in (612 x 792 pt). Lulu: 0.5 in safety margin on all sides.
% The inside margin is 1 in for a thick glued block. Two columns of 233 pt.
\setstocksize{11in}{8.5in}
\settrimmedsize{\stockheight}{\stockwidth}{*}
\settrims{0pt}{0pt}
\settypeblocksize{\dimexpr\raz@lines\baselineskip\relax}{486pt}{*}
\setlrmargins{72pt}{*}{*}
\setulmargins{68pt}{*}{*}
\setheadfoot{\baselineskip}{20pt}
\setheaderspaces{*}{14pt}{*}
\setcolsepandrule{20pt}{0pt}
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
\setmainfont{EBGaramond}[Extension=.otf,UprightFont=*-Regular,
  ItalicFont=*-Italic,BoldFont=*-SemiBold,BoldItalicFont=*-SemiBoldItalic,
  Numbers={OldStyle,Proportional},RawFeature=+razone]
\newfontfamily\razlining{EBGaramond}[Extension=.otf,UprightFont=*-Regular,
  ItalicFont=*-Italic,BoldFont=*-SemiBold,Numbers={Lining,Proportional}]
\newfontfamily\razdisplay{EBGaramond}[Extension=.otf,UprightFont=*-Regular,
  ItalicFont=*-Italic,BoldFont=*-Medium,Numbers={Lining,Proportional}]
\raz@fira\raz@inconsolata
\setmathfont{Garamond-Math.otf}[StylisticSet={7,9}]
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
\emergencystretch=2em
\hyphenpenalty=60
\clubpenalty=10000
\widowpenalty=10000
\displaywidowpenalty=10000
\@clubpenalty=\clubpenalty

% The longest compound of the book. LuaTeX does not hyphenate the parts of a
% compound word, and no line can hold this one without a break in a part.
\hyphenation{how{-}{}{-}to{-}{}{-}pro-gram{-}{}{-}a{-}{}{-}su-per-in-tel-li-gence}
\hyphenation{anti{-}{}{-}re-duc-tion-ists Follow{-}{}{-}The{-}{}{-}Im-prob-a-bil-i-ty}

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
\makeevenhead{raz}{\raz@headfont\razlining\thepage}
  {\raz@headfont\scshape\MakeLowercase{\leftmark}}{}
\makeoddhead{raz}{}{\raz@headfont\itshape\rightmark}
  {\raz@headfont\razlining\thepage}
\makepagestyle{razopen}
\makeevenfoot{razopen}{}{\raz@headfont\razlining\thepage}{}
\makeoddfoot{razopen}{}{\raz@headfont\razlining\thepage}{}
\pagestyle{raz}
\aliaspagestyle{chapter}{razopen}
\aliaspagestyle{plain}{razopen}

% ------------------------------------------------------------------ contents
% The headings write three kinds of line to the .toc file. The contents read
% that file two times: for the alphabet page (one row of part letters for
% each Book) and for the full list.
\newcommand*\raz@toc[1]{\addtocontents{toc}{#1}}
\newcommand\razbookline[3]{}  % numeral, title, page
\newcommand\razpartline[3]{}  % letter, title, page
\newcommand\razessayline[3]{} % number, title, page

% Alphabet page.
\newtoks\raz@row
\newcommand*\raz@rowhead{}
\newcommand*\raz@flushrow{%
  \ifx\raz@rowhead\@empty\else \expandafter\raz@setrow\raz@rowhead \fi
  \global\raz@row{}}
\newcommand\raz@setrow[3]{%
  \par\noindent
  \makebox[4.2em][r]{\small\razcaps{#1}\hskip 1.6em}%
  \vtop{\hsize\dimexpr\linewidth-\leftskip-4.2em\relax \leftskip\z@
    \parindent\z@
    \leavevmode\hskip -0.75em\the\raz@row\par
    \vskip 0.5\baselineskip
    {\large\razdisplay\itshape #2}\par}%
  \par\vskip 2.1\baselineskip}
\newcommand\raz@letterbox[2]{% letter, page
  \vtop{\hbox to 3.3em{\hfil\fontsize{34}{34}\selectfont\razdisplay
      \smash{#1}\vphantom{A}\hfil}%
    \vskip 0.75\baselineskip
    \hbox to 3.3em{\hfil\footnotesize\razlining #2\hfil}}}
\newcommand\razalphabet{%
  \clearpage \thispagestyle{empty}%
  \null\vskip 0.03\textheight
  \begin{center}{\Large\razdisplay\razcaps{Contents}\par}\end{center}
  \vskip 2.6\baselineskip
  \begingroup
  \leftskip 0.21\textwidth
  \renewcommand\razbookline[3]{\raz@flushrow \gdef\raz@rowhead{{##1}{##2}{##3}}}%
  \renewcommand\razpartline[3]{%
    \global\raz@row\expandafter{\the\raz@row \raz@letterbox{##1}{##3}}}%
  \gdef\raz@rowhead{}\global\raz@row{}%
  \@input{\jobname.toc}%
  \raz@flushrow
  \endgroup
  \vfill
  \begin{center}\small\itshape Twenty-six sequences in six books.
    The number below a letter is its first page.\par\end{center}
  \clearpage}

% Full list, in two columns.
\newcommand\razcontents{%
  \thispagestyle{razopen}%
  \markboth{Contents}{Contents}%
  \begingroup
  \small \parindent\z@ \parskip\z@ \raggedbottom
  \rightskip 2.2em \parfillskip -2.2em plus 1fil
  \renewcommand\razbookline[3]{%
    \par\addvspace{1.6\baselineskip}%
    {\rightskip\z@ plus 1fil \leftskip\z@ plus 1fil \parfillskip\z@
      \razcaps{Book ##1}\par\nobreak\vskip 0.2\baselineskip
      {\large\razdisplay ##2}\par}\nobreak\vskip 0.3\baselineskip}%
  \renewcommand\razpartline[3]{%
    \par\addvspace{1.0\baselineskip}%
    \noindent\makebox[2.1em][l]{\Large\razdisplay ##1}%
    {\itshape ##2}\nobreak\hfill\nobreak\hbox to 2.2em{\hfil\razlining ##3}\par
    \nobreak\vskip 0.25\baselineskip}%
  \renewcommand\razessayline[3]{%
    \par\noindent\hangindent 2.1em \hangafter 1
    \makebox[2.1em][l]{\razlining ##1}##2\nobreak\hfill\nobreak
    \hbox to 2.2em{\hfil\razlining ##3}\par}%
  \@starttoc{toc}%
  \endgroup}
\setcounter{secnumdepth}{1}

% ------------------------------------------------------------------ headings
% Three levels: Book (\part), lettered part (\chapter), essay (\mysection).
\renewcommand\thepart{\Roman{part}}
\renewcommand\thechapter{\Alph{chapter}}
\newcounter{mysection}
\renewcommand\thesection{\arabic{mysection}}
\renewcommand\thefigure{\arabic{mysection}.\arabic{figure}}

\newcommand\raz@bookdivider[2]{%
  \null\vskip 0.26\textheight
  \begin{center}
    {\Large\razcaps{Book #1}\par}
    \vskip 2\baselineskip
    {\fontsize{38}{44}\selectfont\razdisplay #2\par}
  \end{center}}
\newcommand\raz@seqdivider[2]{%
  \vskip 2.5\baselineskip
  \begin{center}
    {\fontsize{60}{60}\selectfont\razdisplay #1\par}
    \vskip 1.6\baselineskip
    {\LARGE\razdisplay\itshape #2\par}
  \end{center}
  \vskip 3\baselineskip}
\newcommand\raz@essayhead[2]{%
  \begin{center}
    \ifblank{#1}{}{{\large\razlining #1\par}\vskip 0.3\baselineskip}
    {\Large\razdisplay\raggedright\centering #2\par}
  \end{center}}

% A Book starts with a divider on a right page. The left page after it is
% empty.
\renewcommand\part[1]{%
  \cleardoublepage
  \onecolumn
  \thispagestyle{empty}%
  \refstepcounter{part}%
  \raz@toc{\protect\razbookline{\thepart}{#1}{\thepage}}%
  \renewcommand*\raz@booktitle{#1}%
  \markboth{#1}{#1}%
  \raz@bookdivider{\thepart}{#1}%
  \cleardoublepage
  \twocolumn}
% A lettered part starts on a new page with a head across the two columns.
\renewcommand\chapter[1]{%
  \refstepcounter{chapter}%
  \twocolumn[\raz@seqdivider{\thechapter}{#1}]%
  \thispagestyle{razopen}%
  \raz@toc{\protect\razpartline{\thechapter}{#1}{\thepage}}}

% An essay starts in the column of the essay before it when 9 lines remain.
\newcommand*\raz@essaybreak{%
  \par
  \ifdim\pagetotal>\z@
    \ifdim\dimexpr\pagegoal-\pagetotal\relax<9\baselineskip
      \newpage
    \else
      \addvspace{1.6\baselineskip \@plus 3\p@}%
    \fi
  \fi}
\newcommand*\raz@afterhead{\par\nobreak\@afterindentfalse\@afterheading}

% Numbered essay.
\newcommand{\mysection}[1]{%
  \raz@essaybreak
  \refstepcounter{mysection}%
  \setcounter{footnote}{0}\setcounter{figure}{0}%
  \raz@toc{\protect\razessayline{\themysection}{#1}{\thepage}}%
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
  \raz@toc{\protect\razessayline{}{#1}{\thepage}}%
  \raz@marks{#1}%
  \raz@essayhead{}{#1}%
  \ifraz@backmatter \par\nobreak\raz@biblayout \else \raz@afterhead \fi}
% Essay with no number and a short title: #1 short, #2 long.
\newcommand{\mysectiontwo}[2]{%
  \raz@essaybreak
  \setcounter{footnote}{0}%
  \raz@toc{\protect\razessayline{}{#1}{\thepage}}%
  \raz@marks{#1}%
  \begingroup
  \renewcommand\newline{\par\vskip 0.35\baselineskip\normalsize\normalfont\itshape}%
  \raz@essayhead{}{#2}%
  \endgroup
  \raz@afterhead}

\setsecnumdepth{section}
\setsubsecheadstyle{\normalfont\normalsize\itshape\raggedright}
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
% The source has a second form of some displays for a column of the
% upstream two-column layout. That column is 4 pt narrower than this one.
\newcommand{\whencolumns}[2]{#2}
\newcommand{\whennarrow}[2]{#2}
% The interior prints in black only. The six colored words of the source
% (the Stroop examples) become two grays.
\definecolor{red}{gray}{0.35}
\definecolor{green}{gray}{0.55}

% Images: the source gives a scale for a 345 pt measure, and the upstream
% two-column layout uses half of it. Never let an image be wider than the line. An image that starts a
% paragraph of normal text stands alone in the source, so it goes in the center.
\newcommand*\raz@graphic[2]{% #1 scale for the upstream measure, #2 file
  \ifvmode
    \ifdim\parindent>\z@ \noindent\hfil \else \leavevmode \fi
  \fi
  \begingroup
  \setbox\z@\hbox{\includegraphics[scale=\fpeval{#1*0.5}]{#2}}%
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

% -------------------------------------------------------------- front matter
% \razsplitmark writes the number of pages before a point to the log.
% bin/check-text reads the text from the mark "text" on.
\newcommand*\razsplitmark[1]{%
  \typeout{RAZSPLIT #1 \the\ReadonlyShipoutCounter}}

\newcommand\raz@halftitle{%
  \null\vskip 0.22\textheight
  {\centering
    {\Huge\razdisplay Rationality\par}
    \vskip 0.8\baselineskip
    {\large\itshape From AI to Zombies\par}}}
\newcommand\raz@titlepage{%
  \null\vskip 0.12\textheight
  {\centering
    {\fontsize{58}{62}\selectfont\razdisplay Rationality\par}
    \vskip 1.4\baselineskip
    {\LARGE\razdisplay\itshape From AI to Zombies\par}
    \vskip 5\baselineskip
    {\Large\razdisplay Eliezer Yudkowsky\par}
    \vfill
    {\small\razcaps{Map and Territory}\par\vskip 0.35\baselineskip
     \razcaps{How to Actually Change Your Mind}\par\vskip 0.35\baselineskip
     \razcaps{The Machine in the Ghost}\par\vskip 0.35\baselineskip
     \razcaps{Mere Reality}\par\vskip 0.35\baselineskip
     \razcaps{Mere Goodness}\par\vskip 0.35\baselineskip
     \razcaps{Becoming Stronger}\par}
    \vskip 0.06\textheight}}
\newcommand\raz@copyrightpage{%
  \null\vfill
  {\small\raggedright\parindent\z@\parskip 0.7\baselineskip
    \hsize 0.62\textwidth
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
    The jacket shows the cover of the 2015 e-book, by Tim Woolley.\par
    This hardcover layout was made in 2026. It is not a publication
    of the Machine Intelligence Research Institute, and it is not for sale.
    The text comes from the \LaTeX{} version at
    \url{github.com/jrincayc/rationality-ai-zombies}, which lists its changes
    to the 2015 edition. This layout adds a new page design. The layout
    files have the same license and are at
    \url{github.com/BaesTheorem/rationality-ai-zombies}.\par
    Source version: \input{version.tex}\par
    Set in EB Garamond with Lua\LaTeX.\par}}

% Half title, title, copyright page, alphabet page, contents. Roman page
% numbers to the end of the introduction.
\newcommand\razfront{%
  \onecolumn
  \pagenumbering{roman}%
  \pagestyle{empty}%
  \raz@halftitle \cleardoublepage
  \raz@titlepage \clearpage
  \raz@copyrightpage \cleardoublepage
  \razalphabet
  \pagestyle{raz}%
  \cleardoublepage
  \twocolumn[\vskip 2\baselineskip
    \begin{center}{\LARGE\razdisplay Contents\par}\end{center}
    \vskip 2\baselineskip]%
  \razcontents}
% The first page of Book I has the arabic number 1.
\newcommand\razbody{%
  \cleardoublepage
  \pagenumbering{arabic}}
% Lulu needs an even page count.
\newcommand\razend{\clearpage\razsplitmark{end}\cleardoublepage}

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
