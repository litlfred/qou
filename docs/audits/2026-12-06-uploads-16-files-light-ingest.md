# Light ingest of 16 uploaded papers (2026-12-06)

Standing rule (owner 2026-12-04, "Light ingest unless a particular result then snapshot"): a `folio/references` entry with an ACCESS line, no full text in public qou, and a snapshot only where a derivation cites one result. No derivation here cites a specific result from these papers, so nothing is snapshotted. Nothing in this note is an empirical input to a proof.

The request listed 17 files. **Only 16 arrived. `0704.1503v2` (the 17th) never reached the container; please re-attach it.** (`0704.1503` is cited by `morrison2007-thesis`, `calegari-morrison-snyder2011` and `morrison2009-g2-surjects` as a related-work number, but its title was not read, so no identification is claimed.) The sibling audit `2026-12-06-uploads-33-files-ingest-and-routing.md` (PR 12538) is not on `main` yet, so duplicates were checked against `folio/references/` and `library/` directly.

## Already held (no new entry)

| File | Held as | Note |
|---|---|---|
| 0801.0129v3 | `bazhanov-mangazeev-sergeev2008`, `library/arxiv-0801.0129v3` | Quantum geometry of 3-dimensional lattices |
| 9511223v1 | `ram1997`, `library/arxiv-math-9511223v1` | seminormal representations |
| 0503040v3 | `vershik-okounkov2005`, `library/arxiv-math-0503040v3` | |
| 9402242v1 | `foot1994` | Koide note |
| 1101.5525v1 | `rodejohann2011` | Extended empirical fermion mass relation |
| 9407214v1 | `koelink1994b` | entry marked UNVERIFIED for journal fields; the PDF confirms authors and title; journal not on page 1 |
| 6j.pdf | `turaev-viro1992` | Topology 31 (1992) 865-902, confirmed by the PDF header |

## New entries (9)

| File | Entry | Journal fields |
|---|---|---|
| 1007.5217v2 | `barry-rodejohann2011` | UNVERIFIED (from memory) |
| 1105.3911v2 | `barry-rodejohann-zhang2011` | UNVERIFIED |
| 1106.1334v3 | `rodejohann2011review` | UNVERIFIED |
| 0401323v2 | `ram-calibrated1998` | none recorded (preprint) |
| 1012.2719v2 | `koelink-van-pruijssen-roman2012` | UNVERIFIED |
| 9605040v1 | `koelink1996qkrawtchouk` | UNVERIFIED |
| Quanta.pdf | `kauffman-lomonaco-tqit` | no date or venue on the PDF; title and authors only |
| 0706.3077v2 | `bazhanov-mangazeev-sergeev2008fv` | Phys. Lett. A 372 (2008) 1547, as recorded in the existing `library/arxiv-0706.3077v2/licence.json` |
| wu-potts.pdf | `wu1982potts` | Rev. Mod. Phys. 54, 235 (1982), read off the scan's first page; scan is image-only (no text layer, 34 pages) |

Crossref and arXiv are blocked in this container, so no DOI was resolved. Unverified fields are labelled as such in each entry's note.

`references.bib` was **not** regenerated: it was already out of date on this branch before my change (`check-references-bib.ts` reports drift at line 2382 with and without these entries). The nine entries pass registry validation on import.

## Routing

| Topic | Papers | Owner |
|---|---|---|
| Koide relation and its neutrino extension | foot1994, 1101.5525, 1106.1334 | electron mass origin (bean qou-2k68, PR 11298); the Koide label work |
| Neutrino mass sum-rules, sterile neutrinos | 1007.5217, 1105.3911 | none: particle phenomenology, no gap; held for reference only |
| Jucys-Murphy / seminormal / calibrated Hecke representations | 0401323, 9511223, 0503040 | mass tower and H_n(q) seminormal work (exact-forms milestone qou-sdx0) |
| q-Askey, Askey-Wilson, q-Krawtchouk, matrix-valued polynomials on SU(2) | 9407214, 9605040, 1012.2719 | q-Askey dispersion audit (PR 11039 thread) |
| Tetrahedron equation, Faddeev-Volkov, lattice integrability | 0801.0129, 0706.3077 | edge-share and Y-Delta threads; F12 mass-tower bibliography |
| Potts / Tutte / Fortuin-Kasteleyn | wu-potts | Y-Delta / Tutte-Potts literature note (`yd-rmatrix-literature`) |
| Quantum 6j-symbols, state sums, topological quantum computation | 6j, Quanta | Pachner / pentagon block; Kauffman-Lomonaco held entries |

None of these papers closes an open gap, and no claim in the corpus changed.

## Addendum: two more files (1208.2521v1, 9404217v1)

Both arrived.

- `1208.2521v1` (Koornwinder-Swarttouw, q-analogues of the Fourier and Hankel transforms) is already held as `koornwinderswarttouw1992` and `library/arxiv-1208.2521v1`. No change.
- `9404217v1` (Koelink-Swarttouw, q-analogue of Graf's addition formula for the Hahn-Exton q-Bessel function) is new: entry `koelink-swarttouw1994graf`, journal fields UNVERIFIED, no PDF committed.

Routing: both go to the q-Askey / q-Bessel dispersion audit thread (PR 11039), next to `koelink1994` and `koelink-swarttouw-1994`. Neither closes a gap.

## Addendum 2: `PPN356556735_0072.pdf` (project files)

**What it is.** A whole volume, not a paper: Springer's *Inventiones Mathematicae*, 1983, digitised by the Gottingen State and University Library (work id PPN356556735_0072). 514 pages. It is an **image-only scan with no text layer** (only the two cover pages carry text), so nothing was machine-read; the volume index and the title page were read by eye. Judged from the index the volume is vol. 72, but the number is not legible on the pages I viewed.

**Access.** The library's terms bar reproduction and redistribution without written permission, so the scan is not committed. Light ingest only.

**Already held:** Jones, Index for subfactors (`jones1983`, p. 1 of the volume).

**New entries (start pages only, from the volume index; UNVERIFIED against the publisher):** `tunnell1983` (p. 323, congruent numbers and weight-3/2 forms), `greenberg1983` (p. 241, Birch and Swinnerton-Dyer), `masser-wustholz1983` (p. 407) and `wustholz1983` (p. 363), both transcendence.

**Not ingested** (no tie to a QOU thread): Goresky-MacPherson, Harer, Quinn, Philippon, Lelong, Giaquinta-Giusti, Appel-Schupp, Gruson-Lazarsfeld-Peskine, Rocha-Caridi-Wallach, Robinson, Martinez-Villa-Pena, Baldoni Silba-Barbasch, Berthelot-Ogus, Boichu-Coeure, Damon-Gaffney, Duistermaat-Heckman.

**Routing.** Jones 1983 to the subfactor / TL block owners (already cited). Tunnell and Greenberg to the colour-cubic / elliptic-curve notes. Masser-Wustholz and Wustholz to the Carlson / Lindemann-Weierstrass transcendence ingest (the still-missing Hasse/Sondow/Carlson list). If a specific theorem from this volume is cited later, snapshot that page only.

## Addendum 3: ten more files (nuclear EOS, Drinfeld, Weizsaecker, Myers-Swiatecki)

Already held, no change: `aa53_1.pdf` (Drinfeld, Quasi-Hopf algebras, Russian original of `drinfeld1990`), `qbarsurq.pdf` (Drinfeld, quasitriangular quasi-Hopf algebras and Gal(Q-bar/Q), Leningrad Math. J. 2 (1991), held as `drinfeld1991`), `Weizsaecker_Kernmassen.pdf` (`weizsacker1935`).

New entries: `lattimer-prakash2000` (astro-ph/0002232), `bulgac-shaginyan1999` (nucl-th/9901100), `danielewicz-lee2009` (0807.3743), `myers-swiatecki1967average` (UCRL-17724), `myers-swiatecki1979neutron-skin` (LBL-9306), `meinrenken-cubic-dirac-infinite` (kmoody.pdf; no arXiv number or journal on the pages read), and `shi2023many-particle`.

**Correction to the request.** `Quantum_Theory_of_Many_Particle_Systems.pdf` is not Fetter-Walecka. It is 109-page lecture notes by Junren Shi (Peking University), dated 28 March 2023. `fetter2009` in the registry is a different paper (Rotating trapped BEC, Rev. Mod. Phys. 81). Fetter-Walecka itself is not held.

All journal fields not read off the PDF are UNVERIFIED. No PDF committed. Routing: Lattimer-Prakash, Danielewicz-Lee, Myers-Swiatecki, Weizsaecker to the binding / asymmetry-term and term-origin threads; Bulgac-Shaginyan to the Coulomb-shape / mirror-displacement threads; Drinfeld and Meinrenken to the quasi-Hopf / KZ associator and Lie-algebra Dirac work; Shi to background only.
