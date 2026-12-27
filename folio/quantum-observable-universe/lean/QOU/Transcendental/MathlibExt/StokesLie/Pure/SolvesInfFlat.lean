import QOU.Transcendental.MathlibExt.StokesLie.Pure.ExistsBounds

/-!
# Solutions of a pure equation on a sector: `Solves.infFlat`

A step of `Pure`.

Archimedean step: T2 Solves.infFlat
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- A solution of a pure equation of positive slope is infinitely flat. -/
theorem Solves.infFlat {q : ℂˣ} (hq : 1 < ‖(q : ℂ)‖) {U : Set ℂˣ} (hU : Inv q U) {d : ℤ}
    (hd : 0 < d) {B : E ≃L[ℂ] E} {X : ℂˣ → E} (hX : ContinuousOn X U)
    (h : Solves q U d B.toLinearEquiv X) : InfFlat q U X := by
  intro K hK hc N
  obtain ⟨ρ, hρ, hb⟩ := exists_bounds hK hc hX
  set b := ‖(B.symm : E →L[ℂ] E)‖
  have hb0 : 0 ≤ b := norm_nonneg _
  have hq0 : 0 < ‖(q : ℂ)‖ := one_pos.trans hq
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  obtain ⟨C, hC⟩ := (tendsto_pow_mul_spiralProd hq 1 hd'
    (b * ρ ^ d * ‖(q : ℂ)‖ ^ N)).bddAbove_range
  refine ⟨C * ρ * ρ ^ N, fun z hz m => ?_⟩
  obtain ⟨h1, h2, h3⟩ := hb z hz
  have hz0 : 0 < ‖(z : ℂ)‖ := norm_pos_iff.2 z.ne_zero
  have hC' := hC ⟨m, rfl⟩
  simp only [Real.rpow_intCast] at hC'
  have hs := spiralProd_pos q 1 m
  have e1 : spiralProd q z m = ‖(z : ℂ)‖ ^ m * spiralProd q 1 m := by
    rw [spiralProd_eq q z, spiralProd_eq q 1]; simp
  have hz1 : 1 ≤ ρ ^ N * ‖(z : ℂ)‖ ^ N := by
    rw [← mul_pow]
    refine one_le_pow₀ ?_
    rw [inv_le_iff_one_le_mul₀ hz0] at h2
    exact h2
  have e2 : (‖(z : ℂ)‖ ^ m) ^ d ≤ (ρ ^ d) ^ m := by
    rw [← zpow_natCast, ← zpow_mul, ← zpow_natCast (ρ ^ d), ← zpow_mul, mul_comm,
      ← Real.rpow_intCast, ← Real.rpow_intCast]
    exact Real.rpow_le_rpow hz0.le h1 (by push_cast; positivity)
  have e3 : ‖(q : ℂ)‖⁻¹ ^ m * ‖(q : ℂ)‖ ^ m = 1 := by
    rw [← mul_pow, inv_mul_cancel₀ hq0.ne', one_pow]
  calc ‖X (back q m z)‖ ≤ b ^ m * spiralProd q z m ^ d * ‖X z‖ := h.back_norm_le hU (hK hz) m
    _ ≤ b ^ m * ((ρ ^ d) ^ m * spiralProd q 1 m ^ d) * ρ := by
        rw [e1, mul_zpow]; gcongr
    _ = ((b * ρ ^ d) ^ m * spiralProd q 1 m ^ d) * ρ := by rw [mul_pow]; ring
    _ ≤ ((b * ρ ^ d) ^ m * spiralProd q 1 m ^ d) * ρ * (ρ ^ N * ‖(z : ℂ)‖ ^ N) :=
        le_mul_of_one_le_right (by positivity) hz1
    _ = ((b * ρ ^ d * ‖(q : ℂ)‖ ^ N) ^ m * spiralProd q 1 m ^ d) * ρ *
          (ρ ^ N * ‖((back q m z : ℂˣ) : ℂ)‖ ^ N) := by
        rw [norm_back, mul_pow (‖(q : ℂ)‖⁻¹ ^ m), mul_pow (b * ρ ^ d), ← pow_mul ‖(q : ℂ)‖ N m,
          mul_comm N m, pow_mul]
        linear_combination (-((b * ρ ^ d) ^ m * spiralProd q 1 m ^ d * ρ * ρ ^ N * ‖(z : ℂ)‖ ^ N)) *
          (by rw [← mul_pow, e3, one_pow] :
            (‖(q : ℂ)‖⁻¹ ^ m) ^ N * (‖(q : ℂ)‖ ^ m) ^ N = 1)
    _ ≤ C * ρ * (ρ ^ N * ‖((back q m z : ℂˣ) : ℂ)‖ ^ N) := by gcongr
    _ = _ := by ring

end MathlibExt.StokesLie
