# The 3D R at q = 0, the A₂ PBW crystal, and the reading-3 ILP

Date 2026-12-04. Owner: "dispatch siblings on all" (Kuniba–Okado as a template for ILP = crystal
limit; bridge star–triangle to the tetrahedron equation; check the A₂ PBW change of basis at
q = 0; try to show the reading-3 constraints tropicalise from leading terms). Builds on
PR #11348 (q-ILP partition function, KO closed form). Mathematics only; no measured value enters
any proof below.

## Literature

- Kuniba–Okado, arXiv:1208.1586, §2.4–2.5: quantum 3D R (2.20), its q = 0 value (2.32, tetrahedron
  equation 2.41), birational R (2.42) characterised by the unipotent braid move (2.43), functional
  tetrahedron equation (2.45); "the combinatorial R shows up either at q = 0 of the quantum one or
  ultradiscretization of the birational one". Library entry: `library/arxiv-1208.1586v4` (PR #11376).
- Kuniba–Okado–Yamada, SIGMA 9 (2013) 049, arXiv:1302.6298, Thm 5: γ = Φ (PBW transition
  coefficients = intertwiner matrix elements); for A₂ a corollary of Sergeev's γ = R∘σ.
- Lusztig, J. AMS 3 (1990): the A₂ change of Lusztig data is piecewise linear,
  (a,b,c) ↦ (b+c−p, p, a+b−p), p = min(a,c); PBW bases agree modulo the crystal lattice.
- Kashaev–Korepanov–Sergeev (1998) eq. (7), Lam–Pylyavskyy Thm 4.1: the electrical (star–triangle)
  move; already in the corpus (`MathlibExt/Electrical/CitedStarTriangle.lean`).

## Results

### 1. A₂ PBW change of basis = 3D R; at q = 0 it is the crystal map (probe, exact)

`computations/probes/ko_3d_r/a2_pbw_transition_q0.py`. U_q⁺(sl₃) by straightening in ℤ[q, q⁻¹]
(relations checked in the faithful quantum-shuffle model, both q-Serre relations vanish). With
A(i,j,k) = E₁^(i) E₁₂^(j) E₂^(k), B(a,b,c) = E₂^(a) E₂₁^(b) E₁^(c), E₁₂ = E₁E₂ − qE₂E₁,
E₂₁ = E₂E₁ − qE₁E₂ and B = Σ γ A:

    (−q)^{b−j} γ^{abc}_{ijk}(q⁻¹) = R^{cba}_{ijk}(q)     (KO eq. (2.20))

for **all 532 entries** of all weights n₁, n₂ ≤ 6 (T3). So the normalisation in KOY's γ = Φ for
A₂ is: invert q, rescale each root vector by −q, read the 212 datum backwards (Sergeev's σ). At
q = 0 the identified matrix is exactly the permutation (i,j,k) ↦ (j+k−m, m, i+j−m),
m = min(i,k) (T4): Lusztig's map on B(∞). **The A₂ PBW change of basis at q = 0 matches the
q = 0 3D R.**

### 2. Triad, tropicalisation, tetrahedron equation, electrical bridge (Lean, sorry-free)

`folio/quantum-observable-universe/lean/MathlibExt/Tetrahedron/KunibaOkadoTriad.lean`:

- `unipotent_braid_move`, `unipotent_braid_move_unique`: KO (2.43) for (i,j) = (1,2), both
  directions: G₁(a)G₂(b)G₁(c) = G₂(ã)G₁(b̃)G₂(c̃) holds exactly for (ã,b̃,c̃) = birR(c,b,a).
- `birR_involutive`: R⁻¹ = R.
- `birR_trop`: in Mathlib's `Tropical ℤ`, the birational formula *is* the combinatorial R.
- `combR_involutive`, `combR_weight`, and `combR_tetrahedron`: KO (2.41)
  R₃₅₆R₂₄₆R₁₄₅R₁₂₃ = R₁₂₃R₁₄₅R₂₄₆R₃₅₆ on all of ℤ⁶ (not only ℤ≥0).
- `kks_trop_eq_combR`: **bridge.** The KKS electric map (Lam–Pylyavskyy electrical braid, linked
  in the corpus to Kennelly's Y–Δ) has denominator x₁ + x₃ + x₁x₂x₃ where KO's birational R has
  x₁ + x₃. On non-negative tropical data the cubic term never wins the minimum, so **the tropical
  star–triangle map equals KO's combinatorial 3D R**. Chain: Kennelly Y–Δ → LP electrical braid
  (`lp_braid_params_eq_kks_reverse`) → KKS (functional TE `kksR_functional_tetrahedron`) →
  tropicalise → KO combinatorial R (TE `combR_tetrahedron`) → A₂ PBW at q = 0 (§1).
- KO's printed Φ|_{q=0} (2.32) third entry reads a+b−min(b,c) in the extracted text; weight
  conservation (`combR_weight`) forces min(a,c). Recorded as a reading, not a correction.
- Named hypotheses for what is cited, not proved: `KOQuantumTetrahedron` (KO (2.40)) and
  `KOYGammaEqPhi` (KOY Thm 5), each pointing to its exact check.

### 3. The reading-3 constraints do **not** tropicalise from q = 0 leading terms

Asked: prove the reading-3 constraints (k ≡ 0 mod 3 cone, m parity class) are the tropicalisation
of the character polynomials' leading terms. Finding: **they are the q → 1 reading, not the
q → 0 crystal reading.** The ILP is a hybrid: its *cost* is the crystal leading exponent of Z(q)
(PR #11348, P1), its *constraints* are not.

- Lean, `QOU/MassTheory/ReadingThreeCrystalSign.lean` (uses the corpus `cheb` of
  `ReadingThreeChebyshevPeriod`): with s = q² − 1 + q⁻² = 1 + (q − q⁻¹)² (`s_eq`),
  `0 ≤ c_k(1) ↔ 3 ∣ k` (`cheb_at_one_nonneg_iff`) but for s ≥ 2 (every q near 0 or ∞)
  `0 ≤ c_k(s) ↔ k even` (`cheb_sign_crystal`); they disagree at k = 3, the ILP optimum's k
  (`k3_readings_disagree`).
- Probe, all constraints of the 1944-state ILP (`computations/probes/ko_3d_r/reading3_limit_readings.py`):

  | reading | feasible states | k part | m part |
  |---|---|---|---|
  | q → 0 leading coefficient (crystal) | 27 | {2,4,6}³ | (2,2) only |
  | q → ∞ leading coefficient | 27 (same set) | {2,4,6}³ | (2,2) only |
  | q = 1 exact | 72 | {3,6}³ | all 9 pairs |
  | (q−1)-adic leading term (germ) | 40 | {3,6}³ | not both odd |
  | q₀ exact | 40 (same as germ) | {3,6}³ | not both odd |

  Both ILP optima (3,3,3,1,2), (3,3,3,2,1) are infeasible in the crystal readings (L1).
- **The m parity class is second order at q = 1.** For m both odd the (5,4)-block character
  vanishes at q = 1 to order exactly 2 with negative (q−1)² coefficient (−8, −44, −44, −56 for
  m = (1,1), (1,3), (3,1), (3,3)); that row alone excludes every both-odd pair (L3). So the
  correct "tropicalisation" of the reading-3 constraints is with respect to the (q−1)-adic
  valuation (first order for k, second order for m), not the q-adic one.

## Reading

- Template, positive: the KO triad gives an exact, checked dictionary
  quantum (ℤ[q]) → q = 0 permutation → (min,+) of a birational map, and the same chain reaches the
  star–triangle move. Wherever the corpus has a subtraction-free birational map, its crystal limit
  is a piecewise-linear bijection obtainable for free; KO §2.5 and `birR_trop` are the pattern.
- For the ILP, negative and sharper: the crystal (q → 0) leading terms give a different feasible
  set that excludes the ILP optima. The ILP = crystal-limit link holds for the objective only.
  A fully crystal ILP would need constraints read at the q-adic valuation; a fully q → 1 one
  would read the cost at q = 1, where every state has weight 1. No production number changes.

## Not done here

- Saito 2014 (arXiv:1411.7824, Thms 4.2.5, 4.3.2): no library entry yet (not in PR #11376), so
  no claim node to escalate. Left for the ingest thread's next batch.
