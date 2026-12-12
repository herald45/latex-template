% utc-partner-report.cls -- rapport UTC co-signé avec une entreprise
% (rapport d'apprentissage AE01/AE02, stage, projet industriel).
% Double identité visuelle : jaune UTC + couleur de l'entreprise, logos côte
% à côte, filets bicolores, champs tuteur UTC / maître d'apprentissage.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{utc-partner-report}[2026/12/12 Rapport UTC x entreprise]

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
\RequirePackage{parskip}

% Couleurs de l'entreprise : redéfinissez-les dans main.tex avec \definecolor.
% Valeurs par défaut : bleu inspiré du logo Safran.
\definecolor{partner}{RGB}{78,93,120}
\definecolor{partnerlight}{RGB}{134,154,184}
\definecolor{partnerdark}{RGB}{45,55,75}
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
\newcommand{\partner}[1]{\def\thepartner{#1}}
\newcommand{\partnerlogo}[1]{\def\thepartnerlogo{#1}}
\newcommand{\tuteurentreprise}[1]{\def\thetuteurentreprise{#1}}
\newcommand{\service}[1]{\def\theservice{#1}}
\newcommand{\periode}[1]{\def\theperiode{#1}}
\partner{Entreprise}\partnerlogo{branding/partner_logo.png}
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

\newcommand{\partner@logo}[1]{%
  \IfFileExists{\thepartnerlogo}{\includegraphics[#1]{\thepartnerlogo}}%
    {{\Large\bfseries\color{partner}\thepartner}}}
\newcommand{\utc@field}[2]{\@ifundefined{#2}{}{\large\textbf{#1 :} \csname #2\endcsname\\[0.3cm]}}
\newcommand{\displayfields}{%
  \utc@field{Tuteur UTC}{thesupervisor}%
  \utc@field{Maître d'apprentissage}{thetuteurentreprise}%
  \utc@field{Service}{theservice}%
  \utc@field{Période}{theperiode}}
\newcommand{\bicolorrule}[1]{%
  {\color{utcyellow}\rule{0.49\linewidth}{#1}}\hfill{\color{partner}\rule{0.49\linewidth}{#1}}}

% ===== EN-TÊTE ET PIED DE PAGE =====
\renewcommand{\headrulewidth}{0.5pt}
\renewcommand{\footrulewidth}{1.5pt}
\setlength{\footskip}{15mm}
\renewcommand{\footrule}{{\color{utcyellow}\rule{0.5\headwidth}{\footrulewidth}}{\color{partner}\rule{0.5\headwidth}{\footrulewidth}}\vskip+2mm}

\lhead{\utc@logo{height=1cm}{branding/utc_icon.png} \parbox[b]{0.8\headwidth}{\raggedright\small\leftmark}}
\rhead{\color{partner}\textbf{\theUV}}
\cfoot{\thepage}
\lfoot{\small{\def\\{\unskip, }\theauthor}}
% Sans logo, le nom de l'entreprise s'affiche en texte. S'il dépasse 40 % de
% la largeur, il passe en petit sur plusieurs lignes au lieu de déborder.
\newsavebox{\partner@namebox}
\newcommand{\partner@footer}{%
  \IfFileExists{\thepartnerlogo}%
    {\raisebox{-0.2cm}{\includegraphics[height=0.6cm]{\thepartnerlogo}}}%
    {\sbox{\partner@namebox}{\Large\bfseries\color{partner}\thepartner}%
     \ifdim\wd\partner@namebox>0.4\headwidth
       \parbox[b]{0.4\headwidth}{\raggedleft\small\bfseries\color{partner}\thepartner}%
     \else\raisebox{-0.2cm}{\usebox{\partner@namebox}}\fi}}
\rfoot{\partner@footer}

% ===== SECTIONS =====
\newcommand\sectionuline{%
  \bgroup\markoverwith{\textcolor{utcyellow}{\rule[-0.5ex]{0.1mm}{0.5mm}}}\ULon}

% Le soulignement s'applique au texte du titre seul (dernier argument de
% \titleformat) : ulem peut ainsi couper un titre long en fin de ligne. Le
% numéro et l'espace qui le suit sont soulignés aussi, pour un trait continu.
\titleformat{\section}{\normalfont\LARGE\bfseries\raggedright\color{partner}}%
  {\sectionuline{\thesection.\hspace{0.5em}}}{0pt}{\sectionuline}
\titlespacing*{\section}{0pt}{3.5ex plus 1ex minus .2ex}{2.3ex plus .2ex}
\renewcommand\subsection{\@startsection{subsection}{2}{0em}%
  {-3ex \@plus -0.8ex \@minus -.2ex}{1.8ex \@plus .2ex}%
  {\normalfont\Large\bfseries\raggedright\color{partnerdark}}}
\renewcommand\subsubsection{\@startsection{subsubsection}{3}{0em}%
  {-2.5ex \@plus -0.6ex \@minus -.2ex}{1.8ex \@plus .2ex}%
  {\normalfont\large\bfseries\color{partnerlight}\raggedright}}
\renewcommand\paragraph{\@startsection{paragraph}{4}{3em}%
  {-2ex \@plus -0.4ex \@minus -.2ex}{1.3ex \@plus .2ex}%
  {\normalfont\large\bfseries\color{utcgray}\raggedright}}
\def\@seccntformat#1{\csname the#1\endcsname.\hspace{0.5em}}

% Titres longs avec retours à la ligne manuels
\newcommand{\longtitle}[2][]{%
  \ifstrempty{#1}{\textbf{\large #2}}{\textbf{\large #1}\ifstrempty{#2}{}{\\\textbf{\large #2}}}}

% ===== PAGE DE GARDE =====
\newcommand{\maketitlepage}{%
  \thispagestyle{empty}\setcounter{page}{0}%
  \begin{center}
    \begin{minipage}[c]{0.45\linewidth}\centering\utc@titlelogo\end{minipage}\hfill
    \begin{minipage}[c]{0.45\linewidth}\centering\partner@logo{width=6cm}\end{minipage}\par
    \vspace{2.5cm}%
    \bicolorrule{0.8mm}\par\vspace{0.5cm}%
    {\Huge\bfseries\color{partnerdark}\theUV\par}\vspace{0.4cm}%
    {\Huge\bfseries\color{partner}\thetitle\par}%
    \ifdefined\thesubtitle\vspace{0.5cm}{\LARGE\itshape\color{utcgray}\thesubtitle\par}\fi
    \vspace{0.5cm}\bicolorrule{0.8mm}\par
    \vspace{2cm}%
    {\Large\bfseries\color{partnerdark}\theauthor\par}\vspace{0.8cm}%
    \displayfields
    \vfill
    {\Large\color{utcgray}\today}%
  \end{center}
  \pagebreak}

% ===== PUCES JAUNES UTC =====
\newif\ifutc@customitemize\utc@customitemizetrue
\newcommand{\disableutcitemize}{\utc@customitemizefalse}
\AtBeginDocument{%
  \ifutc@customitemize
    \setlist[itemize,1]{label=\raisebox{0.1ex}{\textcolor{utcyellow}{\large$\bullet$}},labelsep=0.6em,left=1.5em}%
    \setlist[itemize,2]{label=\textcolor{partner}{$\circ$}}%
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
