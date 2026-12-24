# Literature review for the Coulomb, bond-length and geometry gaps (2026-12-05)

Scope (a) review. Nothing wired. Sources walked: `library/INDEX.md` (897 rows), `folio/references`, qou-private uploads (134 PDFs, titles only for most), and the 2026-12-04/05 Coulomb and bond-length audits. Text was read for the papers marked READ; the rest were judged from title, abstract and index brief and are marked SKIM.

## Review table

| Paper | Gap | Verdict | Next step | Read | Already used |
|---|---|---|---|---|---|
| Pieper–Varga–Wiringa, nucl-th/0103005 (GFMC isovector coefficients, Table 5) | mirror displacement error, 3H/3He outlier | **Could close part of the A=3 outlier.** Ab initio pp-Coulomb is only about 85% of the 3H/3He splitting, the rest is CSB and magnetic terms; our model compares Coulomb alone to the total AME splitting | Preregistered rescoring: compare model Coulomb to the pp-Coulomb share (A=3, 6, 7, 8). See below | READ | No, only in library-relevance audits, never in a Coulomb audit |
| Bezdek–Reid, arXiv:1210.5756 (contact numbers) | c(A) surface term | Bound on the best cluster, not on a ball. FCC ball k is 7.5 to 8.4, optimal lattice packing 3.665 | Done: probe `computations/probes/fcc_contact_bezdek_reid` (P1, P3 failed as preregistered, P2 held). The 2026-09-06 compute-check TODO is closed | READ | Held since 2026-09-06, check was never run |
| Cook 1101.4251, 1310.3338 (per-bond fits) | Coulomb/bond energy | Empirical regressions: comparison columns only, anti-fit | none | READ | recorded by reference |
| Conway–Torquato 2006 (tetrahedra packing) | FCC/tetrahedral packing | Packing density, no bond energy | none | READ (abstract) | no |
| Kenyon 1203.1256, Charles–Livine 1501.00855, Bonzom 1402.2323 | network response, Y-Δ, spin networks | Background for the K4/K5 response work; no new closure | cite in PR 12006/12016 lineage | SKIM | partly |
| 2511.10749, 2606.17728, 2003.00859, 1703.05793, 2604.12971, 1404.1354, 1001.0586, 0310033 | various (alpha cluster, tetrahedral nuclei, hyperbolic tetrahedra) | Not judged beyond abstract; no result found that fixes d or c(A) | a second pass by the owner of the geometry thread | SKIM | unknown |

Not read at all: library 1010.5321, 2402.08782, 2407.04744, 0811.1338, 1105.2919, arXiv:2207.07246; most of the 134 qou-private PDFs. This is a partial review, not a thorough one.

## Not held (library gaps)
Foster's theorem in higher dimension, FCC lattice Green function, Regge/DEC primary sources, Colin de Verdière circular planar response were found only as references, not as held texts.

## Preregistered test (run, see computations/probes/pp_coulomb_share_rescoring)
**Pieper–Wiringa rescoring.** Prediction fixed now: replacing the AME total splitting by (pp-Coulomb share from Table 5) at A=3 moves the 3H/3He error from -22% to within the +-5% band of the heavy pairs; at A=6,7,8 it moves the error by less than 5 points. Failure of the A=3 part means the outlier is not the CSB share. Needs the Table 5 numbers entered as comparison data only, never as a proof input.

## Prior art
Coulomb: 2026-12-04 same-lattice radius and np unit audit, 2026-12-05 coulomb-site-sum-heavy-drift, PR 11819. Bond length: PRs 12063, 12069, 12091, 12152 (d and c(A) are one datum; d*=1.4746). Contact bounds: 2026-09-05 max-contact-sub-affine-negative (its "no Bezdek held" line is superseded).

## Result of the Pieper–Wiringa rescoring (run 2026-12-05)
3H/3He error -22.2% -> -9.2% against the pp-Coulomb share (0.857). Both preregistered predictions failed: A=3 is not within +-5%, and 7Li/7Be moves from -2.4% to +7.1%. The share explains about 13 of the 22 points at A=3 and over-corrects A=7. Scope (a); comparison data only.

## Second batch: six library papers (judged from the document brief and section index; not read in full)
| Paper | Gap | Verdict |
|---|---|---|
| arXiv:1010.5321 Formulas on hyperbolic volume | hyperbolic tetrahedra, Vol(4_1) | Reference formulas for tetrahedron volume and dihedral angles. Useful as an independent cross-check of Vol(4_1)=2.0299; no gap closed. Next: cite when the tetrahedron closure constraints are used |
| arXiv:2402.08782 Hecke-Farey coordinates for Bring's surface (READ in full) | Bring surface S5 (PR 12141/12157) | Gives: Bring's surface = H/H_4(5) (index 120 by Parson's formula, regular map {5,4} with 30 vertices, 60 edges, 24 faces, genus 4, group S5), the Hecke-Farey coordinates a/(c sqrt2), b sqrt2/d with adjacency ad-2bc = +-1 mod n, the 24-vertex table for M_4(5), and a proved 20-sided fundamental polygon with side pairings (matching Rodriguez-Ruiz 1992 and Bujalance-Nolan 2012). Closes nothing in Coulomb or d; it is an explicit, checkable description of the S5 surface for the S5 thread to cite. Not yet cited by PRs 12141/12157 |
| arXiv:2407.04744 Magnetic structure of A<=10 nuclei (Norfolk) (READ: structure, theory, interaction model, results and conclusions sections searched; not every section line by line) | mirror displacement | Concerns magnetic moments, form factors and currents only. It reports no isovector energy coefficients, no Coulomb energies and no mirror splittings, so it does not supply the non-Coulomb residual. Verdict: not applicable to this gap. Only side note: the GFMC point-proton radius keeps growing during propagation, which matters for any radius input taken from GFMC |
| arXiv:0811.1338 Modern Theory of Nuclear Forces (Epelbaum) | repulsive partner, eps | Background review of chiral NN forces; no closure |
| arXiv:1105.2919 Chiral EFT and nuclear forces | repulsive partner, eps = U-1 | Background review of the NN force; no numbers that fix d or eps |
| arXiv:2207.07246 Path-integral QMC for light nuclei | radii for the Coulomb radius law | Possible source of ab initio point radii for the radius law; needs the radii tables |

Still unread: the 134 qou-private PDFs (titles only). That is a second pass for a continuation PR.

## Final verdict on the A=3 rescoring
Negative with partial effect. The pp-Coulomb share moves 3H/3He from -22.2% to -9.2%, outside the preregistered +-5%. The roughly 15% of the A=3 splitting that is not pp-Coulomb (GFMC: 108 keV of 757 from K^CSB, other EM and strong CSB/CD) is a comparison fact about the target, not a derived input. The qou-private PDFs are covered by three separate reader threads and are out of scope here.

## Note from reader part 2 (PR 12182), comparison only, empirical
Cook's density-derived nearest-neighbour spacing 2.0262 fm equals 1.4332 lambda_pi, inside the 1.37 to 1.45 lambda_pi window that the site-sum audit found the mirror pairs need. The ruled value 3/2 lies above that window; d* = 1.4746 is near its top. Comparison column only: no empirical value enters any proof or production column, and the Cook figure is a regression result, not a derivation.
