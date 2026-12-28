# Outstanding literature: light ingest (2026-12-27)

Owner rule 2026-12-04: light ingest (bibliography entry with an ACCESS line, no full text in public qou) unless the source has an open licence or one result is relied on. This pass covers the owner's list of 2026-12-27 (knot volumes, nuclear binding, q-Bessel, toric varieties, ASEP, FCC lattice Green functions) and the items still missing from the 2026-12-06 audits (`2026-12-06-uploads-33-files-ingest-and-routing.md`, `2026-12-06-uploads-16-files-light-ingest.md`, `2026-12-06-carlson-gamma-ingest-and-numeric-vs-lean-triage.md`). Nothing is wired and no model number changes.

Licences were read from each arXiv abstract page on 2026-12-27. Free arXiv PDFs that are not openly licensed went to `litlfred/qou-private` `uploads/` (PR litlfred/qou-private#20 adds the nine that were not already there).

## Free on arXiv (PDF in qou-private, bibliography only here)

| Key | arXiv | Licence | Change |
|---|---|---|---|
| `bufetov2020` | 2003.02730v1 | non-exclusive | ACCESS line added |
| `borodin-corwin-sasamoto2014` | 1207.5035v3 | non-exclusive | new entry |
| `tracy-widom2008-asep` | 0704.2633v3 | non-exclusive | new entry |
| `corteel-williams2011` | 0910.1858v3 | non-exclusive | new entry; venue UNVERIFIED (arXiv journal-ref is inconsistent) |
| `cantini-degier-wheeler2015` | 1505.00287v2 | non-exclusive | new entry |
| `guttmann2010` | 1004.1435v1 | non-exclusive | ACCESS line added |
| `koutschan2013` | 1108.2164v2 | non-exclusive | ACCESS line added |
| `mamedov2012` | 1205.1359v1 | non-exclusive | ACCESS re-checked |
| `asad2012` | 1210.4725v1 | non-exclusive | ACCESS re-checked |
| `cserti2000` | cond-mat/9909120v4 | assumed-1991-2003 | ACCESS line added |
| `koelink-swarttouw-1994` | math/9703215v1 | assumed-1991-2003 | ACCESS line and arXiv number added |
| `lentner2014-frobenius-lusztig` | 1406.0865v4 | non-exclusive | ACCESS re-checked |
| `andruskiewitsch-angiono-vay2020-divided-power` | 2005.08342v2 | non-exclusive | ACCESS re-checked |
| `poulain-dandecy2023-habilitation` | 2304.00850v1 | non-exclusive | ACCESS re-checked |
| `beliakova-blanchet-gainutdinov2021-modified-trace` | 1801.00321v2 | non-exclusive | ACCESS re-checked |
| `webster-williamson-2014-markov` | 0911.4494v2 | non-exclusive | ACCESS line added |
| `kanungo-schettler2024-guillera-sondow-products` | 2410.07534v1 | non-exclusive | ACCESS re-checked |
| `guillera-sondow2008-double-integrals-lerch` | math/0506319v3 | assumed-1991-2003 | ACCESS re-checked |
| `sorce2023-intuitive-modular-flow` | 2309.16766v2 | non-exclusive | ACCESS re-checked |
| `de-micheli-viano2014-pole-recovery` | 1409.1145v1 | non-exclusive | ACCESS re-checked |

Two labels in the owner's 2026-12-06 source map do not match the arXiv records: 2410.07534 is Kanungo–Schettler, "On product formulas of Guillera and Sondow" (the map called it "Pilehrood 2024, Hasse lemma"), and 2309.16766 is Sorce, "An intuitive construction of modular flow" (the map grouped it with Carlson proofs). The existing entries already carry the correct titles.

## Open licence: full text ingested

`morrison2007-thesis`, arXiv 0704.1503v2 (30 Nov 2026), CC BY 4.0. Text at `library/arxiv-0704.1503v2/`, now a full ingest by the platform pipeline (43 sections from the PDF's own outline, blocks, manifest), which the site build requires. Eight section files of the first split by chapter (`pdftotext`) remain beside it. The 2026-12-06 audit's request to re-attach this file is settled.

## Needs a PDF from the owner (paywalled, print, or host blocked here)

| Key | Source | Why |
|---|---|---|
| `ohtsuki2017-seven-crossings` | Int. J. Math. 28 (2017) 1750096 | no arXiv version found |
| `wigner1937` | Phys. Rev. 51 (1937) 106 | paywalled (ACCESS line already present) |
| `bohr-mottelson-pines1958` | Phys. Rev. 110 (1958) 936 | paywalled (ACCESS line already present) |
| `strutinsky1967` | Nucl. Phys. A95 (1967) 420 | paywalled (ACCESS line already present) |
| `cox-little-schenck2011` | Toric Varieties, §9.4 | only the 2010 draft, ch. 1-7, is held |
| `joyce1998` | J. Phys. A 31 (1998) 5105 | no arXiv version found |
| `radford1994` | J. Algebra 163 (1994) 583 | new entry; publisher host blocked here |
| `okounkov-vershik1996` | Selecta Math. 2 (1996) 581 | paywalled; arXiv version held as `vershik-okounkov2005` |
| `hasse1930` | Math. Z. 32 (1930) 456 | GDZ host blocked here |
| `titchmarsh1986` | §5.81 | book in copyright |
| `carlson1914` | Uppsala thesis | DiVA host blocked here |
| `carlson1916` | Arkiv Mat. Astr. Fys. 11 no. 21 | new entry, title not verified; no copy reachable |
| `boas1954` | Entire Functions, ch. 9 | book in copyright |

"Koelink" and "Ram" in the 2026-12-06 Doppler-thread list name no specific paper. The library already holds several Koelink and Ram entries (`koelink1994`, `koelink1994b`, `ram1991`, `ram1997`, `ram-calibrated1998`, `ram2006`); which one that thread needed was not recorded, so nothing was added for them.

`references.bib` regenerated; `scripts/check-references-bib.ts` passes.

`ohtsuki-yokota2018` was on this list. Its text is held at `library/ki6c/` (joined to the entry on main the same day), so no PDF is needed.
