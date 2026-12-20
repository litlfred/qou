import QOU.Transcendental.FluidDynamics.DSSTailMatching.NormLeOfInfWitness

/-! Chain step of `QOU.Transcendental.FluidDynamics.DSSTailMatching`: `tendsto_K_dir_zero`. Statement and proof unchanged. -/

namespace QOU.FluidDynamics.DSSTailMatching
open scoped InnerProductSpace
section RadiusBounds
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- **Blow-up alternative.** Let `K n` be the inverted quadratic part at
truncation level `n` and `c n` a nonzero zero there. If `‖c n‖ → ∞`, then along
the directions `u n = ‖c n‖⁻¹ • c n` the quadratic part tends to `0`:
`‖K n (u n)‖ → 0`. Escaping zeros concentrate on approximate projective zeros
of the quadratic part. -/
theorem tendsto_K_dir_zero (K : ℕ → E → E)
    (hK : ∀ n (s : ℝ) c, K n (s • c) = s ^ 2 • K n c)
    (c : ℕ → E) (h : ∀ n, c n + K n (c n) = 0) (hc : ∀ n, c n ≠ 0)
    (hinf : Filter.Tendsto (fun n => ‖c n‖) Filter.atTop Filter.atTop) :
    Filter.Tendsto (fun n => ‖K n (‖c n‖⁻¹ • c n)‖) Filter.atTop (nhds 0) := by
  have heq : (fun n => ‖K n (‖c n‖⁻¹ • c n)‖) = fun n => ‖c n‖⁻¹ := by
    funext n
    have hid := radius_identity (K n) (hK n) (h n) (hc n)
    exact eq_inv_of_mul_eq_one_right hid
  rw [heq]; exact hinf.inv_tendsto_atTop

end RadiusBounds
end QOU.FluidDynamics.DSSTailMatching
