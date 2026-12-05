# Uploads review, slice 3 (items 67 to 99 of the qou-private backlog)

Issue 12178. Slice 3 of `docs/audits/2026-12-05-uploads-unprocessed-99.csv` (PR 12175, column `third` = 3): 33 PDFs in `litlfred/qou-private` under `uploads/`. Text read with `pdftotext` (first 40 pages of long books, whole text of papers); the one scan (`structure.pdf`) was read by eye from page images. Literature first: every file was matched against `folio/references/` and `library/` before anything else.

## Headline

1. **No paper in this slice closes a gap.** One probe result is a derived negative; the rest are background or already-answered topics.
2. **Prior art is already documented.** 28 distinct works (30 of the 33 files) have a `folio/references/<key>.json` entry with a "text withheld, fair use" note and a `library/<key>/` stub (`referenced.json`, `licence.json`). Of those 30 files, 3 are byte-identical copies and 1 is a second scan of the same article (below). One file is not mathematics (WHO SMART brochure). No new bibliography entry is needed, so none was added.
3. **Most held entries are uncited in content.** Thirteen of the 28 keys appear only in `references.ts`; see the "Uses" column. That is a documentation fact, not a defect.
4. Two probe results are in `computations/probes/uploads_review_t3/` (preregistration written first, then the probe, run with `python3 -I probe.py`, exit 0).

## Duplicates inside the slice

| Files | Same content | Evidence |
|---|---|---|
| `znsl2505.pdf`, `znsl2505 (1).pdf`, `znsl2505 (2).pdf` | one file | identical sha256 prefix `c8affd0a9632`, 33 pages |
| `S0002-9939-1951-0046635-9.pdf`, `Cairns1951_193.pdf` | one paper (Cairns 1951), two scans | JSTOR copy and AMS copy; already recorded in `cairns1951-schoenflies.json` |

## Review table

Gap codes: B pairing scale, S edge/bond share, A asymmetry, SH shell gaps and spin-orbit, D bond length d and c(A), C Coulomb mirror displacement, Q Q_beta x2.236, N1 N=1 phase, T tau_n, G g_A, M electron/muon mass, MS m_s/m_hat, GEN generation symmetry, S5 S5/Bring, HK hyperbolic knots, GS group schemes. "Uses" counts files outside `folio/references/` and `references.ts` that cite the key.

| File | Citation (reference key) | Topic | Gap | Uses | Verdict | Next step |
|---|---|---|---|---|---|---|
| `9811068v1.pdf` | Connes 1999, trace formula in noncommutative geometry (`connes1999-trace-formula`) | adele-class space, zeros of zeta as absorption spectrum | none | 4 | Background. The adelic mass-tower question was answered no in PR 12083. | None. |
| `Cairns1951_193.pdf`, `S0002-9939-1951-0046635-9.pdf` | Cairns 1951 (`cairns1951-schoenflies`) | elementary Jordan-Schoenflies proof | none | 0 | Pure topology; no gap. | None. |
| `CoxLittleSchenckJan2010.pdf` | Cox, Little, Schenck 2011 (`cox-little-schenck2011`) | toric varieties | none; GS only by name | 0 | Not about group schemes; no gap. | None. |
| `Download (1).pdf` | Bramson, Mountford 2002 (`bramson-mountford2002`) | blocking measures, exclusion processes | none (Pauli column cap was negative, qou-3q7t) | 0 | Exclusion-process analogy only; nothing derives a constant. | None. |
| `Download (2).pdf` | Mayer 1991 (`mayer1991-selberg`) | thermodynamic formalism for Selberg zeta on PSL(2,Z) | none | 1 | Cited only in the RH intake audit. | None. |
| `Me220.pdf` | Conway, Sloane 1997 (`conway-sloane1997`) | coordination sequences of A_d, D_d, E_n lattices | D, C (plumbing) | 1 | **Verified, not a closure.** FCC shell sizes are 10n^2+2, ball sizes (2n+1)(5n^2+5n+3)/3 (the printed "3(...)" is a text-extraction slip; the values 1, 13, 55, 147 fix it). Gives a closed form for the FCC site-pair sums used since PR 11819. | Probe P1 below. Optional: let the site-pair sum use S(n) instead of enumeration (exactness only). |
| `S0002-9904-1960-10400-4.pdf` | Brown 1960 (`brown1960-schoenflies`) | generalised Schoenflies theorem | none | 0 | Pure topology. | None. |
| `SEDP_1973-1974____A21_0.pdf` | Lax, Phillips 1974 (`lax-phillips1974-scattering`) | scattering theory for automorphic functions | none | 1 | Cited only in the RH intake audit. | None. |
| `SER.pdf` | Duval, Kook, Lee, Martin (`duval-kook-lee-martin-simplicial-resistance`) | simplicial effective resistance, spanning-tree enumeration | S | 0 | **Scope-(a) negative for one reading.** Graph effective resistance as the uniform edge share fails at large A by Foster's theorem (below). Higher-dimensional resistance of triangles is untested. | Probe P2 below; possible follow-up on the triangle (d = 2) resistance, preregistered separately. |
| `UtBook.pdf` | Zagier 1991 (`zagier1991-utrecht-modular-forms`) | modular forms, Utrecht notes | none | 1 | Textbook. | None. |
| `WHO_SMART_Guidelines_brochure_A4.pdf` | none | WHO SMART Guidelines brochure | none | n/a | **Not QOU material.** Belongs in the FHIR / smart-base repositories. | Owner: move, do not delete. |
| `caf-with-corr.pdf` | Bruggeman, Choie, Diamantis 2018 (`bruggeman-choie-diamantis2018`) | holomorphic automorphic forms and cohomology | none | 5 | Used for the cohomological side of the modular chapter. | None. |
| `ccd.pdf` | Beck, Robins 2015 (`beck-robins2015`) | Ehrhart theory, integer-point enumeration | D (counting) | 2 | Already used: Ehrhart and reciprocity in `CitedLatticeCounts.lean`. | None. |
| `conway-torquato-2006-...tetrahedra.pdf` | Conway, Torquato 2006 (`conway-torquato2006-tetrahedra`) | packing and tiling with regular tetrahedra | D, SH (tetra folding) | 0 | Background for tetra folding. Facts read: five regular tetrahedra about an edge leave a gap of 7.356 degrees (360 - 5 arccos(1/3), recomputed); twenty tetrahedra form an icosahedral cluster with 12-fold coordination. No result bears on c(A) or d. | None; cite when the dihedral-angle discussion is written. |
| `dis.pdf` | Gromada 2020 (`gromada2020-thesis`) | compact matrix quantum groups, partition categories | GEN, S5 only by name | 0 | Searched the first 40 pages for S5, icosahedron, quantum automorphism groups of graphs: only a pointer to non-local games. No gap. | None. |
| `fulltext (2).pdf` | Zagier 2010, quantum modular forms (`zagier2010`) | quantum modular forms | N1 (checked) | 19 | Used heavily. No statement fixes the N=1 phase. | None. |
| `fulltext (3).pdf` | Zagier 2001 (`zagier2001strange`) | Vassiliev invariants, F(q) at roots of unity | none | 4 | Used in the Habiro Lean files. | None. |
| `fulltext (4).pdf` | Lawrence, Zagier 1999 (`lawrence-zagier-1999`) | modular forms and quantum invariants of 3-manifolds | none | 19 | Used heavily. | None. |
| `fulltext (5).pdf` (the same paper is `0101270v1.pdf` in slice 1) | Lewis, Zagier 2001 (`lewis-zagier2001`) | period functions for Maass forms | none | 5 | Used. | None. |
| `gtm-1999-02-016p.pdf` | Lickorish 1999 (`lickorish1999-simplicial-moves`) | stellar moves, Pachner theorem | facet subdivision 1 to 3 (not on the open list) | 0 | The 1 to 3 subdivision of a triangle is a stellar subdivision, so Lickorish gives the PL-equivalence statement for it. Rigour only; no numbers. | Cite in the facet-subdivision write-up. |
| `hales3.pdf` | Hales (`hales-jordan-curve`) | formal and informal Jordan curve theorem | none | 0 | Formal-proof background (relevant to Lean policy, not to a gap). | None. |
| `pfmw-coh130826.pdf` | Bruggeman, Lewis, Zagier 2015 (`bruggeman-lewis-zagier2015`) | period functions and cohomology | none | 1 | Background. | None. |
| `pltop.pdf` | Bryant (`bryant-pl-topology`) | piecewise-linear topology survey | none | 0 | Background. | None. |
| `rolfsen.pdf` | Rolfsen, Knots and Links (`rolfsen`) | knot tables, Alexander polynomials | HK | 16 | The knot table is already the corpus source. It has no hyperbolic volumes, so it cannot close HK. | None. |
| `sm_3354_refs_eng.pdf` | Manin 1973 (`manin1973-periods`), references page only | periods of parabolic forms | none | 1 | One-page reference list, no mathematics. | None. |
| `structure.pdf` | Conway, Sloane 1991, "The cell structures of certain lattices" (`conway-sloane1991`) | Voronoi and Delaunay cells of A_n, D_n, E_n and duals | D, C | 0 | Identity confirmed by eye on the scan (title page, abstract). Scan has no text layer; the three pages read are the abstract and introduction. The cell structure of FCC (A_3) is the contact geometry behind the cluster shapes. No new number. | OCR would be needed to extract claims; none required now. |
| `turaev5.pdf` | Turaev, Quantum Invariants (`turaev1994`) | modular categories, 3-manifold invariants | none | 13 | Used heavily. | None. |
| `tverberg.pdf` | Tverberg (`tverberg-jordan-curve`) | proof of the Jordan curve theorem | none | 0 | Pure topology. | None. |
| `zeemanpl.pdf` | Zeeman 1963 (`zeeman1963-combinatorial-topology`) | seminar on combinatorial topology | none | 0 | Background. | None. |
| `znsl2505.pdf` (x3) | Pavlov, Faddeev 1972 (`pavlov-faddeev1972`) | scattering theory and automorphic functions (Russian) | none | 1 | Cited only in the RH intake audit. | None. |

## Preregistered tests run (no fitting; integers and one exact identity)

Preregistration: `computations/probes/uploads_review_t3/PREREGISTRATION.md`. Probe: `probe.py`. Both passed.

**P1, FCC shell counts (Conway and Sloane 1997).** Breadth-first search on the FCC contact graph gives S(n) = 12, 42, 92, 162, 252, 362 for n = 1 to 6, equal to 10 n^2 + 2, and cumulative balls 13, 55, 147, 309 matching (2n+1)(5n^2+5n+3)/3. This confirms the cited closed form, so the FCC site-pair sums of PR 11819 may use it. It is plumbing, not a derivation of d or c(A).

**P2, effective resistance as the uniform edge share (Duval, Kook, Lee, Martin).** For a connected contact graph, the mean edge effective resistance is exactly (A - 1)/E (Foster). On compact FCC clusters ordered about the tetrahedral hole: A = 2 gives 1.000, A = 3 gives 0.667, A = 4 gives 0.600, then 0.287 at A = 28, 0.258 at A = 40, 0.244 at A = 80. The uniform share found in PR 12151 is 0.98 at 2H and 0.614 at A of 28 or more. They agree at A = 2 and diverge afterwards, so effective resistance is not that share. Scope-(a): this rules out the uniform graph-resistance reading only. It does not touch the triangle (d = 2) simplicial resistance, the per-edge variation, or any other non-local share. Cluster edge counts use the nearest-hole ordering, not the production placement, so the figures at small A (A = 4 has 5 edges, not 6) are indicative only.

## Gaps this slice could not touch

Pairing scale, shell gaps and the spin-orbit factor 1/2, Q_beta x2.236, N=1 phase, tau_n, g_A, electron and muon mass, m_s/m_hat, generation symmetry, S5/Bring, group schemes: nothing in these 33 files states a result about them. The modular-form and Maass-form papers (14 of the 33) are the RH and mass-tower background already answered in PR 12083 and the 2026-12-04 RH intake audit.

## Owner decisions

None required. Suggested housekeeping, no deletions: move the WHO SMART brochure to the FHIR/smart-base repository; keep the two `znsl2505` extra copies and the second Cairns copy in `qou-private` (the duplicates are harmless and the rule is never to delete).
