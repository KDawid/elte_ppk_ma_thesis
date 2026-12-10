# Changes relative to upstream `elteikthesis` 2.4 (2024/04/26)

## Class (`elteppkthesis.cls`)
- **Renamed** from `elteikthesis` so it cannot be confused with the upstream class.
- **Layout** changed to the PPK Psychology MA research-part rules: Times New Roman 12 pt (TeX Gyre Termes / Nimbus Roman as fallback), **single** line spacing (upstream: 1.5), **2.5 cm margins on all sides** (upstream: 3.5 cm left), single-sided only, continuous page numbering from the cover.
- **Removed** IK-specific features: `twoside`, `parspace`/`noindent`/`nohyp` options, running headers, nomenclature, algorithms, listings/minted, index, ELTE logo handling, theorem environments, rotating/adjustbox.
- **Added** PPK front matter: `\makecover` (external cover), `\maketitle` (inner title page with author left, supervisor and position right), `\originalitydeclaration`, `\supervisordeclaration`, `thesisabstract`, `\makecontents` (contents + list of figures + list of tables), `\makebibliography`.
- **Added** class options `apa6` (default) and `apa7` matching the two faculty requirement versions (2017/18 and 2025/26 intakes); they differ only in citation style
- **Added** APA support: biblatex with `biblatex-apa` (falls back to `authoryear` with a warning if it is missing), APA-style headings, `booktabs` tables, `longquote` block quotation (40+ words, 1.27 cm indent).
- Hungarian and English label sets for the PPK cover and declaration texts.

## Skeleton
- Mirrors the upstream layout: `elteppkthesis_hu.tex` / `elteppkthesis_en.tex`, `samples_hu/` / `samples_en/` (same file names in both), `README.md` / `README_hu.md`.
- Language, citation-style version and year are set once in the `\documentclass` options (`hungarian`/`english`, `intake=`/`apa6`/`apa7`, `hubib`, `final`); no per-document language switching or duplicated configuration.
- Chapters follow the PPK structure: Előszó/Preface, Elméleti bevezetés/Theoretical background, Célkitűzések és hipotézisek/Aims and hypotheses, Módszer/Method (participants, measures, procedure, statistical analysis), Eredmények/Results, Megvitatás és következtetések/Discussion and conclusions, references, appendices.
- New placeholder text and psychology sample references replace the upstream Lorem ipsum and computer-science sample bibliography.
- Added `.latexmkrc` (`latexmk` runs pdflatex and biber automatically).
- Dropped `elteikthesis_minted.tex`, `/images/`.
