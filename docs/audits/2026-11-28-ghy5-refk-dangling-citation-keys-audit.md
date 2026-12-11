# Audit: Elimination of All Remaining Dangling Citation Keys across `.lean`, `.ts`, and `.md` (`Beans qou-ghy5`, `qou-refk`, `qou-abtu`)

**Date:** 2026-11-28
**Gate script:** `scripts/check-citation-keys.py --strict`

## 1. Before vs After Measurement (`scripts/check-citation-keys.py`)

| Bucket | Before (`origin/main` `f622886f891`) | After | Delta |
|---|---:|---:|---:|
| Total citation sites scanned across `folio/` | `11,272` | `11,280` | `+8` |
| Registered entries in `folio/schema/references.ts` | `1,288` | `1,323` | `+35` |
| Resolve to a `references.ts` entry | `11,130` | `11,205` | `+75` |
| `[manuscript]` sentinel (`AGENTS.md` §1) | `46` | `46` | `0` |
| Content block label in this paper | `22` | `22` | `0` |
| Content block label in a sibling paper | `5` | `5` | `0` |
| `[tag]` + existing in-repo path / module | `2` | `2` | `0` |
| **RESOLVE TO NOTHING (`dangling`)** | **`67` (`48` keys; `70` / `50` pre-`#10191`)** | **`0` (`0` keys)** | **`-67` (`-48` keys)** |

`python3 scripts/check-citation-keys.py --strict` now exits **`0`** across the entire `folio/` tree.

## 2. `qou-abtu` — `[furey2016]` Wired at `conj:sm-colour-stabilizer-action`
- Verified `folio/references/furey2016.json` (`library/arxiv-1611.09182v1`, §§6.2, 6.7–6.8: $\mathrm{SU}(3)_c \times \mathrm{U}(1)_{\mathrm{em}}$ ladder symmetries on the minimal left ideals of $\mathbb{C}\otimes\mathbb{O}$ fixing an imaginary octonionic unit).
- Added `cites: ["baez2002", "dubois-violette2016", "furey2016", "dubois-violette-todorov2018"]` to `folio/quantum-observable-universe/appendix-standard-model/sm-colour-stabilizer-action.ts`, refined the locator in `sm-colour-stabilizer-action.md` to `\cite[§§6.2, 6.7–6.8]{furey2016}`, regenerated `sm-colour-stabilizer-action.jsonld`, and added `-- Ref: [furey2016]` and `-- Ref: [dubois-violette-todorov2018]` to `QOU/StandardModel/ColourStabilizerAction.lean` and `QOU/StandardModel/ColourBridge.lean`.

## 3. Group A — 15 Dangling Keys Normalised to Existing Canonical Keys (`20` sites)
1. `aganagic-frenkel-okounkov2018` (`1x`) & `aginat2024` (`1x`) → `aganagic2018` (`10.1090/mosc/278`).
2. `dimofte-garoufalidis2013` (`2x`) → `dimofte-garoufalidis-2013` (`arXiv:1202.6268v2`, *Geom. Topol.* 17, 1253–1315, 2013; also corrected inline venue at `AdjointTorsionSaddlePrefactors.lean:72`).
3. `garoufalidis2016-3d-index` (`3x`) → `garoufalidis2012` (`arXiv:1208.1663v2`, held in `library/arxiv-1208.1663v2`).
4. `habiro-2002` (`1x`, inline text citing *Invent. Math. 171 (2008), 1–81*) → `habiro2008` (`10.1007/s00222-007-0071-0`).
5. `koekoek2010` (`1x`) → `koekoek-lesky-swarttouw2010` (`10.1007/978-3-642-05014-5`).
6. `lawrencezagier1999` (`1x`) → `lawrence-zagier-1999` (`10.4310/AJM.1999.v3.n1.a5`).
7. `neumann-zagier-1985` (`1x`) & `neumann1985` (`1x`) → `neumann-zagier1985` (`Topology` 24(3), 307–332, 1985).
8. `ohtsuki-2016` (`1x`) → `ohtsuki2016` (`Quantum Topol.` 7, 669–735, 2016).
9. `ramis-sauloy-zhang-2013` (`1x`) → `ramis-sauloy-zhang2013` (`Astérisque` 355, 2013).
10. `riera-rodriguez1992` (`1x`) → `riera-rodriguez-1992` (*Pac. J. Math.* 154, 179–200, 1992).
11. `rosso1993` (`1x`) → `rosso-jones1993` (`10.1142/S0218216593000064`).
12. `thurston1980` (`1x`) → `thurston1978` (*The Geometry and Topology of Three-Manifolds*).
13. `yekutieli2016` (`1x`, `DilogarithmSaddleOscillatorScaleAndStokesK4.lean:73`) → `yekutieli2015` (*Nonabelian Multiplicative Integration on Surfaces*, DOI `10.1142/9537`, `arXiv:1007.1250v4`), also excising the misattributed two-center Coulomb DOI `10.1142/S0129055X16500161`.

## 4. Inline Metadata / DOI Defects Fixed During Primary-Source Verification
- `kirbymelvin1991` (`3x` in `HeckeTemperleyLieb/{TLSemisimpleQuotient,TLBraidedModular,BeasleyWittenHeckeModularCorroboration}.lean`): replaced Reshetikhin–Turaev's DOI `10.1007/BF01239527` with Kirby & Melvin's true DOI `10.1007/BF01232277` (*Invent. Math.* 105, 473–545, 1991).
- `franks1987` (`LowCrossingThreeBraidTauSelection.lean:74`): corrected volume/pages from `299 (1987) 243–253` to `303 (1987) 97–108` (`DOI: 10.1090/S0002-9947-1987-0896009-2`).
- `riley1972` (`LowCrossingThreeBraidTauSelection.lean:77`): corrected venue/pages to `Proc. London Math. Soc. (3) 24 (1972) 217–242` (`DOI: 10.1112/plms/s3-24.2.217`).
- `ohtsuki1996` (`HabiroJetGsFiltrationBridge.lean:62`): corrected venue/pages to `J. Knot Theory Ramifications 5 (1996) 101–115` (`DOI: 10.1142/S0218216596000084`).

## 5. Group B — 35 Live-Verified Reference Entries Registered (`50` sites)
Registered in `folio/references/<key>.json` + `folio/schema/references.ts` + `references.bib`, each verified live via CrossRef / OpenAlex / arXiv (with `nikolaus-waldorf2013` linked directly to held `library/arxiv-1103.4815v3`):
`alekseev1995`, `berry1984`, `berry1990`, `berthelot1974`, `birman1990`, `buffenoir1995`, `buser1992`, `chevalley-weil1934`, `cottingham1963`, `foot1994`, `franks1987`, `geck2000`, `harrison2002`, `joyal1993`, `kato1950`, `keigher1997`, `kirbymelvin1991`, `koekoek-lesky-swarttouw2010`, `kogut-susskind1975`, `koide1983plb`, `koide1983prd`, `koide1990mpla`, `koornwinder1989`, `mumford1974`, `murasugi1958`, `nenciu1993`, `nikolaus-waldorf2013`, `ohtsuki1996`, `okounkov-vershik1996`, `riley1972`, `rodejohann2011`, `schwinger1948`, `turaev1994`, `zagier2001strange`, `zickert2009`.
