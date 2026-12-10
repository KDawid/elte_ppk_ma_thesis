# ELTE PPK Psychology MA thesis template (research part)

A LaTeX skeleton for the **research part of the diplomamunka** at the ELTE Faculty of Education and Psychology (PPK), Psychology MA. It works for **Hungarian and English** theses and for **both versions of the faculty requirements**.

> **Derived from** [`elteikthesis`](https://github.com/mcserep/elteikthesis) by Máté Cserép and Bálint Bognár (MIT licence, v2.4; also available as an [Overleaf template](https://www.overleaf.com/latex/templates/elte-fi-thesis-template/scjzzzbjvwfz)). See [NOTICE.md](NOTICE.md) and [CHANGES.md](CHANGES.md). This is an **unofficial** template: the binding rules are the faculty's own documents and forms, so always check their current versions. Magyar leírás: [README_hu.md](README_hu.md).

## Quick start
1. Copy `elteppkthesis_hu.tex` (Hungarian thesis) **or** `elteppkthesis_en.tex` (English thesis) and delete the other pair (`samples_*` folder included) if you like.
2. In the `\documentclass[...]` line, set **`intake=` to the year you started the MA**.
3. Fill in the block `The only things you have to fill in` (title, author, supervisor, year).
4. Replace the sample chapters in `samples_*/` with your text; add your sources to `elteppkthesis.bib`.
5. Compile: `latexmk elteppkthesis_en.tex` (or `_hu`). Needs `biber` and the `biblatex-apa` package. On Overleaf choose the main file, the default compiler (pdfLaTeX) is fine.

## Old vs. new requirements: one setting
The two faculty versions are identical in layout, front matter and chapter structure. Only the citation style differs.

| You started the MA in | `intake=` | Citation style | Faculty document |
|---|---|---|---|
| 2017/18 – 2024/25 | `2017` … `2024` | APA 6 | `…kutatasi_resz_2017osz_jav.pdf` |
| 2025/26 or later | `2025` or later | APA 7 | `…kutatasi_resz_2025ősz.pdf` |

You can also write `apa6` or `apa7` instead of `intake=`. Confirm with your supervisor or the Tanulmányi Hivatal which version applies to you.

## What the class does for you
- Times New Roman 12 pt, single spacing, 2.5 cm margins, continuous page numbering. With XeLaTeX/LuaLaTeX it uses real Times New Roman if installed; otherwise (and with pdfLaTeX) a Times clone.
- External cover and inner title page in the required layout, signed-declaration pages, abstract, contents with lists of figures and tables.
- Language labels, cover texts and hyphenation follow the `hungarian`/`english` option.
- APA citations and references through `biblatex-apa` (falls back to author-year with a warning if the package is missing).
- Block quotes (`longquote`), APA-style tables (`booktabs`), `\todo` notes (hidden with the `final` option).

## Class options
`hungarian` | `english`, `intake=YYYY` | `apa6` | `apa7`, `final`, and `hubib` (Hungarian words *és*, *és mtsai* in the APA reference list; opt-in and untested, try it after a first successful compile and check the result).

## Things you must do yourself
- Replace the generated declaration pages with the **official signed forms** (`\includepdf`).
- English cover and declaration texts are my unofficial translation; ask whether the faculty requires the Hungarian wording.
- Check the word limit (4000–8000 words without abstract, references, figures, tables, appendices), e.g. with `texcount`.
- The ELTE crest is not included; the cover pages are text-only as required.

## Licence
MIT, see [LICENSE](LICENSE): it keeps the upstream copyright notice and adds one for this adaptation.
