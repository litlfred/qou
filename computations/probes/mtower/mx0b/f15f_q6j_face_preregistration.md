# F15f pre-registration: the face weight W₂ from the q-6j / tetrahedral data (no numbers)

Owner card answer (relayed by the M_tower lead, 2026-12-01 ~14:18Z), verbatim option:
*"q-6j tetrahedral (Rec.)"*. The task is to derive the face weight `W₂` from the same q-6j data
that gives the colour ladder's hyperbolic angles. Rules: Lean first, no fitting, no tolerance
band (#10604). Written before any computation.

## Model (from F15e, unchanged)

The slot modes are the edge modes of the weighted Hodge 1-Laplacian
`L₁ = w_e B₁ᵀB₁ + w_f B₂B₂ᵀ` on the 2-skeleton of the nucleon simplex.

For the complete complex:
- `B₁B₂ = 0`;
- `(B₁ᵀB₁)² = A·B₁ᵀB₁` and `(B₂B₂ᵀ)² = A·B₂B₂ᵀ`;
- `B₁ᵀB₁ + B₂B₂ᵀ = A·I`.

So the spectrum is `A w_e` with multiplicity `A − 1` and `A w_f` with multiplicity `C(A−1, 2)`.
Writing `ρ = w_f/w_e` and `g(y) = f(s + y) − f(s)`:
- `B(2) = g(2c)`;
- `B(3) = 2g(3c) + g(3cρ)`;
- `B(4) = 3g(4c) + 3g(4cρ)`.

Only `ρ` is new. Pass = Lean (the projector identities, `A = 3, 4`).

## Candidates for ρ, all fixed in advance (q-6j data; no tuning, no selection by AME)

- **Q1 (Kenyon angle, as the ladder uses it).** The corpus reads the q-tetrahedral step angle as a
  Kenyon conductance: coupling `cot α_k`, with `tan² α_k = r_k r_{k+1}`
  (`f3c_qtet_angles.lean`, `tan_sq_eq_pivot_product`).
  - Pair = step `k = 1`: `w_e = cot α₁ = [3]^{−1/2}`.
  - Triple = step `k = 2`: `w_f = cot α₂ = ([2]/[4])^{1/2}`.
  - So `ρ = ([2][3]/[4])^{1/2}`.
- **Q2 (Turaev–Viro / Kauffman–Lins weights).** In the state sum the edges carry `Δ_j` and the
  triangles `1/θ`. With the deuteron's pair channel `j = 1` on every edge:
  - `w_e = |Δ₁| = [3]`;
  - `w_f = 1/|θ(2,2,2)| = [2]²/([3][4])` (KL labels doubled);
  - so `ρ = [2]²/([3]²[4])`.
- **Q3 (admissibility).** If faces are coloured by the nucleons' own (half-integer) spins, a
  triangle of three half-integer spins is inadmissible, so `w_f = 0` and `ρ = 0`. That is back to
  edges only, which is already sub-pairwise.

How a state-sum or angle quantity maps to a Laplacian weight is itself a choice. Each candidate
names its map, and none is adopted.

## Hypotheses

- **H1.** The projector identities hold. Pass = Lean.
- **H2.** At the three corpus scales of F15e, report `B(3)/B(2)` and `B(4)/B(2)` for Q1–Q3
  exactly (mpmath, 50 digits). Also report the face/pair gain ratio `b_f/b_e` against F15e's
  necessary conditions: `≥ 0.81` for ³H and `≥ 1.68` for ⁴He.
- **H3 (expectation, stated in advance).** `Q2` gives `ρ ≪ 1` and `Q3` gives `ρ = 0`, so neither
  can reach ⁴He. `Q1` gives `ρ` of order 1, which is close to F15e's unit-weight case (⁴He `< 12`).
  So no candidate is expected to reach 12.72. Whatever the numbers show is reported.
