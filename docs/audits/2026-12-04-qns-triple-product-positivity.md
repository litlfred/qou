# q-NS Part A: what blocks the triple-product positivity `h(p_k p_m p_n) ≥ 0`

Date: 2026-12-04. Beans `qou-q3dc`, `qou-pa7n`. Part A of `conj:regularity-breakdown`
stays open. Only QOU-formalised work, no OpenAI NS work, no empirical value in any proof.

## Where this sits

The eigenvalue cut (`q_ns_eigenvalue_cut`, #11367) proves the gain rule for the
candidate triad budget `Γ` from the matrix element
`h(P_k Γ(P_m, P_n)) = (λ_k − λ_m − λ_n)·h(P_k P_m P_n)` (#11364), under the hypothesis
that the triple products `T = h(P_k P_m P_n)` are non-negative. This note pins down
that hypothesis.

## Literature first

* Askey, *Linearization of the product of orthogonal polynomials* (1970): a monic
  recurrence `x p_n = p_{n+1} + α_n p_n + β_n p_{n−1}` with `α_n ≥ 0`, `β_n ≥ 0`, both
  non-decreasing, gives non-negative linearisation.
* Koornwinder, *Positive convolution structures associated with quantum groups*
  (Probability Measures on Groups X, 1991), and the `SU_q(2)` survey
  ([arXiv math/9407214](https://arxiv.org/pdf/math/9407214)): the little q-Legendre
  polynomials are the zonal spherical functions of `SU_q(2)`, and a product of zonal
  spherical functions expands with non-negative coefficients (squares of q-Clebsch–Gordan
  coefficients). A related discrete hypergroup:
  [arXiv math/9411230](https://arxiv.org/pdf/math/9411230).
* Rahman, *The linearization of the product of continuous q-Jacobi polynomials*, Canad. J.
  Math. 33 (1981).

## Findings

1. **The sign depends on the normalisation.** `computations/qns/triple_product_signs.py`
   uses exact rationals (`fractions.Fraction`) and the moments
   `h(ζ^m) = (−q)^m/[m+1]_{q²}` (`haarState_zetaB_pow`). It checks every triangle triple
   `|m−n| ≤ k ≤ m+n` with `m, n ≤ 5`, which is 146 triples, at `q = 3/2, 11/10, 9/10, 1/2`:
   * monic in `ζ`: **0 negative, 0 zero** at every `q`;
   * monic in `x = −ζ`: 55 negative.

   The corpus polynomial `jacobiPoly q n` has leading coefficient `∏_{k<n}(λ_n − λ_k)`.
   That is positive for `q² > 1`, since `λ` is strictly increasing (`lamz_pow_strictMono`).
   So `jacobiPoly` is a positive multiple of the `ζ`-monic polynomial, and the evidence
   says `T > 0` in the corpus normalisation.

   Even so, only the sign of `T·a_k a_m a_n` has meaning for the dynamics. Flipping the
   sign of a basis vector flips both `T` and the amplitude.
2. **Askey's criterion does not apply.** *(Corrected 2026-12-04.)* Shifting the variable
   leaves the linearisation coefficients unchanged, so the sign of the diagonal
   coefficients `α_n` is irrelevant. In the `ζ`-monic recurrence the `α_n` do increase.
   The criterion fails because the off-diagonal coefficients `β_n` decrease
   (`≈ 0.058, 0.020, 0.006, …` at `q = 3/2`). The earlier text blamed `α_n < 0`, which
   was wrong.
3. **The blocking lemma** is non-negative linearisation of the `ζ`-monic little
   q-Legendre polynomials under the Haar state:
   `p_m p_n = Σ_k c_{mn}^k p_k` with `c_{mn}^k ≥ 0`, equivalently `h(p_k p_m p_n) ≥ 0`.
   The literature proof (Koornwinder) goes through the tensor-product decomposition
   `V_m ⊗ V_n ≅ ⊕ V_k` of `U_q(su_2)` modules and its q-Clebsch–Gordan coefficients.
   That is exactly the subject of bean `qou-q3dc` ("needs q-CG coefficients"). The corpus
   has no tensor-product decomposition of `O_q(SU(2))` comodules yet.

## Not established

* ~~`h(p_k p_m p_n) ≥ 0`~~. **Now proved:** `haar_triple_nonneg` (PR #11418, stacked on
  #11393), by a Lagrange square on the weight-zero chain `F^i p_m · E^i p_n`. That route
  avoids the full q-Clebsch–Gordan decomposition. The check above remains only as
  evidence.
* Any route to Part A that avoids this lemma.
