# Binding literature review: which held papers can close a binding gap

Date 2026-12-05. Literature first; nothing was run, nothing was wired, no model number was changed. Parts A to C below hold the full per-paper tables (each row: what it gives, gap, verdict, what it would take, already used?). This note is the summary.

Parts: [A, nuclear library](2026-12-05-binding-literature-review/partA-nuclear-library.md), [B, qou-private uploads](2026-12-05-binding-literature-review/partB-uploads.md), [C, q-algebra and not-held items](2026-12-05-binding-literature-review/partC-qalgebra.md).

## 0. Result

**No held paper closes any of the nine binding gaps.** Every route found is PARTIAL or comparison-only. Every q-deformed nuclear model in the library (Sp(4)_q pairing, SU_q(2) rotor, q-oscillator shells, SU_q(3) baryons) fits its q per nucleus or band, so adopting one would break the no-fitting rule.

Gaps: (1) contact budget 6.11 %; (2) light nuclei, 2H -48.8 %, 3H -29.8 %; (3) edge share rule; (4) pairing, size x29.7; (5) asymmetry; (6) isospin split scale and sign; (7) shell gaps and spin-orbit 1/2; (8) surface; (9) heavy Coulomb drift (Coulomb reviewer).

## 1. Review table by gap

| gap | best leads | verdict | next step |
|---|---|---|---|
| 1 contact budget | Epelbaum et al. (arxiv-0811.1338) and Machleidt-Entem (arxiv-1105.2919): only one independent 3N contact survives antisymmetrisation | PARTIAL (counting) | Test A-T5, Lean class `SiteContactCount` |
| 2 light nuclei | Pieper-Wiringa 2001 tables; Platter 2005; Chen 2022 | CONTEXT. A two-body-only force leaves 3H about 10 % short, simple AV6' about 6 %. QOU's -29.8 % exceeds what a missing 3N force explains and 2H has no 3N force at all, so the 2H miss is a model defect, not a missing literature term | Test A-T1 (3-body share ratio), A-T6 (LO band) |
| 3 edge share | Same counting; Klein (implicit multi-site terms on a lattice); Cook FCC bond classes | PARTIAL | A-T5, B-T2, B-T3 (pair classes by neighbour shell) |
| 4 pairing | Qi 2016 and Yang 2019 give the observable and a scale-free ordering; Sandulescu: pair-only methods miss 6 to 20 % of N=Z correlation, quartets under 1 % | PARTIAL for shape only; no size information anywhere | A-T7 (Spearman, immune to the x29.7 size error) |
| 5 asymmetry | Xu-Zhao 2026 double and triple pn differences | PARTIAL | B-T1 |
| 6 isospin split | CD-Bonn: np most attractive, CIB/CSB about 4; Pieper-Wiringa Table 5: non-Coulomb share of the isovector coefficient 7 to 14 % | PARTIAL (sign and ratio data) | A-T2, A-T3 |
| 7 shell, spin-orbit | Pieper-Wiringa Table 3: two-body force gives 0.50, 0.38, 0.34, 1.06 of the splitting, so a universal factor 1/2 is not what the literature shows; Schunck-Dudek tetrahedral magic list | CONTEXT. Premise of N43 is doubtful | A-T4 |
| 8 surface | Open TL = XXZ with U_q(sl2) boundary (Pasquier-Saleur, Hamer-Quispel-Batchelor 1987: exact bulk plus surface energy) | PARTIAL. Caveat: q0>1 is the gapped regime, so the conformal 1/N term does not apply, and no theorem links trace binding to chain energy | C-T2; Lean class linking trace to chain ground energy |
| 9 heavy Coulomb | none | none | Coulomb reviewer |

## 2. The one structural lead (gaps 4, 5, 6)

Wigner SU(4) spin-isospin has the quantum analogue U_q(su4). On A nucleon strands its commutant is the type-A Hecke algebra the model already uses, so pairing and supermultiplet energies are Casimir functions of the same Young shape lambda the model already sums over. This is the only route found where the pairing size and the asymmetry quadratic term could be derived rather than imported. It needs a Lean class `UqSU4CasimirOfYoungShape`. Whether that Casimir is positive on the shapes in question is the first check (Part C, L1). No numerical claim is made.

## 3. Preregistered tests (all NOT RUN; thresholds frozen in the part files before any run)

A-T1 many-body share ratio dB3(4He)/dB3(3H) in [3.5, 7.0]; A-T2 channel ordering s_np > s_nn > s_pp and ratio in [2.4, 6.4]; A-T3 non-Coulomb isovector share in [4 %, 20 %]; A-T4 spin-orbit shortfall constant (max/min <= 1.15, mean 0.45 to 0.55) or state-dependent (> 1.33); A-T5 contact structures per site (2, 1, 1, 0); A-T6 within +-30 % LO band; A-T7 Spearman >= 0.8 pass, < 0.5 fail; A-T8 no unlike pair at second neighbour shell; B-T1 triple pn difference at Z=N=40 (0.99, -0.19, 0.05 MeV at N=40, 42, 44); B-T2, B-T3 bond counts at A=4, 16, 40; C-T1 to C-T3 in Part C. The measured literature numbers are comparisons only, never inputs. No Lean class holds a measured value.

## 4. Prior art status

Most of these papers are already in `folio/references` and in the 2026-12-04 backlog review as comparison literature; none is used in a derivation. Not found anywhere in the corpus: nucl-th/0703068 (pairing with q-deformed sp(4)) and Hamer-Quispel-Batchelor 1987. nucl-th/9512017 could not be identified from the number alone (the Bonatsos-Daskaloyannis review is nucl-th/9909003, the closest match); it appears in the corpus only as digits inside witness floats.

Recommended light ingests (bib entry plus ACCESS line, no full text, per the 2026-12-04 owner rule): nucl-th/0703068, nucl-th/9909003, Hamer-Quispel-Batchelor 1987, Bender-Heenen-Reinhard 2003, Elhatisari 2016 PRL, Franzini-Radicati supermultiplet mass formula, Lu et al. "essential elements" (arXiv id recalled from memory, unverified), Epelbaum 3N contact-counting paper, Chen 2004 SU(4). Identifiers marked unverified must be checked before they enter `folio/references`.

## 5. Flags

- `docs/audits/2026-12-05-strong-volume-deficit-map.md` line 15 cites "Cook arXiv 1101.4478"; the held upload is 1101.4251, so this is a wrong id; corrected to 1101.4251 in this PR after checking the held upload (title and abstract match).
- Roepke gives alpha dissolution near n0/5; Yang et al. use rho_c = 0.2917 fm^-3. Unreconciled.
- The held Skyrme-Faddeev papers (knots, Q-balls and Q-shells, Skyrme crystals) were classed by title and abstract only and judged context-only for binding.

## 6. What was not read

Part A: Epelbaum, Machleidt-Entem, Hammer RMP, Klein, Chen, NUBASE, CD-Bonn and Cook partly; Pastore, Meissner, Kievsky-Girlanda, Isaacson, Roepke, Sun-Yagi, nucl-th-0507064 by abstract or outline; AME2020 data only. Part B: structure.pdf (scanned), turaev5 (copyright page), Cook Table 2; pure-math uploads by first page. Part C: web access failed (arXiv, ADS, OSTI blocked), so no not-held paper was read; verdicts rest on titles, bib notes and prior audits; the held q-algebra items were judged from abstracts and earlier audits, and their "already used" column was not grepped item by item. These need a second pass if any is to be promoted past CONTEXT-ONLY.

## 7. What this does not do

No result is wired. Any test above that is run later gets its own PR; any Conditional row needs a compiled Lean class first.
