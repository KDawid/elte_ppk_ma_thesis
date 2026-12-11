%% MIT License
%%
%% Version 2.4, 2024/04/26
%% Copyright (c) 2013-2024 Máté Cserép <mcserep@inf.elte.hu>, Bálint Bognár
%%
%% Permission is hereby granted, free of charge, to any person obtaining a copy
%% of this software and associated documentation files (the "Software"), to deal
%% in the Software without restriction, including without limitation the rights
%% to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
%% copies of the Software, and to permit persons to whom the Software is
%% furnished to do so, subject to the following conditions:
%%
%% The above copyright notice and this permission notice shall be included in all
%% copies or substantial portions of the Software.
%%
%% THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
%% IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
%% FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
%% AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
%% LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
%% OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
%% SOFTWARE.
%%
%% -----------------------------------------------------------------------------
%%
%% The original 1.x versions of the CTAN package were developed by
%% Dániel Majoros, under the LaTeX Project Public License version 1.2 or later.
%% This updated work is a complete rewrite with no connection
%% to the original package.
%%
%% -----------------------------------------------------------------------------
%%
%% MODIFICATION NOTICE
%% This file is a modified derivative of "elteikthesis.cls" version 2.4
%% (2024/04/26), https://github.com/mcserep/elteikthesis, adapted for the
%% ELTE PPK Psychology MA thesis (research part). Changes are listed in
%% CHANGES.md. Modifications Copyright (c) 2026 David Kelemen, released under
%% the same MIT License. The upstream notice above must stay in all copies.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{elteppkthesis}[2026/11/29 ELTE PPK Psychology MA thesis template (derived from elteikthesis 2.4)]

\RequirePackage{etoolbox}
\RequirePackage{xparse}

% ------------------------------
% Options (PPK: single-sided, TNR 12 pt, single spacing, 2.5 cm margins)
% Class options (all optional):
%   hungarian | english   thesis language (default: hungarian); labels, cover texts
%                         and hyphenation follow it automatically
%   intake=YYYY           year you STARTED the MA: 2017-2024 -> APA 6 rules,
%                         2025 or later -> APA 7 rules (default: APA 7)
%   apa6 | apa7           same as intake=, set the citation style directly
%   hubib                 Hungarian wording in the APA reference list ("és", "mtsai");
%                         opt-in, see README (needs biblatex-apa)
%   final                 hides todo notes
% Page layout, front matter and chapter structure are identical in all variants.
\newtoggle{apasix}\togglefalse{apasix}
\newtoggle{hubib}\togglefalse{hubib}
\def\ppk@lang{hungarian}
\DeclareOption{apa6}{\toggletrue{apasix}}
\DeclareOption{apa7}{\togglefalse{apasix}}
\DeclareOption{hungarian}{\def\ppk@lang{hungarian}}
\DeclareOption{english}{\def\ppk@lang{english}}
\DeclareOption{hubib}{\toggletrue{hubib}}
\def\ppk@intake#1{\ifnum#1<2025 \toggletrue{apasix}\else\togglefalse{apasix}\fi}
\def\ppk@optparse#1=#2=#3\relax{%
  \ifstrequal{#1}{intake}{\ppk@intake{#2}}{\PassOptionsToClass{#1}{report}}}
\DeclareOption*{\expandafter\ppk@optparse\CurrentOption==\relax}
\ProcessOptions\relax
\LoadClass[a4paper, 12pt, oneside]{report}
% ------------------------------

% ------------------------------
% Encoding, fonts, language
\RequirePackage{iftex}
\iftutex
  \RequirePackage{fontspec}
  % Times New Roman if installed, otherwise a metric-compatible Times clone
  \IfFontExistsTF{Times New Roman}
    {\setmainfont{Times New Roman}}
    {\setmainfont{TeX Gyre Termes}}
\else
  \RequirePackage[utf8]{inputenc}
  \RequirePackage[T1]{fontenc}
  \RequirePackage{mathptmx} % Times-compatible (Nimbus Roman); not literally TNR
\fi
\RequirePackage{microtype}
%\RequirePackage[hungarian, english]{babel}
\RequirePackage[main=\ppk@lang,english,hungarian]{babel}
\RequirePackage{indentfirst}
% ------------------------------

% ------------------------------
% Page geometry: 2.5 cm on every side (no binding margin, electronic submission)
\RequirePackage[a4paper, margin=25mm, marginparwidth=20mm, marginparsep=3mm]{geometry}
% Single line spacing is the LaTeX default; first-line indent as in APA (1.27 cm)
\setlength{\parindent}{1.27cm}
\clubpenalty=3000
\widowpenalty=3000
\frenchspacing
\sloppy
% Continuous arabic page numbering from the cover page, centred in the footer
\pagestyle{plain}
% ------------------------------

% ------------------------------
% Metadata
\DeclareDocumentCommand{\author}{m}{\def\authorname{#1}\def\@author{#1}}
\DeclareDocumentCommand{\title}{m}{\def\thesistitle{#1}\def\@title{#1}}
\DeclareDocumentCommand{\date}{m}{\def\thesisyear{#1}\def\@date{#1}}
\NewDocumentCommand{\supervisor}{m}{\def\supname{#1}}
\NewDocumentCommand{\supervisortitle}{m}{\def\suptitle{#1}}
\NewDocumentCommand{\city}{m}{\def\cityname{#1}}
\NewDocumentCommand{\collaboration}{m}{\def\ppk@collab{#1}}
\def\cityname{Budapest}
\def\thesisyear{\number\year}  % default: current year (override with \date)
% ------------------------------

% ------------------------------
% Language dependent labels (cover texts follow the faculty's requirement doc)
\def\ppk@labels@hu{%
  \def\ppk@univ{EÖTVÖS LORÁND TUDOMÁNYEGYETEM}%
  \def\ppk@fac{PEDAGÓGIAI ÉS PSZICHOLÓGIAI KAR}%
  \def\ppk@prog{PSZICHOLÓGIA SZAK}%
  \def\ppk@thesis{DIPLOMAMUNKA}%
  \def\ppk@part{KUTATÁSI RÉSZ}%
  \def\suplabel{Témavezető}%
  \def\originalitylabel{Eredetiségnyilatkozat}%
  \def\supdeclabel{Témavezetői nyilatkozat}%
  \def\abstractlabel{Absztrakt}%
  \def\keywordslabel{Kulcsszavak}%
  \def\biblabel{Irodalomjegyzék}%
  \def\appendixlabel{Mellékletek}%
  \def\lstfigurelabel{Ábrák jegyzéke}%
  \def\lsttablelabel{Táblázatok jegyzéke}%
  \def\contentslabel{Tartalomjegyzék}%
  \long\def\ppk@origtext{Alulírott \authorname{}, az Eötvös Loránd Tudományegyetem Pedagógiai és Pszichológiai Karának pszichológia MA szakos hallgatója kijelentem, hogy a „\thesistitle” című diplomamunkám (kutatási rész) saját szellemi termékem. A dolgozat elkészítése során a hivatkozások és idézések szabályait betartottam.}%
  \long\def\ppk@collabintro{Kollaboráció esetén a résztvevők és a munkához való hozzájárulásuk:}%
  \long\def\ppk@suptext{Alulírott \supname{} (\suptitle{}), \authorname{} „\thesistitle” című diplomamunkájának (kutatási rész) témavezetője hozzájárulok a diplomamunka benyújtásához.}%
  \def\ppk@sigdate{\cityname, \rule{3cm}{0.4pt}}%
  \def\ppk@sigline{aláírás}%
}
\def\ppk@labels@en{%
  \def\ppk@univ{EÖTVÖS LORÁND UNIVERSITY}%
  \def\ppk@fac{FACULTY OF EDUCATION AND PSYCHOLOGY}%
  \def\ppk@prog{PSYCHOLOGY MA}%
  \def\ppk@thesis{MASTER'S THESIS}%
  \def\ppk@part{RESEARCH PART}%
  \def\suplabel{Supervisor}%
  \def\originalitylabel{Declaration of originality}%
  \def\supdeclabel{Supervisor's declaration}%
  \def\abstractlabel{Abstract}%
  \def\keywordslabel{Keywords}%
  \def\biblabel{References}%
  \def\appendixlabel{Appendices}%
  \def\lstfigurelabel{List of Figures}%
  \def\lsttablelabel{List of Tables}%
  \def\contentslabel{Contents}%
  \long\def\ppk@origtext{I, the undersigned \authorname{}, MA student of Psychology at the Faculty of Education and Psychology of Eötvös Loránd University, declare that my thesis (research part) entitled “\thesistitle” is my own intellectual work. I followed the rules of citation and quotation while preparing it.}%
  \long\def\ppk@collabintro{In case of collaboration, the participants and their contributions:}%
  \long\def\ppk@suptext{I, the undersigned \supname{} (\suptitle{}), supervisor of the thesis (research part) entitled “\thesistitle” by \authorname{}, agree to its submission.}%
  \def\ppk@sigdate{\cityname, \rule{3cm}{0.4pt}}%
  \def\ppk@sigline{signature}%
}
% The thesis language is taken from the class option; \documentlang stays available
\AtBeginDocument{\expandafter\documentlang\expandafter{\ppk@lang}}

\NewDocumentCommand{\documentlang}{m}{%
  \selectlanguage{#1}%
  \ifstrequal{#1}{hungarian}{\ppk@labels@hu}{\ppk@labels@en}%
  \renewcommand{\contentsname}{\contentslabel}%
  \renewcommand{\listfigurename}{\lstfigurelabel}%
  \renewcommand{\listtablename}{\lsttablelabel}%
  \renewcommand{\bibname}{\biblabel}%
  \renewcommand{\appendixname}{\appendixlabel}%
}
% ------------------------------

% ------------------------------
% Headings (APA-like: bold, sentence layout, no "Chapter N" line)
\RequirePackage{titlesec}
\titleformat{\chapter}{\normalfont\Large\bfseries}{\thechapter.}{0.6em}{}
\titlespacing*{\chapter}{0pt}{0pt}{18pt}
\titleformat{\section}{\normalfont\large\bfseries}{\thesection}{0.6em}{}
\titleformat{\subsection}{\normalfont\normalsize\bfseries}{\thesubsection}{0.6em}{}
\titleformat{\subsubsection}{\normalfont\normalsize\bfseries\itshape}{\thesubsubsection}{0.6em}{}
% ------------------------------

% ------------------------------
% Graphics, tables, captions
\RequirePackage{graphicx}
\RequirePackage{float}
\RequirePackage{booktabs}   % APA-style tables: horizontal rules only
\RequirePackage{multirow}
\RequirePackage{longtable}
\RequirePackage{array}
\RequirePackage{makecell}
\RequirePackage{subcaption}
\RequirePackage[justification=centering, labelfont=bf]{caption}
\graphicspath{{./images/}}
\DeclareGraphicsExtensions{.pdf,.png,.jpg}
% Tables: caption above; figures: caption below
\captionsetup[table]{position=above}
\captionsetup[figure]{position=below}
% ------------------------------

% ------------------------------
% Lists, quotes, colour, footnotes
\RequirePackage[shortlabels]{enumitem}
\setlist{nosep}
\RequirePackage{xcolor}
\RequirePackage{chngcntr}
\counterwithout{footnote}{chapter}
\interfootnotelinepenalty=10000
% Block quotation for quotes of 40+ words: no quotation marks, 1.27 cm indent
\NewDocumentEnvironment{longquote}{}%
  {\list{}{\leftmargin=1.27cm \rightmargin=0pt \topsep=6pt}\item\relax}%
  {\endlist}
% ------------------------------

% ------------------------------
% Links, appendices, todos
\RequirePackage[pdfborder={0 0 0}, unicode, pdfusetitle]{hyperref}
\RequirePackage{bookmark}
\RequirePackage{pdfpages}  % e.g. \includepdf for the signed declarations
\RequirePackage[color=yellow!40, obeyFinal]{todonotes} % use class option "final" to hide
% ------------------------------

% ------------------------------
% ------------------------------
% Bibliography: APA 7 via biblatex-apa, APA 6 via the legacy biblatex-apa6
% (separate package, style name "apa6"; the old "apa6" option no longer exists)
\RequirePackage[autostyle=true]{csquotes}
\def\ppk@bibstyle{authoryear}   % fallback
\def\ppk@bibsuffix{}
\iftoggle{apasix}
  {\IfFileExists{apa6.bbx}
    {\def\ppk@bibstyle{apa6}\def\ppk@bibsuffix{apa6}}
    {\ClassWarningNoLine{elteppkthesis}{biblatex-apa6 not found: falling back
       to the authoryear style. Install biblatex-apa6 for APA 6 reference lists}}}
  {\IfFileExists{apa.bbx}
    {\def\ppk@bibstyle{apa}\def\ppk@bibsuffix{apa}}
    {\ClassWarningNoLine{elteppkthesis}{biblatex-apa not found: falling back
       to the authoryear style. Install biblatex-apa for APA 7 reference lists}}}
\edef\ppk@biblatexopts{backend=biber,style=\ppk@bibstyle}
\expandafter\RequirePackage\expandafter[\ppk@biblatexopts]{biblatex}
\ifdefempty{\ppk@bibsuffix}{}{%
  \edef\ppk@tmp{\noexpand\DeclareLanguageMapping{english}{english-\ppk@bibsuffix}}%
  \ppk@tmp}
% Optional (class option hubib): Hungarian wording in APA references
\iftoggle{hubib}{\ifdefempty{\ppk@bibsuffix}{}{%
  \edef\ppk@tmp{\noexpand\DeclareLanguageMapping{hungarian}{english-\ppk@bibsuffix}}%
  \ppk@tmp
  \DefineBibliographyStrings{hungarian}{and={és}, andothers={és mtsai\adddot}}}}{}
% ------------------------------

% ------------------------------
% Front matter pages
% External cover (külső címoldal)
\NewDocumentCommand{\makecover}{}{%
  \clearpage\begingroup
    \thispagestyle{empty}
    \begin{center}
      {\large\bfseries \ppk@univ\par}\medskip
      {\large\bfseries \ppk@fac\par}\medskip
      {\large\bfseries \ppk@prog\par}
      \vspace{5cm}
      {\Large\bfseries \ppk@thesis\par}\medskip
      {\Large\bfseries \ppk@part\par}
    \end{center}
    \vfill
    \noindent\authorname\par
    \vspace{2cm}
    \begin{center}\thesisyear\end{center}
  \endgroup\clearpage%
}
% Inner title page (belső címoldal)
\renewcommand{\maketitle}{%
  \clearpage\begingroup
    \thispagestyle{empty}
    \begin{center}
      {\large\bfseries \ppk@univ\par}\medskip
      {\large\bfseries \ppk@fac\par}\medskip
      {\large\bfseries \ppk@prog\par}
      \vspace{4cm}
      {\LARGE\bfseries \thesistitle\par}
    \end{center}
    \vfill
    \noindent\begin{minipage}[t]{0.48\textwidth}\raggedright
      \authorname
    \end{minipage}\hfill
    \begin{minipage}[t]{0.48\textwidth}\raggedleft
      \suplabel:\\ \supname\\ \suptitle
    \end{minipage}
    \vspace{2cm}
    \begin{center}\thesisyear\end{center}
  \endgroup\clearpage%
}
% Signed declarations. NOTE: the faculty provides an official form; replace
% these generated pages with \includepdf{...} of the signed original.
\NewDocumentCommand{\ppk@signature}{}{%
  \vspace{2cm}\noindent
  \ppk@sigdate\hfill
  \begin{tabular}[t]{@{}c@{}}\rule{6cm}{0.4pt}\\ \ppk@sigline\end{tabular}%
}
\NewDocumentCommand{\originalitydeclaration}{}{%
  \chapter*{\originalitylabel}\thispagestyle{plain}
  \noindent\ppk@origtext\par
  \ifdef{\ppk@collab}{\medskip\noindent\ppk@collabintro\par\ppk@collab\par}{}
  \ppk@signature\clearpage
}
\NewDocumentCommand{\supervisordeclaration}{}{%
  \chapter*{\supdeclabel}\thispagestyle{plain}
  \noindent\ppk@suptext\par
  \ppk@signature\clearpage
}
% Abstract (not counted in the word limit) and keywords
\NewDocumentEnvironment{thesisabstract}{o}%
  {\chapter*{\IfNoValueTF{#1}{\abstractlabel}{#1}}\thispagestyle{plain}}%
  {\par\clearpage}
\NewDocumentCommand{\thesiskeywords}{O{\keywordslabel} m}{%
  \par\medskip\noindent\textbf{#1:} #2\par}
% Contents followed by the list of figures and tables (required together)
\NewDocumentCommand{\makecontents}{}{%
  \tableofcontents\clearpage
  \listoffigures\clearpage
  \listoftables\clearpage
}
% Bibliography with a TOC entry
\NewDocumentCommand{\makebibliography}{}{%
  \clearpage\phantomsection
  \printbibliography[title=\biblabel, heading=bibintoc]%
}
