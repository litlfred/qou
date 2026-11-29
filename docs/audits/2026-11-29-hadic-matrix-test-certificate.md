# (q−1)-adic certification of the reading-2 matrix test, three particles (2026-11-29)

Thread "Certify the matrix test at h-adic order 3". Mathematics only. Exact integer and
rational arithmetic throughout (python-flint); no floating point anywhere. q0 is the exact
rational value of the 50-digit pin `Q_50_DIGIT_STR` (qou 9110e4a), t0 = q0 − 1.

## Result

| | |
|---|---|
| states | 3087: k_i in 0..6, m_j in 1..3, cost 2Σk + 4Σm |
| exact verdict at q0 | **27 pass, 3060 fail, 0 on the boundary** (no zero eigenvalues) |
| agreement with the 60-digit MPFR list (`collision-height/reading2-full-pass-states-A3.json`) | **identical 27 states** |
| failures certified from the truncation | all 3060, at order K ≤ 6 |
| passes certified from the truncation | all 27, at order 8 ≤ K ≤ 16 |
| contradictions between a certified verdict and the exact verdict | none |
| minimizer, k in 0..6 | (0,0,0;2,2), cost 16, certified at **K = 8** |
| minimizer, k_i ≥ 1 | (3,3,3;2,2), cost 34, unique, certified at **K = 12** |

**Order 3 does not certify the matrix test.** At K = 3, 2976 of the 3060 failures are
certified (1962 at K = 0, 890 at K = 1, 41 at K = 2, 83 at K = 3), but no pass is. The
remaining failures need K = 4 (55), 5 (23) and 6 (6). Passes need K = 8 (1 state), 9 (3),
11 (6), 12 (7), 13 (6), 15 (3), 16 (1). The order grows with the word length: every pass
has m = (2,2) and k_i ∈ {0,3,6}, and the required K rises from 8 at (0,0,0) to 16 at
(6,6,6).

**Stability of the minimizer.** Certified verdicts are sound, so once a state is certified
it keeps its verdict at every higher order. For k_i ≥ 1 nothing is certified to pass below
K = 12; at K = 12 the cheapest certified pass is (3,3,3;2,2) and no state of cost ≤ 34 is
still undecided, so the minimizer is certified at K = 12 and stays fixed through K = 30
(the run's ceiling, at which every state is decided). For k in 0..6 the same happens at
K = 8 with (0,0,0;2,2). The minimizer does not move between orders; only the order at
which it becomes certified differs from reading 3 (K = 3 there).

Per-block orders for the 27 passes are in the table at the end. The hardest block is
always (6,3) or (5,4), and the trivial block (9) certifies at K ≤ 3.

## Method

1. **Basis.** On each two-row block λ = (9−k, k), k = 0..4 (dims 1, 8, 27, 48, 42), use
   Temperley–Lieb link patterns with σ = q − E, σ⁻¹ = q⁻¹ − E, E² = (q+q⁻¹)E. The form G
   is the meander (standard-module) form, G[a,b] = (q+q⁻¹)^{loops} or 0. Checked
   exactly: Gᵀ = G and Eᵀ G = G E for every generator, and G is positive definite at q0 on
   all five blocks (charpoly sign changes, exact).
2. **Test.** S_s = G W_s + (G W_s)ᵀ ⪰ 0 on every block, plus the H_3 alone conditions
   χ_(2,1)(V^k) ≥ 0. This is congruent to PSD of the orthogonal symmetric part
   (O = G^{1/2} W G^{-1/2}, and G^{1/2}(O + Oᵀ)G^{1/2} = S), the same congruence the
   collisions thread verified for the seminormal form.
3. **Integer polynomials.** The positive scalings qE, qσ, qσ⁻¹ and q^k G make every
   matrix an integer polynomial in q. The 243 basis words V0^a V3^b V6^c B0^{m0} B1^{m1}
   (a,b,c ≤ 2) are computed by Kronecker substitution at q = 1 + 2^512 in integer
   matrices and decoded into exact t-coefficient matrices. The largest coefficient has
   61 bits, far below the 511-bit decoding limit. A state is
   S_s = Σ_abc γ_abc(t) S̃_abc(t), with γ_abc from the cubic V³ = 1 + x(V − V²).
4. **Normalization.** The largest power q^e dividing every entry is removed from each
   basis matrix and each γ_abc, and the state is divided by the smallest such power over
   its 27 terms. This is a positive scalar, so PSD is unchanged. Without it the binomial
   growth of (1+t)^e inflates the orders; (3,3,3;2,2) then needs K = 16 instead of 12.
5. **Truncation and tail.** X_K = Σ_{j≤K} S_{s,j} t0^j, and
   τ_K = Σ_abc Σ_{i+j>K} |γ_abc,i| · ‖S̃_abc,j‖ · t0^{i+j},
   where ‖·‖ = min(max absolute row sum, ⌈Frobenius⌉), both upper bounds for the spectral
   norm. By Weyl's inequality, λ_min(X_K) > τ_K certifies a pass and λ_min(X_K) < −τ_K
   certifies a failure.
6. **Eigenvalue location, exact.** X_K is rounded to an integer matrix Y at a
   2^160-relative scale, and the rounding error (≤ d/2 units in ∞-norm) is added to the
   margin. The number of eigenvalues of Y above a rational c is the number of sign
   changes in the coefficients of charpoly(Y)(μ + c). Descartes' rule is exact here
   because the polynomial is real-rooted. The exact verdict at q0 uses the full sum with
   τ = 0.
7. **Alone conditions.** These use the scalar ladder from the polytope thread on the
   content-stripped polynomial q^{2k+2}χ_(2,1)(V^k).

## Named hypotheses and what is not proved here

- **H-TL (block identification).** The link-pattern module (9−k,k) is isomorphic to the
  seminormal block (9−k,k) that the corpus uses. Evidence: exact equality of all
  243 × 5 basis traces at q0 (polytope thread, `tlcheck.py`), and here the identical
  27-state pass set. This is the standard Temperley–Lieb quotient of H_n on two-row
  blocks, but this run does not prove it.
- **Uniqueness of the invariant form up to a positive scalar** (Schur's lemma for an
  absolutely irreducible block). This makes the meander-form test equal to the
  orthogonal-form test, given that G is positive definite at q0, which is checked exactly.
- **The 27-word expansion** relies on the cubic relation and on commuting windows. Both
  are proved in the polytope thread (qou PR 10243).
- All verdicts are at the 50-digit rational q0, not at the real number it pins.
- The tail bound is a priori: it uses only absolute values of basis-level coefficients,
  never the exact value at q0. A sharper bound that uses state-level coefficients would
  lower the orders, but it has not been tried.

## Files

All under `computations/hadic_matrix_test/` (python-flint, no floating point).

- `tlpoly.py`: Temperley–Lieb link patterns and generator action, copied from the
  polytope thread's derivation.
- `build_basis.py`: 243 × 5 exact t-coefficient matrices (≈ 6 min). Writes
  `Sbasis_512.pkl` to `$HADIC_WORKDIR` (default: this directory; not committed).
- `hadic_ladder.py`: the ladder and the exact q0 verdict for all 3087 states (≈ 75 min on
  4 cores). Resumes from `ladder_K30.jsonl`.
- `ladder_K30.jsonl`: per state, the alone orders and, per block, the certification
  order, verdict, exact verdict and ladder history.
- `analyze.py [reading2-full-pass-states-A3.json]`: the summary above; the optional argument
  is the collisions thread's MPFR pass list to compare against.

The certificate logic is formalised, sorry-free, in
`QOU/Confinement/MatrixTestCertificate.lean`: `pos_of_margin` and `neg_of_margin`
(soundness of the pass and fail certificates), and `qf_sum_smul_le`,
`qf_abs_le_rowSum`, `qf_abs_le_of_frobenius` (assembly of τ). The exact eigenvalue count
at t0 and H-TL are not formalised.

## Per-block certification orders of the 27 passes

Each row lists the alone orders for particles 0/1/2, then blocks (9), (8,1), (7,2), (6,3), (5,4).

    (0,0,0;2,2) 16  alone 0,0,0  blocks 0,3,6,8,8
    (0,0,3;2,2) 22  alone 0,0,0  blocks 0,5,8,9,9     (+ permutations)
    (0,0,6;2,2) 28  alone 0,0,1  blocks 1,6,9,11,10
    (0,3,3;2,2) 28  alone 0,0,0  blocks 0,5,9,11,10
    (3,3,3;2,2) 34  alone 0,0,0  blocks 1,6,10,12,12
    (0,3,6;2,2) 34  alone 0,0,1  blocks 1,7,11,12,12
    (3,3,6;2,2) 40  alone 0,0,1  blocks 2,7,11,13,13
    (0,6,6;2,2) 40  alone 0,1,1  blocks 2,8,12,13,13
    (3,6,6;2,2) 46  alone 0,1,1  blocks 2,8,13,15,14
    (6,6,6;2,2) 52  alone 1,1,1  blocks 3,9,14,16,15
