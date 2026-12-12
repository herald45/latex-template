% utc-report.cls -- rapport UTC (UV, projet, TX...)
% Page de garde à filets jaunes, en-tête avec la section courante et l'UV,
% sections soulignées en jaune UTC, puces jaunes.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{utc-report}[2026/12/12 Rapport UTC]

\LoadClass[a4paper,12pt]{article}

\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[french]{babel}
\RequirePackage{lmodern}
\RequirePackage{graphicx}
\RequirePackage[headheight=62pt,vmargin=3cm,textwidth=16cm]{geometry}
\RequirePackage{float}
\RequirePackage{xspace}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage[normalem]{ulem}
\RequirePackage{titlesec}
\RequirePackage{etoolbox}
\RequirePackage{csvsimple}
\RequirePackage{xstring}
\RequirePackage{booktabs}
\RequirePackage{csquotes}
\RequirePackage{caption}
\RequirePackage{subcaption}
\RequirePackage{utc-colors}
\RequirePackage[hidelinks]{hyperref}

\frenchsetup{SmallCapsFigTabCaptions=false}
\captionsetup{labelfont=bf,textfont=it}
\pagestyle{fancy}

% ===== MÉTADONNÉES =====
\newcommand{\UV}[1]{\def\theUV{#1}}
\renewcommand{\title}[1]{\def\thetitle{#1}}
\newcommand{\subtitle}[1]{\def\thesubtitle{#1}}
\renewcommand{\author}[1]{\def\theauthor{#1}}
\newcommand{\supervisor}[1]{\def\thesupervisor{#1}}
\newcommand{\partnerlogotitle}[1]{\def\thepartnerlogotitle{#1}}
\newcommand{\partnerlogofooter}[1]{\def\thepartnerlogofooter{#1}}
\newcommand{\citationsfile}[1]{\def\thecitationsfile{#1}}
\UV{UV}\title{Titre du rapport}\author{Auteur}
\citationsfile{annexes/citations.csv}

\makeatletter

% ===== LOGOS (chargés seulement s'ils existent dans branding/) =====
% Les logos officiels ne sont pas versionnés : voir branding/README.md.
\newcommand{\utc@logo}[2]{\IfFileExists{#2}{\includegraphics[#1]{#2}}{}}
\newcommand{\utc@titlelogo}{%
  \IfFileExists{branding/utc_su_logo.png}%
    {\includegraphics[width=7cm]{branding/utc_su_logo.png}}%
    {{\Huge\bfseries\color{utcgray}UTC}\par{\small\color{utcgray}Université de Technologie de Compiègne}}}

\newcommand{\displaysupervisor}{%
  \@ifundefined{thesupervisor}{}{\large{\thesupervisor}\\[0.5cm]}}
\newcommand{\displaypartnerlogotitle}{%
  \@ifundefined{thepartnerlogotitle}{}{\utc@logo{width=5cm}{\thepartnerlogotitle}}}
\newcommand{\displaypartnerlogofooter}{%
  \@ifundefined{thepartnerlogofooter}{}{\hspace{0.5cm}\utc@logo{height=0.5cm}{\thepartnerlogofooter}}}

% ===== EN-TÊTE ET PIED DE PAGE =====
\renewcommand{\headrulewidth}{0.5pt}
\renewcommand{\footrulewidth}{1.5pt}
\setlength{\footskip}{15mm}
\renewcommand{\footrule}{{\color{utcyellow}\hrule width\headwidth height\footrulewidth\vskip+2mm}}

\lhead{\utc@logo{height=1cm}{branding/utc_icon.png} \parbox[b]{0.8\headwidth}{\raggedright\small\leftmark}}
\rhead{\theUV}
\cfoot{\thepage}
\lfoot{\small{\def\\{\unskip, }\theauthor}}
\rfoot{\utc@logo{height=0.5cm}{branding/utc_icon.png}\displaypartnerlogofooter}

% ===== SECTIONS =====
\newcommand\sectionuline{%
  \bgroup\markoverwith{\textcolor{utcyellow}{\rule[-0.5ex]{0.1mm}{0.5mm}}}\ULon}

% Le soulignement s'applique au texte du titre seul (dernier argument de
% \titleformat) : ulem peut ainsi couper un titre long en fin de ligne. Le
% numéro et l'espace qui le suit sont soulignés aussi, pour un trait continu.
\titleformat{\section}{\normalfont\LARGE\bfseries\raggedright}%
  {\sectionuline{\thesection.\hspace{0.5em}}}{0pt}{\sectionuline}
\titlespacing*{\section}{0pt}{3.5ex plus 1ex minus .2ex}{2.3ex plus .2ex}
\renewcommand\subsection{\@startsection{subsection}{2}{0em}%
  {-3ex \@plus -0.8ex \@minus -.2ex}{1.8ex \@plus .2ex}%
  {\normalfont\Large\bfseries\raggedright}}
\renewcommand\subsubsection{\@startsection{subsubsection}{3}{0em}%
  {-2.5ex \@plus -0.6ex \@minus -.2ex}{1.8ex \@plus .2ex}%
  {\normalfont\large\bfseries\color{utcgray}\raggedright}}
\renewcommand\paragraph{\@startsection{paragraph}{4}{3em}%
  {-2ex \@plus -0.4ex \@minus -.2ex}{1.3ex \@plus .2ex}%
  {\normalfont\large\bfseries\color{utcgraylight}\raggedright}}
\def\@seccntformat#1{\csname the#1\endcsname.\hspace{0.5em}}

% Titres longs avec retours à la ligne manuels
\newcommand{\longtitle}[2][]{%
  \ifstrempty{#1}{\textbf{\large #2}}{\textbf{\large #1}\ifstrempty{#2}{}{\\\textbf{\large #2}}}}

% ===== PAGE DE GARDE =====
\newcommand{\maketitlepage}{%
  \thispagestyle{empty}\setcounter{page}{0}%
  \begin{center}
    \utc@titlelogo\par\vspace{1cm}%
    \displaypartnerlogotitle\par
    \vspace{3cm}%
    {\color{utcyellow}\rule{\linewidth}{0.8mm}}\par\vspace{2mm}%
    {\Huge\bfseries\theUV\\\thetitle\par}%
    \ifdefined\thesubtitle\vspace{0.5cm}{\LARGE\itshape\thesubtitle\par}\fi
    \vspace{2mm}{\color{utcyellow}\rule{\linewidth}{0.8mm}}\par
    \vspace{2cm}%
    {\Large\theauthor\\[0.5cm]}%
    \displaysupervisor
    \vfill
    {\Large\today}%
  \end{center}
  \pagebreak}

% ===== PUCES JAUNES UTC =====
\newif\ifutc@customitemize\utc@customitemizetrue
\newcommand{\disableutcitemize}{\utc@customitemizefalse}
\AtBeginDocument{%
  \ifutc@customitemize
    \setlist[itemize,1]{label=\raisebox{0.1ex}{\textcolor{utcyellow}{\large$\bullet$}},labelsep=0.6em,left=1.5em}%
    \setlist[itemize,2]{label=\textcolor{utcgray}{$\circ$}}%
  \fi}

% ===== CITATION D'ENTRETIEN =====
% \citeentretien{id} affiche la citation dont la colonne id vaut {id}
% dans le CSV séparé par des barres verticales (id|texte|entretien|participant), car babel french rend « ; » actif.
\newcommand{\citeentretien}[1]{%
  \csvreader[head to column names,separator=pipe,filter equal={\id}{#1}]{\thecitationsfile}{}{%
    \par\noindent
    \begin{minipage}{\linewidth}\raggedright
      \emph{«~\texte~»}\par\vspace{0.2em}
      \hfill\scriptsize(Entretien \entretien, \textsc{\participant})
    \end{minipage}\par\vspace{0.5em}}}

\makeatother
