import QOU.Transcendental.MathlibExt.QGevreyOrder.ProdAdds

/-!
# `QGevreyOrder`, step 7 of 41: `cauchyMul_norm_le_sum`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 cauchyMul_norm_le_sum
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-! ### MI-2 — the analytic convolution (Cauchy-product) law

    The q-Gevrey order under the CAUCHY product of power series
    `(a ⋆ b)_n = ∑_{k≤n} a_k · b_{n-k}` is governed by the Legendre–Fenchel
    quadratic envelope `E(s, t) = sup_{θ∈[0,1]}(sθ² + t(1−θ)²)`, NOT by the elementary
    log-additivity used for the pointwise product above.

    **CORRECTED LAW (MI-2).**  MI-1's stub asserted the additive law
    `order(a ⋆ b) = s + t`.  That is WRONG.  The RSZ dominant balance of
    `‖(a⋆b)_n‖ ∼ ∑_{k=0}^n q^{s k²/2} · q^{t (n-k)²/2}` is a Laplace/saddle sum:
    writing `θ = k/n ∈ [0,1]`, the leading `n²`-coefficient is the ENVELOPE

        `E(s,t) := sup_{θ∈[0,1]} ( s·θ² + t·(1−θ)² )`.

    The quadratic `g(θ) = s θ² + t(1−θ)²` has `g''(θ) = 2(s+t)`, so:

    * **Convex (not both ≤ 0)** — the sup is at an endpoint and
      `E(s,t) = max s t`.  The interior critical point `θ* = t/(s+t)` is a
      *minimum*; the sum is dominated by the boundary terms `k = 0` or `k = n`.
      (Growing/divergent q-Gevrey coefficients, `s` or `t > 0`.)
    * **Concave (both s,t ≤ 0)** — the sup is the interior saddle
      `θ* = t/(s+t)`, giving `E(s,t) = s·t/(s+t)` (the HARMONIC combination, not
      `s+t`).  This is the genuine convergent-q-Gevrey regime of RSZ.

    Exact evaluation at the closed-form critical point `θ* = t/(s+t)`:
    `(-1,-1) ↦ -1/2 = st/(s+t)`; `(-2,-1) ↦ -2/3 = st/(s+t)`;
    `(2,1) ↦ +2 = max`; `(1,3) ↦ +3 = max`; `(-3,1) ↦ +1 = max` (note `s+t = -2 < 0` yet
    `max`, since `t > 0`); `(-1/2,-2) ↦ -2/5 = st/(s+t)`.  So the split is
    **both ≤ 0 → `st/(s+t)`, otherwise → `max s t`**, NOT the sign of `s+t`, and
    never the additive `s+t`.

    **SCOPE (honest).**  The two analytic ingredients of the `≤` (upper)
    direction are proved sorry-free below: (i) `cauchyMul_norm_le_sum`, the
    triangle bound `‖(a⋆b)_n‖ ≤ ∑ ‖a_k‖‖b_{n-k}‖`; (ii) `exponent_le_envelope`,
    the exact dominant-balance inequality
    `s k² + t j² ≤ E(s,t)·(k+j)²` (`k,j ≥ 0`) — the mathematical heart, an
    identity-plus-sign completing-the-square argument in each regime.  The
    `ε`-`δ` assembly into the order LIMIT (upper bound) and the matching lower
    bound are now both **proved sorry-free**: the positive-coefficient case in
    `cauchyMul_order_of_pos` (interior saddle included), and the general
    normed-field case in `cauchyMul_order`, which reduces to it by a
    factor-`(n+1)` squeeze under a non-cancellation hypothesis plus everywhere-
    nonzero factors.  `NoCancellation` alone is insufficient — see
    `cauchyMul_order_noCancellation_insufficient`. -/

/-- **[MI-2 ingredient] Triangle bound for the Cauchy product (proved
    sorry-free).**  `‖(a⋆b)_n‖ ≤ ∑_{k≤n} ‖a_k‖·‖b_{n-k}‖`.  Combined with
    `exponent_le_envelope` this supplies the `≤` (upper) direction of the order
    law: each summand's exponent is envelope-bounded, and the `(n+1)`-fold sum
    is washed out by the `n²` denominator. -/
theorem cauchyMul_norm_le_sum (a b : ℕ → K) (n : ℕ) :
    ‖cauchyMul a b n‖ ≤ ∑ k ∈ Finset.range (n + 1), ‖a k‖ * ‖b (n - k)‖ := by
  unfold cauchyMul
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum ?_)
  intro k _
  exact (norm_mul (a k) (b (n - k))).le

end QGevreyOrder
