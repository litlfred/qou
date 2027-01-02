import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdSecond
import QOU.Transcendental.MathlibExt.StateAxis.BentLimit
import QOU.Transcendental.MathlibExt.StateAxis.SaddleNegOne
import QOU.Transcendental.QCalculus.FigureEightResurgence.CsqSpec

/-!
# The third series on the imaginary axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 third_axis
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open Complex.StateAxis in
open FigureEightResurgence (csq csq_spec) in
/-- **The limit for `b² = it`, `t → 0+`,** of the normalised integral at `ζ = −1/b` without its exponential: `−i √(p/(2p + 3))`. -/
theorem third_axis {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) :
    Tendsto (fun t : ℝ => st G (-1) (csq (t * I)) * exp (-(I * thirdExpo c) / (t * I))) (𝓝[>] 0)
      (𝓝 (-I * (√(p / (2 * p + 3)) : ℝ))) := by
  have pi := Real.pi_pos
  have p1 := h.p1
  obtain ⟨c0, c1, cr⟩ := saddle_neg_one h.cubic h.p1 h.p2 h.hc
  have hb : ∀ t : ℝ, 0 < t → 0 < (csq (t * I)).re ∧ csq (t * I) ^ 2 = t * I := fun t ht => by
    have := csq_spec (τ := t * I) (by simp [ht.ne']) (by simp)
    exact ⟨this.2.2.1, this.2.1⟩
  have d0 : 0 < Real.pi * (2 * p + 3) / (2 * p) := by positivity
  have L := bent_limit hG c0 c1 cr (a := -(Real.pi * (2 * p + 3) / (2 * p))) (by linarith)
    (third_second h.cubic h.p1 h.hc (by linarith)) hb
  have f : Tendsto (fun t : ℝ => exp ((Real.pi * t / 4 : ℝ) - 3 * Real.pi / 4 * I)) (𝓝[>] 0) (𝓝 (exp (-(3 * Real.pi / 4 * I)))) := by
    have : Continuous fun t : ℝ => exp ((Real.pi * t / 4 : ℝ) - 3 * Real.pi / 4 * I) := by fun_prop
    simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
  have F := f.mul L
  have v : exp (-(3 * Real.pi / 4 * I)) * ((1 + I) / 4 * (√2 : ℝ) * (√(2 * Real.pi / -(-(Real.pi * (2 * p + 3) / (2 * p)))) : ℝ)) =
      -I * (√(p / (2 * p + 3)) : ℝ) := by
    have e : exp (-(3 * Real.pi / 4 * I)) = -(1 + I) * (√2 : ℝ) / 2 := by
      rw [show (-(3 * Real.pi / 4 * I) : ℂ) = ((Real.pi / 4 : ℝ) : ℂ) * I - Real.pi * I by push_cast; ring, exp_sub, exp_pi_mul_I, exp_mul_I,
        ← ofReal_cos, ← ofReal_sin, Real.cos_pi_div_four, Real.sin_pi_div_four]
      push_cast; ring
    have q : √(2 * Real.pi / -(-(Real.pi * (2 * p + 3) / (2 * p)))) = 2 * √(p / (2 * p + 3)) := by
      rw [show 2 * Real.pi / -(-(Real.pi * (2 * p + 3) / (2 * p))) = 2 ^ 2 * (p / (2 * p + 3)) by field_simp,
        Real.sqrt_mul (by positivity), Real.sqrt_sq (by norm_num)]
    have t2 : ((√2 : ℝ) : ℂ) ^ 2 = 2 := by rw [← ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
    rw [e, q, ofReal_mul, ofReal_ofNat]
    linear_combination (-(1 + I) ^ 2 / 4 * (√(p / (2 * p + 3)) : ℝ) : ℂ) * t2 - ((√(p / (2 * p + 3)) : ℝ) : ℂ) / 2 * I_sq
  rw [v] at F
  refine F.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with t ht
  have ht : 0 < t := ht
  have tc : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  obtain ⟨b1, b2⟩ := hb t ht
  obtain ⟨b, hb'⟩ : ∃ b, b = csq (t * I) := ⟨_, rfl⟩
  rw [← hb'] at b1 b2 ⊢
  have hf : half b = exp (Real.pi * t / 4 - Real.pi / (4 * t) - 3 * Real.pi / 4 * I) := by
    rw [half, inv_pow, b2]; congr 1
    rw [mul_inv, inv_I]; field_simp
    linear_combination (-(t : ℂ) ^ 2 + 1) * I_sq
  have g : exp (-(I * thirdExpo c) / (t * I)) = exp (-(upper 2 (-1) (-1 + c * I) / t : ℝ) + Real.pi / (4 * t)) := by
    rw [thirdExpo]; congr 1; push_cast; field_simp [I_ne_zero]; ring
  rw [st, hf, g, Int.cast_neg, Int.cast_one, neg_one_mul]
  calc _ = G (-b⁻¹) b * (exp ((Real.pi * t / 4 : ℝ) - 3 * Real.pi / 4 * I) * exp (-(upper 2 (-1) (-1 + c * I) / t : ℝ))) := by ring
    _ = G (-b⁻¹) b * (exp (Real.pi * t / 4 - Real.pi / (4 * t) - 3 * Real.pi / 4 * I) *
        exp (-(upper 2 (-1) (-1 + c * I) / t : ℝ) + Real.pi / (4 * t))) := by
      rw [← exp_add, ← exp_add]; congr 2; push_cast; ring
    _ = _ := by ring

end QOU.QCalculus.FiveTwoResurgence
