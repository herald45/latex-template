% resume.cls -- CV une page, sobre, lisible par les ATS (pdfLaTeX / Overleaf)
% Choix appuyés sur les bonnes pratiques recruteurs (conseil, banque) :
%   - une colonne, filets fins, dates alignées à droite ;
%   - Palatino : le symbole € et les accents restent extractibles par les ATS ;
%   - titres de section en MAJUSCULES (les petites capitales cassent l'extraction) ;
%   - marges >= 0,6 pouce, gras réservé aux organisations.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{resume}[2026/12/12 CV une page]

\LoadClass[10pt,a4paper]{article}

\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage{textcomp}
\RequirePackage{mathpazo}
\RequirePackage[a4paper,top=1.5cm,bottom=1.4cm,left=1.7cm,right=1.7cm]{geometry}
\RequirePackage{enumitem}
\RequirePackage{titlesec}
\RequirePackage{tabularx}
\RequirePackage[hidelinks]{hyperref}

\pagestyle{empty}
\setlength{\parindent}{0pt}
\setlength{\tabcolsep}{0pt}
\raggedright
\linespread{1.12}

% Sections : MAJUSCULES + filet fin
\titleformat{\section}{\bfseries}{}{0pt}{\MakeUppercase}[\vspace{-7pt}\rule{\textwidth}{0.4pt}]
\titlespacing*{\section}{0pt}{12pt}{6pt}

% Puces compactes
\setlist[itemize]{leftmargin=1.0em,label={\raisebox{0.15ex}{\scriptsize$\bullet$}},
  topsep=1pt,itemsep=2pt,parsep=0pt,partopsep=0pt}

% En-tête : \cvheader{Nom}{contact 1 \cvsep contact 2 ...}
\newcommand{\cvsep}{\enspace$\cdot$\enspace}
\newcommand{\cvheader}[2]{%
  \begin{center}
    {\fontsize{20}{24}\selectfont\bfseries #1}\\[5pt]
    #2
  \end{center}\vspace{-6pt}}

% Entrée : \entry{Organisation}{Lieu}{Poste ou diplôme}{Dates}
\newcommand{\entry}[4]{%
  \begin{tabularx}{\textwidth}{@{}X@{\hspace{1em}}r@{}}
    \textbf{#1} & #2 \\
    \textit{#3} & \textit{#4} \\
  \end{tabularx}\par\vspace{-1pt}}

% Entrée sur une ligne (projets, postes courts) : \oneline{Texte}{Dates}
\newcommand{\oneline}[2]{%
  \begin{tabularx}{\textwidth}{@{}X@{\hspace{1em}}r@{}} #1 & \textit{#2} \\ \end{tabularx}\par\vspace{-1pt}}

% Espace entre deux entrées
\newcommand{\gap}{\vspace{7pt}}

% Espace réservé à compléter (à supprimer avant envoi)
\newcommand{\ph}[1]{\textbf{[#1]}}
