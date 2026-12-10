# ELTE PPK pszichológia MA diplomamunka sablon (kutatási rész)

LaTeX sablon az ELTE Pedagógiai és Pszichológiai Karán a pszichológia MA **diplomamunka kutatási részéhez**. **Magyar és angol** nyelvű dolgozathoz is használható, és a kari követelmények **mindkét változatához** (régi és új).

> **Eredete:** [`elteikthesis`](https://github.com/mcserep/elteikthesis), szerzők: Cserép Máté és Bognár Bálint (MIT licenc, 2.4-es verzió; [Overleaf sablonként](https://www.overleaf.com/latex/templates/elte-fi-thesis-template/scjzzzbjvwfz) is elérhető). Lásd [NOTICE.md](NOTICE.md) és [CHANGES.md](CHANGES.md). A sablon **nem hivatalos**: a kari követelmények és nyomtatványok az irányadók, mindig ellenőrizd a naprakész változatukat. English guide: [README.md](README.md).

## Gyors indulás
1. Másold ki az `elteppkthesis_hu.tex` (magyar dolgozat) **vagy** az `elteppkthesis_en.tex` (angol dolgozat) fájlt, a másik párt (és a `samples_*` mappáját) törölheted.
2. A `\documentclass[...]` sorban az **`intake=` értéke a MA kezdésének éve** legyen.
3. Töltsd ki a `The only things you have to fill in` blokkot (cím, szerző, témavezető, év).
4. Cseréld le a `samples_*/` mintafejezeteket a saját szövegedre, a forrásaidat tedd az `elteppkthesis.bib` fájlba.
5. Fordítás: `latexmk elteppkthesis_hu.tex`. Szükséges a `biber` és a `biblatex-apa` csomag. Overleafen add meg a főfájlt, az alapértelmezett fordító (pdfLaTeX) megfelel.

## Régi és új követelmény: egy beállítás
A két kari változat elrendezésben, előlapokban és fejezetszerkezetben megegyezik, csak a hivatkozási stílus eltérő.

| MA kezdése | `intake=` | Hivatkozási stílus | Kari dokumentum |
|---|---|---|---|
| 2017/18 – 2024/25 | `2017` … `2024` | APA 6 | `…kutatasi_resz_2017osz_jav.pdf` |
| 2025/26 vagy később | `2025` vagy több | APA 7 | `…kutatasi_resz_2025ősz.pdf` |

`intake=` helyett írhatsz `apa6` vagy `apa7` értéket is. Kérdezd meg a témavezetődet vagy a Tanulmányi Hivatalt, melyik változat vonatkozik rád.

## Amit az osztály helyetted elvégez
- Times New Roman 12 pt, szimpla sortávolság, 2,5 cm margó, folyamatos oldalszámozás. XeLaTeX/LuaLaTeX esetén valódi Times New Roman, ha telepítve van, egyébként (és pdfLaTeX-nél) Times-klón.
- Külső és belső címoldal az előírt elrendezésben, nyilatkozatok, absztrakt, tartalomjegyzék ábra- és táblázatjegyzékkel.
- A feliratok, a címlap szövegei és a elválasztás a `hungarian`/`english` opciót követik.
- APA hivatkozás és irodalomjegyzék a `biblatex-apa` csomaggal (ha hiányzik, figyelmeztetéssel szerző–év stílusra vált).
- Hosszú idézet (`longquote`), APA-jellegű táblázatok (`booktabs`), `\todo` jegyzetek (a `final` opcióval eltűnnek).

## Osztályopciók
`hungarian` | `english`, `intake=ÉÉÉÉ` | `apa6` | `apa7`, `final`, és `hubib` (magyar „és”, „és mtsai” az APA irodalomjegyzékben; opcionális és nem tesztelt, az első sikeres fordítás után próbáld ki és ellenőrizd).

## Amit magadnak kell elvégezned
- A generált nyilatkozatoldalakat cseréld le a **hivatalos, aláírt nyomtatványokra** (`\includepdf`).
- Az angol címlap- és nyilatkozatszövegek nem hivatalos fordítások; kérdezd meg, a kar a magyar szöveget várja-e.
- Ellenőrizd a terjedelmet (4000–8000 szó az absztrakt, irodalomjegyzék, ábrák, táblázatok és mellékletek nélkül), pl. `texcount` segítségével.
- Az ELTE-címer nincs mellékelve, a címoldalak az előírás szerint csak szövegesek.

## Licenc
MIT, lásd [LICENSE](LICENSE): az eredeti szerzői jogi közlemény mellett az átdolgozásé is szerepel.
