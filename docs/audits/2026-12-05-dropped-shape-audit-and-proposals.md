# Dropped-shape audit of the production binding trace, and two proposals (2026-12-05)

Follows `2026-12-05-character-coverage-vs-accuracy-gaps.md` (R2, R3). Preregistered before any number:
`computations/probes/dropped_shape_audit/PREREGISTRATION.md`. Producer and output beside it. Exact fractions, no measured
value, no binding number read. Nothing wired.

## What the production trace keeps

`tetrahedral_3d_simplicial_binding.py::eval_word_m1` evaluates b_pair on a U_q(sl2) path space (steps of one spin-1/2,
weight [j+1]_q). By Schur–Weyl for a 2-dimensional fibre, that keeps exactly the Young shapes of S_n with **at most two rows**.
Only the n = 3 (one nucleon) and n = 6 (a pair) words are traced; A-body binding is then assembled on the FCC lattice from
that single b_pair (edges, faces, tetrahedra, hinges). So the S_{3A} trace for A ≥ 3 is not in production.

## Result (classical q = 1 Plancherel weight on the dropped shapes, shapes with three or more rows)

| A | n = 3A | kept shapes | dropped shapes | dropped classical weight D |
|---|---|---|---|---|
| 1 | 3 | 2 | 1 | 0.166667 (= 1/6, the colour Λ³ channel) |
| 2 | 6 | 4 | 7 | 0.816667 |
| 3 | 9 | 5 | 25 | 0.986602 |
| 4 | 12 | 7 | 70 | 0.999566 |
| 5 | 15 | 8 | 168 | 0.999993 |
| 8 | 24 | 13 | 1562 | 1.000000 |

Predictions P1, P2, P4 hold. P3 holds: D(n) grows monotonically to 1, so a dropped-shape correction is not a uniform factor.

## Verdict on the ×1.29 strong deficit

**Not supported (scope a).** The dropped weight is 0.17 at n = 3 and 0.82 at n = 6 and then saturates, while the deficit is a
roughly constant ×1.29 above A = 16 (campaign audit gap 1). A match at one A would be numerology (P3), and none was sought.
This does not exclude the colour channel as a carrier: the zero weight on 3-row shapes is derived under convention D, so the
production trace is internally consistent. What it does show is that the strand-level trace is blind to the colour singlet by
construction, so any colour effect on binding enters only through the lattice assembly, which is where the deficit sits
(port cap, bond weight; beans `qou-h1e0`, `qou-brng`).

## Proposal 1: nucleon-level character table

Table the S_A spin-isospin (SU(4), at most 4 rows) decomposition for each nuclide family against the lattice assembly's
edge classes (like = 0.788 × pn). Literature first: Wigner 1937 (supermultiplet), Bohr–Mottelson vol. 1. Purpose: give the
asymmetry and pairing gaps (campaign ranks 2) a character-level target before any coefficient is read. Class: Reading; any
row wired later is Conditional behind a compiled Lean class.

## Proposal 2: generation label

Add a generation index to the 32-state table (three copies, one per Bring-surface mode, `BringThreeGenerationsAndTauSatellite`)
so V_us (−9 %), m_μ and m_s/m̂ can be stated as character-level facts. Needs the N5 versus odd-windings ruling first (flagged
Conflict in the status report), so it is a proposal only.

## Verification

`python3 -I computations/probes/dropped_shape_audit/dropped_shape_audit.py` exits 0 (asserts Σ weights = 1, D(3) = 1/6,
D increasing). No Lean, content block or witness changed.
