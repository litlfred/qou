/-
  `∑_{n∈ℤ} e^{−a(n−c)²} = √(π/a) · θ₂(−c, iπ/a)` — bean `qou-mlgp` (B).

  WHAT THIS IS FOR.  In the Laplace/saddle-point evaluation of Kashaev's sum
  (`computations/probes/one_loop_c_sigma_tetrahedral_probe.py`, which derives
  `c_σ(4₁) = 3^{−1/4}`) one replaces a DISCRETE sum over `k` by a CONTINUUM
  Gaussian integral near the saddle.  The one-loop constant is the value of that
  integral, so the whole derivation is only as good as the error in that one
  replacement.  Naive Euler–Maclaurin gives `O(a)` — the same order as the
  one-loop term itself, which would sink it.

  The identity below says the true error is `O(e^{−π²/a})`.  Writing out the
  `n = 0` term of the theta series,

      ∑_{n∈ℤ} e^{−a(n−c)²} = √(π/a) · ( 1 + 2∑_{n≥1} e^{−π²n²/a} cos(2πnc) )

  and `√(π/a) = ∫_ℝ e^{−a(x−c)²} dx` is exactly the continuum integral.  So
  sum = integral × (1 + O(e^{−π²/a})): **exponentially** small, not
  polynomially.  There is no `1/N` discretisation correction to the
  saddle-point step at all, and `c_σ` is fixed by the continuum Laplace
  integral alone.

  AT THE `4₁` SADDLE, CONCRETELY.  The tetrahedral probe computes
  `|φ''(k*)| = 2π√3/N`, so `a = |φ''|/2 = π√3/N` and

      √(π/a)   = √(N/√3)        — exactly the Laplace factor that probe uses
      e^{−π²/a} = e^{−πN/√3}    — the entire discretisation error

  which is `10^{−79}` at `N = 100`.  The measured `d log(deviation)/dN` agrees
  with `−π/√3` to 18 digits (`laplace_sum_theta_exactness_probe.py`).  Note
  also that the offset `c` — where the saddle sits relative to the integer
  lattice — enters only inside a `cos` multiplying an already exponentially
  small factor, so it is uniformly harmless.  It was never the obstacle.

  ALL THE MOMENTS AT ONCE, AND THE HIGHER REMAINDER.  Replacing `c` by
  `c + t/2a` and completing the square gives `hasSum_gaussian_theta_tilt` below,
  the exponentially-tilted sum — the moment generating function of the discrete
  Gaussian.  Differentiating it `m` times in `t` at `t = 0` gives
  `∑_k (k−c)^m e^{−a(k−c)²}`, and since `θ₂(−c′, iπ/a) = 1 + O(e^{−π²/a})`
  UNIFORMLY in the shift `c′`, every discrete Gaussian moment equals its
  continuum value to that order.  So expanding `e^R` against the Gaussian —
  which is how the cubic-and-higher remainder `R` of `φ` enters — produces for
  the SUM exactly the series it produces for the INTEGRAL: the two asymptotic
  expansions agree at every order in `1/N`, not merely at leading order.

  WHAT THIS DOES NOT COVER, STATED CAREFULLY.  The `e^{−π²/a}` rate above is for
  an EXACT Gaussian and must not be quoted for the full potential.  Measured on
  the real `4₁` cubic and quartic (`laplace_higher_remainder_probe.py`), the
  cubic/quartic terms move the relevant complex saddle and roughly HALVE the
  rate: `d(−log deviation)/dN ≈ 0.81` against the pure-Gaussian `π/√3 ≈ 1.814`.
  It stays exponential — which is the only thing the one-loop constant needs —
  but it is not the same constant.  Separately, all of this concerns the
  agreement of EXPANSIONS; a bound on the actual sums still needs the usual
  window-plus-tail control, and the integral's own `1/N` corrections are a
  different question again.

  This is the exact complement of `qou-mlgp` (A).  There the sum is
  `s_k = −∑_{j≤k} log(2 sin(jπ/N))`, whose integrand is SINGULAR at the `j = 0`
  endpoint, and the corrections are genuinely polynomial (`O(log N)`) — see
  `QOU/Knot/KashaevProdEndpoint.lean`.  Here the summand is entire and rapidly
  decaying, and Poisson summation kills every polynomial correction.

  WHAT MATHLIB ALREADY HAS, AND WHAT IT DOES NOT.  Mathlib proves the same
  transformation in un-theta'd form:
  `Complex.tsum_exp_neg_quadratic (ha : 0 < a.re) (b : ℂ)`, in
  `Mathlib/Analysis/SpecialFunctions/Gaussian/PoissonSummation.lean`, gives
  `∑' n, cexp(−πa n² + 2πb n) = 1/a^{1/2} · ∑' n, cexp(−π/a·(n + Ib)²)`.
  Specialising `a ↦ a/π`, `b ↦ ac/π` recovers the identity below, so this file
  adds NO analytic input.  What it adds is (i) the bridge to `jacobiTheta₂` in
  the normalisation `θ₂(−c, iπ/a)`, where the exponential tail bound is legible
  and Mathlib's theta API (`JacobiTheta/Bounds.lean`) applies, and (ii) a
  `HasSum`, not just a `tsum` — summability is carried, not assumed, which the
  downstream Laplace argument needs in order to split off the tail.

  THE PROOF is one instantiation of `jacobiTheta₂_functional_equation` plus
  bookkeeping.  At `τ = ia/π`, `z = −iac/π` the theta term
  `exp(2πinz + πin²τ)` becomes `e^{ac²}·e^{−a(n−c)²}`, and the functional
  equation's prefactor `1/(−iτ)^{1/2}` becomes `(π/a)^{1/2}`.  The one fiddly
  step is that complex power, which must be identified with the real `√(π/a)`
  on the positive imaginary axis (`hcpow`, via `Complex.ofReal_cpow`).

  -- Ref: [leitner2026] QOU/Knot/KashaevProdEndpoint.lean   (the (A) complement)
  -- Ref: [leitner2026] QOU/MathlibExt/RootsOfUnityProduct.lean
  -- Ref: [leitner2026] computations/probes/one_loop_c_sigma_tetrahedral_probe.py
  -- Ref: [leitner2026] computations/probes/laplace_sum_theta_exactness_probe.py
  -- Ref: [leitner2026] computations/probes/laplace_higher_remainder_probe.py
-/
import QOU.Transcendental.MathlibExt.GaussianThetaSum.HasSumGaussianThetaReal
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable

/-!
# GaussianThetaSum

Jacobi theta transformation identity for shifted discrete Gaussian sums.

This file is split into a chain under `GaussianThetaSum/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
