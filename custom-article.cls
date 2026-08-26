%% custom-article.cls
%% Flexible Professional & Academic Document LaTeX Class
%% Generalized for Academic Papers, Technical/Engineering Reports, and Business Proposals/White Papers.
%% Repository: https://github.com/pushkarsathe89/Latex_template
%% Author: Pushkar Sathe

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{custom-article}[2026/08/26 v2.0 Professional & Academic Document Class]

% ------------------------------------------------------------------------------
% Class Options & Mode Declaration
% ------------------------------------------------------------------------------
\RequirePackage{kvoptions}
\SetupKeyvalOptions{
  family=custom,
  prefix=custom@
}

% Mode options: academic (default), report, proposal
\DeclareStringOption[academic]{mode}
% Font option: serif (default) or sans
\DeclareStringOption[serif]{font}

% Pass standard options to base article class
\DeclareOption{10pt}{\PassOptionsToClass{10pt}{article}}
\DeclareOption{11pt}{\PassOptionsToClass{11pt}{article}}
\DeclareOption{12pt}{\PassOptionsToClass{12pt}{article}}
\DeclareOption{a4paper}{\PassOptionsToClass{a4paper}{article}}
\DeclareOption{letterpaper}{\PassOptionsToClass{letterpaper}{article}}
\DeclareOption{twocolumn}{\PassOptionsToClass{twocolumn}{article}}
\DeclareOption{draft}{\PassOptionsToClass{draft}{article}}

% Shortcuts for mode switches
\DeclareOption{academic}{\gdef\custom@mode{academic}}
\DeclareOption{report}{\gdef\custom@mode{report}}
\DeclareOption{techreport}{\gdef\custom@mode{report}}
\DeclareOption{proposal}{\gdef\custom@mode{proposal}}
\DeclareOption{whitepaper}{\gdef\custom@mode{proposal}}

% Shortcuts for font switches
\DeclareOption{serif}{\gdef\custom@font{serif}}
\DeclareOption{sans}{\gdef\custom@font{sans}}

\ExecuteOptions{11pt,a4paper}
\ProcessOptions\relax

\LoadClass{article}

% ------------------------------------------------------------------------------
% Required Packages
% ------------------------------------------------------------------------------
\RequirePackage[margin=1in]{geometry}
\RequirePackage{authblk}
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
\RequirePackage{xcolor}
\RequirePackage{ifthen}
\RequirePackage{etoolbox}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage[many]{tcolorbox}

% Font selection
\ifthenelse{\equal{\custom@font}{sans}}{
  \RequirePackage{helvet}
  \renewcommand{\familydefault}{\sfdefault}
}{}

% Primary Color Palette
\definecolor{primarycolor}{RGB}{20, 60, 120}     % Deep Navy
\definecolor{secondarycolor}{RGB}{70, 80, 95}    % Slate Gray
\definecolor{accentcolor}{RGB}{0, 120, 180}      % Cyan Accent
\definecolor{lightbg}{RGB}{245, 247, 250}        % Soft Gray Background
\definecolor{bordercolor}{RGB}{210, 215, 225}    % Subtle Border Gray

% ------------------------------------------------------------------------------
% Metadata & Repository Constants
% ------------------------------------------------------------------------------
\newcommand{\reponame}{Latex\_template}
\newcommand{\repourl}{https://github.com/pushkarsathe89/Latex_template}

\newcommand{\documentid}[1]{\gdef\@documentid{#1}}
\newcommand{\version}[1]{\gdef\@version{#1}}
\newcommand{\status}[1]{\gdef\@status{#1}}
\newcommand{\organization}[1]{\gdef\@organization{#1}}
\newcommand{\client}[1]{\gdef\@client{#1}}
\newcommand{\subtitle}[1]{\gdef\@subtitle{#1}}
\newcommand{\authorinfo}[1]{\gdef\@authorinfo{#1}}

\documentid{DOC-2026-001}
\version{1.0}
\status{Final}
\organization{Organization Name}
\client{}
\subtitle{}
\authorinfo{}

% ------------------------------------------------------------------------------
% Header & Footer Configuration
% ------------------------------------------------------------------------------
\pagestyle{fancy}
\fancyhf{}

\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0.4pt}

% Running header/footer according to mode
\ifthenelse{\equal{\custom@mode}{academic}}{
  \fancyhead[L]{\small\itshape \@title}
  \fancyhead[R]{\small\color{primarycolor}\href{\repourl}{github.com/pushkarsathe89/Latex\_template}}
  \fancyfoot[L]{\small\color{secondarycolor}\@status}
  \fancyfoot[C]{\small Page \thepage\ of \pageref{LastPage}}
  \fancyfoot[R]{\small\color{gray}\href{\repourl}{\reponame}}
}{
  \fancyhead[L]{\small\bfseries\color{primarycolor}\@organization\ \ifthenelse{\equal{\@documentid}{}}{}{| \@documentid}}
  \fancyhead[R]{\small\color{secondarycolor}\@title}
  \fancyfoot[L]{\small\color{secondarycolor}Version \@version\ (\@status)}
  \fancyfoot[C]{\small Page \thepage\ of \pageref{LastPage}}
  \fancyfoot[R]{\small\color{gray}\href{\repourl}{\reponame}}
}

% First page header/footer style
\fancypagestyle{firstpage}{
  \fancyhf{}
  \renewcommand{\headrulewidth}{0.4pt}
  \renewcommand{\footrulewidth}{0.4pt}
  \ifthenelse{\equal{\custom@mode}{academic}}{
    \fancyhead[L]{\small\itshape Working Paper / Preprint}
    \fancyhead[R]{\small\color{primarycolor}\href{\repourl}{github.com/pushkarsathe89/Latex\_template}}
    \fancyfoot[L]{\small\color{secondarycolor}\@status}
    \fancyfoot[C]{\small Page \thepage\ of \pageref{LastPage}}
    \fancyfoot[R]{\small\color{gray}\href{\repourl}{\reponame}}
  }{
    \fancyhead[L]{\small\bfseries\color{primarycolor}\@organization}
    \fancyhead[R]{\small\color{secondarycolor}\ifthenelse{\equal{\custom@mode}{report}}{Technical Report}{Business Proposal}}
    \fancyfoot[L]{\small\color{secondarycolor}Doc ID: \@documentid\ | Ver: \@version}
    \fancyfoot[C]{\small Page \thepage\ of \pageref{LastPage}}
    \fancyfoot[R]{\small\color{gray}\href{\repourl}{\reponame}}
  }
}

% ------------------------------------------------------------------------------
% Title & Document Control Block
% ------------------------------------------------------------------------------
\def\titlefont{\normalfont\LARGE\bfseries\color{primarycolor}}
\def\title#1{\gdef\@title{#1}}

\newcommand{\doccontrolblock}{%
  \begin{tcolorbox}[
    colback=lightbg,
    colframe=bordercolor,
    arc=2pt,
    boxrule=0.8pt,
    left=8pt, right=8pt, top=6pt, bottom=6pt
  ]
    \small
    \begin{tabular}{@{}ll\hspace{2em}ll@{}}
      \textbf{Document ID:} & \@documentid & \textbf{Date:} & \@date \\
      \textbf{Version:} & \@version & \textbf{Status:} & \@status \\
      \textbf{Organization:} & \@organization & \ifthenelse{\equal{\@client}{}}{}{\textbf{Client/Target:}} & \ifthenelse{\equal{\@client}{}}{}{\@client}
    \end{tabular}
  \end{tcolorbox}
}

\renewcommand{\maketitle}{%
  \par
  \begingroup
    \def\thefootnote{\fnsymbol{footnote}}%
    \def\@makefnmark{\hbox to\z@{$\m@th^{\@thefnmark}$\hss}}%
    \if@twocolumn
      \twocolumn[\@maketitle]%
    \else
      \newpage
      \global\@topnum\z@
      \@maketitle
    \fi
    \@thanks
  \endgroup
  \thispagestyle{firstpage}%
  \ifx\@authorinfo\empty\else\footnotetext[0]{\@authorinfo}\fi
  \let\maketitle\relax
  \let\@maketitle\relax
  \gdef\@thanks{}\gdef\@author{}\gdef\@title{}%
}

\def\@maketitle{%
  \newpage
  \null
  \vspace{-1.5em}%
  \begin{center}%
    {\titlefont \@title \par}%
    \ifthenelse{\equal{\@subtitle}{}}{}{%
      \vskip 0.5em%
      {\large\itshape\color{secondarycolor} \@subtitle \par}%
    }%
    \vskip 1.2em%
    {\large \@author \par}%
    \vskip 0.8em%
    {\normalsize \@date \par}%
  \end{center}%
  \par
  \ifthenelse{\equal{\custom@mode}{academic}}{}{%
    \vskip 0.8em%
    \doccontrolblock
  }%
  \vskip 1.2em%
}

% ------------------------------------------------------------------------------
% Section Headings
% ------------------------------------------------------------------------------
\ifthenelse{\equal{\custom@mode}{academic}}{
  % SPIE / Academic style: centered uppercase
  \def\sectfont{\centering\large\bfseries\scshape\color{primarycolor}}
  \def\subsectfont{\raggedright\large\bfseries\color{primarycolor}}
  \def\subsubsectfont{\raggedright\normalsize\bfseries}
  
  \renewcommand\section{\@startsection{section}{1}{\z@}%
    {-2.5ex plus -1ex minus -0.5ex}{0.8ex plus 0.2ex}{\sectfont}}
  \renewcommand\subsection{\@startsection{subsection}{2}{\z@}%
    {-1.8ex plus -1ex minus -0.5ex}{0.5ex plus 0.2ex}{\subsectfont}}
  \renewcommand\subsubsection{\@startsection{subsubsection}{3}{\z@}%
    {-1.2ex plus -1ex minus -0.5ex}{0.3ex plus 0.2ex}{\subsubsectfont}}
}{
  % Report & Proposal style: Left-aligned
  \def\sectfont{\raggedright\Large\bfseries\color{primarycolor}}
  \def\subsectfont{\raggedright\large\bfseries\color{primarycolor}}
  \def\subsubsectfont{\raggedright\normalsize\bfseries\color{secondarycolor}}
  
  \renewcommand\section{\@startsection{section}{1}{\z@}%
    {-2.5ex plus -1ex minus -0.5ex}{1.0ex plus 0.2ex}{\sectfont}}
  \renewcommand\subsection{\@startsection{subsection}{2}{\z@}%
    {-1.8ex plus -1ex minus -0.5ex}{0.6ex plus 0.2ex}{\subsectfont}}
  \renewcommand\subsubsection{\@startsection{subsubsection}{3}{\z@}%
    {-1.2ex plus -1ex minus -0.5ex}{0.4ex plus 0.2ex}{\subsubsectfont}}
}

% ------------------------------------------------------------------------------
% Specialized Environments (Abstract, Executive Summary, Callouts, Revision History)
% ------------------------------------------------------------------------------

% Abstract environment
\renewenvironment{abstract}{%
  \par\vspace{0.5em}
  \begin{center}%
    {\bfseries\scshape\color{primarycolor} Abstract}%
  \end{center}%
  \begin{quote}\small
}{%
  \end{quote}\par\vspace{0.5em}
}

% Executive Summary environment
\newenvironment{execsummary}[1][Executive Summary]{%
  \begin{tcolorbox}[
    colback=lightbg,
    colframe=primarycolor,
    fonttitle=\bfseries\large,
    title=#1,
    arc=3pt,
    boxrule=1pt,
    left=10pt, right=10pt, top=8pt, bottom=8pt
  ]
}{%
  \end{tcolorbox}
}

% Callout / Key Takeaways Box
\newenvironment{callout}[1][Key Takeaway]{%
  \begin{tcolorbox}[
    colback=blue!5!white,
    colframe=accentcolor,
    fonttitle=\bfseries,
    title=#1,
    arc=2pt,
    boxrule=0.8pt,
    left=8pt, right=8pt, top=6pt, bottom=6pt
  ]
}{%
  \end{tcolorbox}
}

% Document Revision History table environment
\newenvironment{revisionhistory}{%
  \subsection*{Document Revision History}
  \noindent
  \begin{tabularx}{\textwidth}{@{}l c l X@{}}
    \toprule
    \textbf{Version} & \textbf{Date} & \textbf{Author} & \textbf{Summary of Changes} \\
    \midrule
}{%
    \bottomrule
  \end{tabularx}\par\vspace{1em}
}

% Keywords macro
\providecommand{\keywords}[1]{%
  \par\vspace{0.5em}
  \noindent\small\textbf{Keywords:} #1%
  \par\vspace{1em}
}

% Acknowledgments environment & command
\newenvironment{acknowledgments}{%
  \section*{Acknowledgments}%
}{%
}
\let\acknowledgements\acknowledgments
\let\endacknowledgements\endacknowledgements

% ------------------------------------------------------------------------------
% Float Positioning & Table Spacing
% ------------------------------------------------------------------------------
\setlength{\floatsep}{12pt plus 2pt minus 2pt}
\setlength{\textfloatsep}{16pt plus 2pt minus 4pt}
\setlength{\intextsep}{12pt plus 2pt minus 2pt}
\renewcommand{\topfraction}{0.85}
\renewcommand{\bottomfraction}{0.7}
\renewcommand{\textfraction}{0.15}
\renewcommand{\floatpagefraction}{0.66}
