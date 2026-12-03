# Preregistration: one-strand vs full-strand audit (2026-12-03)

Written and committed **before** the probe `strand_level_audit_probe.py` is run.
Requested by the owner: "some calculations are one strand and not full strand. Those might also be hiding errors."

## What was already seen before this file (so not preregistered)

Before writing this file I read code and two existing witnesses:

- `tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json` (the 2542-nuclide binding row): B/B(²H) = 4.008 for ³H and 11.88 for ⁴He, built from a 6-strand pair energy `b_pair` plus face, tetrahedron and hinge weights `ρ_Q1 = √([2][3]/[4])`, `ρ_Q1²`, `η_TV`.
- `k4-colour-tower-slots-k2.witness.json` (#10804 lineage): the full 9-strand K₃ word gives B₁/B₁(K₂) = 3.157 (Markov) / 3.685 (weight); the full 12-strand K₄ word gives 6.635 / 8.313. Its K₂ slot-1 row also lets one infer the no-bond offset in the Markov arm (about −0.24 % of b₁).

Any comparison built only from those numbers is reported as **post hoc**, not as a test.

## Test T1 (preregistered): zero point of the binding functional (spectator / level test)

The binding row defines `B = A·m₁(nucleon on n = 3) − m₁(whole word on n = 3A)`, with
`m₁ = f(1/R) − f(1)`, `R = one_sum·tr_dw/tr_w²`, `f(x) = h Σ_k log(1 + x q^{−1−2k})`.
Question: with **no bond letters**, is `B_split = A·m₁(V³, n=3) − m₁(V³ ⊗ … ⊗ V³, n=3A)` zero?
If not, part of every reported binding is an artefact of evaluating a nucleon on 3 strands and the nucleus on 3A strands.

Predictions (A = 2, 3, 4; chains of nucleon blocks only):

- **P1 (Markov arm):** `R_split = R(n=3)^A` to working precision (Markov trace and the path-basis norm factorise on a split union).
- **P2 (Markov arm):** `B_split < 0` for A = 2, 3, 4, because `g(u) = f(e^{−u})` is convex, so `A·g(u) − g(A·u) − (A−1)g(0) < 0`. Magnitude between 0.1 % and 5 % of the bonded `B₁(K_A)`.
- **P3 (weight arm):** `B_split ≠ 0`; sign not predicted. The weight projections (J-parity masks) need not factorise, so P1 is not predicted there.
- **P4:** whatever `B_split` is, it is included in `b_pair` and so in all 2542 rows; the corrected pair energy is `b₁ − B_split(A=2)`. Predicted shift of the scored ²H row: below 1 % in the Markov arm (the arm the table uses).

## Test T2 (preregistered arithmetic): binding row recomputed on the full word for A = 3, 4

Replace the table's A = 3, 4 strong binding (edges + faces + tetrahedron, built from one-level q-integer weights) by the full-word ratio `B₁(K_A)/B₁(K₂)` times the same `b_pair`, keeping the table's Coulomb term. No new parameter.

Predictions (from the witness values above, so this is arithmetic, not a blind test):

- Markov arm (the arm of `b_pair`): ³H about 7.19 MeV (−15 % vs AME 8.48), ⁴He about 15.0 MeV (−47 % vs 28.30).
- Weight arm: ³H about 8.40 MeV (−1 %), ⁴He about 18.8 MeV (−33 %).
- So the 2542-row agreement at A = 3, 4 depends on the face and tetrahedron weights, which are not what the multi-strand trace gives. A ≥ 5 cannot be recomputed here (no full-word engine at 3A ≥ 15 strands in this probe; see #10969).

## Not tested here (classified only)

- Nuclear β⁻ rows (`_tm_qbare_mev_at`): one strand per nucleon in a 2×2 transfer matrix, with an inserted `/3`. Recomputing on 3 strands needs a choice of quark-level letters, which would be a selection. Classified, not tested.
- Free-neutron T³ split, 9-strand Q_β, GT 3 vs [3]_q, g_A, μ_p/μ_n: owned by the 9-strand and magnetic-moment threads (#10944, #10951, #10977). Cited, not redone.

## Rules

mpmath only, 60 dps, proton pin `q_at`. No AME number enters any computed quantity; AME appears only in the comparison columns. No parameter is chosen against data.
