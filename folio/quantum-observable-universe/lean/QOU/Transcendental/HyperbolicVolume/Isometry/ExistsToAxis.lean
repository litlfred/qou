import QOU.Transcendental.HyperbolicVolume.Isometry.SmulHTmPrime

/-!
# The isometries of H³: `exists_to_axis`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `exists_to_axis`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- A rotation about `(0, 1)` moves a point to the axis. -/
theorem exists_to_axis (y : H3) : ∃ k : SL2, smulH k pO = pO ∧ (smulH k y).z = 0 := by
  -- first make the coordinate real
  obtain ⟨l, hl, hl2⟩ : ∃ l : ℂ, ‖l‖ = 1 ∧ (l ^ 2 * y.z).im = 0 := by
    by_cases hw : y.z = 0
    · exact ⟨1, norm_one, by rw [hw]; simp⟩
    · obtain ⟨l, hl⟩ := IsAlgClosed.exists_pow_nat_eq (conj y.z / (‖y.z‖ : ℂ)) two_pos
      have h1 : ‖l‖ ^ 2 = 1 := by
        rw [← norm_pow, hl, norm_div, Complex.norm_conj, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 hw)]
      refine ⟨l, (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h1, ?_⟩
      rw [hl, div_mul_eq_mul_div, mul_comm, Complex.mul_conj, ← Complex.ofReal_div, Complex.ofReal_im]
  have hl0 : l ≠ 0 := fun h => by rw [h, norm_zero] at hl; exact zero_ne_one hl
  set y1 := smulH (Dm l hl0) y with hy1
  have hy1z : y1.z = l ^ 2 * y.z := by rw [hy1, smulH_Dm']
  set r : ℝ := y1.z.re with hr
  have hz : y1.z = (r : ℂ) := Complex.ext rfl (by rw [hy1z, hl2]; simp)
  -- then rotate in the real plane
  let f : ℝ → ℝ := fun θ => Real.cos θ * Real.sin θ * (1 - (r ^ 2 + y1.t ^ 2)) + (Real.cos θ ^ 2 - Real.sin θ ^ 2) * r
  have hf : Continuous f := by fun_prop
  obtain ⟨θ, hθ⟩ : ∃ θ, f θ = 0 := by
    have h0 : f 0 = r := by simp [f]
    have h1 : f (Real.pi / 2) = -r := by simp [f]
    rcases le_total 0 r with h | h
    · exact mem_range_of_exists_le_of_exists_ge hf ⟨Real.pi / 2, by rw [h1]; linarith⟩ ⟨0, by rw [h0]; exact h⟩
    · exact mem_range_of_exists_le_of_exists_ge hf ⟨0, by rw [h0]; exact h⟩ ⟨Real.pi / 2, by rw [h1]; linarith⟩
  set c := Real.cos θ
  set s := Real.sin θ
  have hcs : c ^ 2 + s ^ 2 = 1 := Real.cos_sq_add_sin_sq θ
  let R : SL2 := mkSL (c : ℂ) (s : ℂ) (-(s : ℂ)) (c : ℂ) (by
    have : ((c ^ 2 + s ^ 2 : ℝ) : ℂ) = 1 := by rw [hcs]; simp
    push_cast at this; linear_combination this)
  have hcs' : (c : ℂ) ^ 2 + (s : ℂ) ^ 2 = 1 := by exact_mod_cast congrArg (fun x : ℝ => (x : ℂ)) hcs
  refine ⟨R * Dm l hl0, ?_, ?_⟩
  · have h1 : smulH (Dm l hl0) pO = pO := by
      rw [smulH_Dm']; exact H3.ext (mul_zero _) (by change ‖l‖ ^ 2 * 1 = 1; rw [hl]; norm_num)
    rw [smulH_mul, h1]
    refine smulH_eq_of (r := 1) (hermAct_eq_smul ?_ ?_ ?_) <;>
      simp only [A00, A01, A11, liftH, pO, R, ent_mkSL, e00_ofE, e01_ofE, e10_ofE, e11_ofE, map_neg, Complex.conj_ofReal,
        map_zero, norm_zero, Complex.ofReal_one, Complex.ofReal_add, Complex.ofReal_pow, Complex.ofReal_zero] <;>
      first | linear_combination hcs' | ring
  · rw [smulH_mul, ← hy1]
    obtain ⟨ρ, -, hρ⟩ := liftH_smulH R y1
    have h1 : (smulH R y1).z = ρ • A01 (ent R) (liftH y1) := congrArg (fun X : ℝ × ℂ × ℝ => X.2.1) hρ
    have h2 : A01 (ent R) (liftH y1) = ((c * s * (1 - (r ^ 2 + y1.t ^ 2)) + (c ^ 2 - s ^ 2) * r : ℝ) : ℂ) := by
      simp only [A01, liftH, R, ent_mkSL, e00_ofE, e01_ofE, e10_ofE, e11_ofE, map_neg, Complex.conj_ofReal, hz]
      rw [Complex.norm_real, Real.norm_eq_abs, sq_abs]
      push_cast; ring
    have h3 : c * s * (1 - (r ^ 2 + y1.t ^ 2)) + (c ^ 2 - s ^ 2) * r = 0 := hθ
    rw [h1, h2, h3, Complex.ofReal_zero, smul_zero]

end QOU.HyperbolicVolume
