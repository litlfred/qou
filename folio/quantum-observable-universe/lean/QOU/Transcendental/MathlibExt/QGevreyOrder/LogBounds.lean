import QOU.Transcendental.MathlibExt.QGevreyOrder.ThetaEqHalfGsBridge

/-!
# `QGevreyOrder`, step 21 of 41: `log_bounds`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 log_bounds
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-! ## MI-3(c): the order of an ACTUAL C1 coefficient sequence

`routeB_gaussian_order_half` and `qSquare_gaussian_order_two` are about the
explicit functions `q^{m²/4}` and `q^{n²}`. `theta_eq_half_gs_bridge` above
already flags what that leaves open — *"what remains probe-only is that the
kernel's actual coefficient sequence realises order ½"*. This section closes
that for one actual sequence: the C1 `∞`-side coefficients

    c₀ = 1,   c_{m+1} = cₘ·(1 + (q−1)qᵐ + (q−1)q^{2m})

(`QOU.Mass.C1FormalSolutionGrowth`, whose `natDegree_c1CoeffPoly` gives the
same `n²` on the polynomial side). The answer is **2**, not ½ — under the
definition at the top of this file. The sandwich

    (q−1)ⁿ q^{n²}  ≤  cₙ qⁿ  ≤  (2q−1)ⁿ q^{n²}

is proved by induction from `(q−1)q^{2m} ≤ M_m ≤ (2q−1)q^{2m}`, and both sides
of the resulting bound on `2 log_q cₙ / n²` are `2 log_q(const)/n + 2 − 2/n → 2`.

This does **not** settle which convention the manuscript intends — see the note
on `qSquare_gaussian_order_two`. It settles that, under the formalised one, an
actual C1 sequence gives `2`. -/

section C1InfOrder

variable {q : ℝ}

lemma log_bounds (hq : 1 < q) (n : ℕ) :
    (n:ℝ) * Real.log (q - 1) + ((n:ℝ) * (n:ℝ) - (n:ℝ)) * Real.log q
      ≤ Real.log (c1InfCoeff q n)
    ∧ Real.log (c1InfCoeff q n)
      ≤ (n:ℝ) * Real.log (2 * q - 1) + ((n:ℝ) * (n:ℝ) - (n:ℝ)) * Real.log q := by
  have hqp : (0:ℝ) < q := lt_trans zero_lt_one hq
  have hA : (0:ℝ) < q - 1 := by linarith
  have hB : (0:ℝ) < 2 * q - 1 := by linarith
  have hc : 0 < c1InfCoeff q n := c1InfCoeff_pos hq n
  have hqn : (0:ℝ) < q ^ n := pow_pos hqp n
  have hqnn : (0:ℝ) < q ^ (n * n) := pow_pos hqp _
  have hposL : (0:ℝ) < (q - 1) ^ n * q ^ (n * n) := mul_pos (pow_pos hA n) hqnn
  have hposM : (0:ℝ) < c1InfCoeff q n * q ^ n := mul_pos hc hqn
  have h1 := Real.log_le_log hposL (c1InfCoeff_lower hq n)
  have h2 := Real.log_le_log hposM (c1InfCoeff_upper hq n)
  have e1 : Real.log ((q - 1) ^ n * q ^ (n * n))
      = (n:ℝ) * Real.log (q - 1) + ((n:ℝ) * (n:ℝ)) * Real.log q := by
    rw [Real.log_mul (ne_of_gt (pow_pos hA n)) (ne_of_gt hqnn), Real.log_pow, Real.log_pow]
    push_cast
    ring
  have e2 : Real.log (c1InfCoeff q n * q ^ n)
      = Real.log (c1InfCoeff q n) + (n:ℝ) * Real.log q := by
    rw [Real.log_mul (ne_of_gt hc) (ne_of_gt hqn), Real.log_pow]
  have e3 : Real.log ((2 * q - 1) ^ n * q ^ (n * n))
      = (n:ℝ) * Real.log (2 * q - 1) + ((n:ℝ) * (n:ℝ)) * Real.log q := by
    rw [Real.log_mul (ne_of_gt (pow_pos hB n)) (ne_of_gt hqnn), Real.log_pow, Real.log_pow]
    push_cast
    ring
  rw [e1, e2] at h1
  rw [e2, e3] at h2
  constructor <;> nlinarith [h1, h2]
end C1InfOrder

end QGevreyOrder
