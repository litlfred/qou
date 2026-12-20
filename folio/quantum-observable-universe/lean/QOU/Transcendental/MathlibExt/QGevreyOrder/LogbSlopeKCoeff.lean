import QOU.Transcendental.MathlibExt.QGevreyOrder.C1InfCoeffOrderTwo

/-!
# `QGevreyOrder`, step 23 of 41: `logb_slopeKCoeff`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 logb_slopeKCoeff
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

section C1InfOrder
variable {q : ℝ}

end C1InfOrder

/-! ## MI-3(d): the Newton slope is the q-Gevrey LEVEL, not the order

Bean `qou-slpd` item 5. `IsQGevreyOrder` and `IsQGevreyLevel` are reciprocal
(RSZ §1.3.2), and this corpus carries one `½` of each kind — the Route-B
kernel's *order* and the C1 `∞`-side's *level*. Which one the Newton polygon
attaches to was the last step in the C1 chain carried by prose.

**RSZ's own touchstone cannot settle it.** The q-Euler / Tshakaloff equation
`zσf = f` has Newton slope `1` and solution `c_m = q^{m(m-1)/2}`, i.e. order `1`
**and** level `1`. At slope 1 the two readings agree, which is exactly why a `½`
could sit unexamined here: the one example everyone checks against is the one
case that cannot tell them apart. `slopeKCoeff_order_one` below is that case.

**The slope-`k` family separates them.** `L_k = z^kσ − 1` has Newton points
`(0,0)`, `(1,k)`, hence slope `k`; recursion `c_m = q^{m−k}c_{m−k}`; nonzero
coefficients `c_{jk} = q^{k j(j−1)/2}`; and therefore order `1/k`, level `k`. It
is the **level** that tracks the slope, and `slopeKCoeff_order` proves this for
**every** `k ≥ 1`, not just for sampled instances. `slopeKCoeff_order_half`
(`k = 2`) is the first case where the two readings differ.
`computations/qbeta/c3_w2_newton_slope_is_qgevrey_level.py` (4/4) additionally
checks the polygon and the recursion symbolically for `k = 1, 2, 3` — the two
inputs the Lean takes as given.

**Consequence for C1, and it is forced rather than chosen.** The computed Newton
slope at `∞` is `½` (`ThetaSlopeArithmetic.newtonSlopes_c1`). Read as a *level*
it predicts order `2`, i.e. growth `q^{n²}` — which is exactly
`c1InfCoeff_order_two` and `C1FormalSolutionGrowth.natDegree_c1CoeffPoly`. Read
as an *order* it would predict `q^{n²/4}`, off by a factor 4 in the exponent and
inconsistent with the corpus's own measured growth. So
`theta_eq_half_gs_bridge` below reaches the right **number** by the wrong route:
it grounds `c1Slope = ½` in the Route-B *order*, where the correct grounding is
the `∞`-side *level*. The number, and every downstream conclusion, is unchanged
— Door-i needs only that the two slope multisets differ, which is
`ThetaSlopeArithmetic.newtonSlopes_c1_ne_ggm`. -/

theorem logb_slopeKCoeff (q : ℝ) (hq : 1 < q) (k j : ℕ) :
    logb q (slopeKCoeff q k j) = (k : ℝ) * ((j : ℝ) * j - j) / 2 := by
  have hq0 : (0:ℝ) < q := lt_trans zero_lt_one hq
  have hlq : Real.log q ≠ 0 := ne_of_gt (Real.log_pos hq)
  have hd : 0 < slopeKCoeff q k j := slopeKCoeff_pos q hq0 k j
  have h := slopeKCoeff_sq_mul q k j
  have hlog : Real.log (slopeKCoeff q k j) + Real.log (slopeKCoeff q k j)
      + ((k : ℝ) * j) * Real.log q = ((k : ℝ) * ((j : ℝ) * j)) * Real.log q := by
    have := congrArg Real.log h
    rwa [Real.log_mul (mul_ne_zero (ne_of_gt hd) (ne_of_gt hd)) (ne_of_gt (pow_pos hq0 _)),
         Real.log_mul (ne_of_gt hd) (ne_of_gt hd), Real.log_pow, Real.log_pow,
         Nat.cast_mul, Nat.cast_mul, Nat.cast_mul] at this
  rw [logb, div_eq_iff hlq]
  linarith

end QGevreyOrder
