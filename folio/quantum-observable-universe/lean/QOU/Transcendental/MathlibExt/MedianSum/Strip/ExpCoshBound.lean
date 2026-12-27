import QOU.Transcendental.MathlibExt.MedianSum.Strip.StripShift

/-!
# Integrals along rays, in logarithmic coordinates: `exp_cosh_bound`

A step of `Strip`.

Archimedean step: T2 exp_cosh_bound
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The function `exp (-ε (eˣ + e⁻ˣ))` decays faster than every `e^{-N |x|}`. -/
theorem exp_cosh_bound {ε : ℝ} (hε : 0 < ε) (N : ℝ) :
    ∃ K, 0 ≤ K ∧ ∀ x : ℝ, Real.exp (N * |x|) * Real.exp (-ε * (Real.exp x + (Real.exp x)⁻¹)) ≤
      K * (1 + |x|) ^ (-2 : ℝ) := by
  obtain ⟨n, hn⟩ := exists_nat_ge (N + 2)
  refine ⟨n.factorial / ε ^ n, by positivity, fun x => ?_⟩
  have h1 : Real.exp |x| ≤ Real.exp x + (Real.exp x)⁻¹ := by
    rcases abs_cases x with ⟨h, -⟩ | ⟨h, -⟩ <;> rw [h]
    · linarith [inv_pos.2 (Real.exp_pos x)]
    · rw [Real.exp_neg]; linarith [Real.exp_pos x]
  set u := Real.exp x + (Real.exp x)⁻¹
  have hu : 0 < u := (Real.exp_pos _).trans_le h1
  have h2 : (ε * u) ^ n / n.factorial ≤ Real.exp (ε * u) :=
    Real.pow_div_factorial_le_exp _ (by positivity) n
  have h3 : Real.exp (-ε * u) ≤ n.factorial / (ε * u) ^ n := by
    rw [neg_mul, Real.exp_neg, inv_le_comm₀ (Real.exp_pos _) (by positivity), inv_div]
    exact h2
  have h4 : Real.exp (-ε * u) ≤ n.factorial / ε ^ n * Real.exp (-(n * |x|)) := by
    refine h3.trans ?_
    rw [mul_pow, Real.exp_neg, Real.exp_nat_mul, ← div_eq_mul_inv, div_div]
    gcongr
  have h5 : (1 + |x|) ^ (-2 : ℝ) = ((1 + |x|) ^ 2)⁻¹ := by
    rw [Real.rpow_neg (by positivity)]; norm_cast
  calc _ ≤ Real.exp (N * |x|) * (n.factorial / ε ^ n * Real.exp (-(n * |x|))) := by gcongr
    _ = n.factorial / ε ^ n * Real.exp ((N - n) * |x|) := by
      rw [mul_left_comm, ← Real.exp_add]; ring_nf
    _ ≤ n.factorial / ε ^ n * Real.exp (-(2 * |x|)) := by
      gcongr
      nlinarith [abs_nonneg x]
    _ ≤ _ := by
      rw [h5, Real.exp_neg]
      gcongr
      rw [two_mul, Real.exp_add, ← sq]
      gcongr
      linarith [Real.add_one_le_exp |x|]

end MathlibExt.MedianSum
