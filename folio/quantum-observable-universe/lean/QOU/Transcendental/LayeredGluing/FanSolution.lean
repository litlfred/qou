import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.MonotoneContinuity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# An angle for the fan of the word `RⁿL`

For `m > 1` there is a complex angle `θ = α + i β` with `0 < m α < π / 2` and `β > 0` such that `cos (m θ) = - i sin θ`. With `m = (n + 2) / 2` it gives
the labels of the fan for `RⁿL`.

**Why.** The equation has a real and an imaginary part. The imaginary part is `sinh (m β) / cosh β = sin α / sin (m α)`. The left side is strictly increasing in
`β`, so `β` is a continuous function of `α`. The real part is `cos (m α) cosh (m β) = cos α sinh β`. At `α = π / (4 m)` the left side is larger, and
at `α = π / (2 m)` it is zero and the right side is positive. So there is a solution between them.

Archimedean step: T3 `exists_fanAngle`
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open Real Set

/-- **The angle of the fan.** -/
theorem exists_fanAngle {m : ℝ} (hm : 1 < m) : ∃ α β : ℝ, 0 < α ∧ m * α < π / 2 ∧ 0 < β ∧
    cos (m * α) * cosh (m * β) = cos α * sinh β ∧ sin (m * α) * sinh (m * β) = sin α * cosh β := by
  have hm0 : 0 < m := one_pos.trans hm
  have hπ := pi_pos
  -- `β` as a function of the quotient
  let h : ℝ → ℝ := fun β => sinh (m * β) / cosh β
  have hd : ∀ β, HasDerivAt h ((cosh (m * β) * m * cosh β - sinh (m * β) * sinh β) / cosh β ^ 2) β := fun β => by
    have h1 : HasDerivAt (fun β => sinh (m * β)) (cosh (m * β) * m) β := by
      have := (hasDerivAt_sinh (m * β)).comp β ((hasDerivAt_id β).const_mul m)
      simpa [Function.comp_def] using this
    exact h1.div (hasDerivAt_cosh β) (cosh_pos β).ne'
  have hc : Continuous h := continuous_iff_continuousAt.2 fun β => (hd β).continuousAt
  have habs : ∀ x, |sinh x| < cosh x := fun x => abs_lt.2 ⟨by have := exp_pos x; rw [← cosh_add_sinh] at this; linarith,
    sinh_lt_cosh x⟩
  have hmono : StrictMono h := strictMono_of_deriv_pos fun β => by
    rw [(hd β).deriv]
    refine div_pos ?_ (pow_pos (cosh_pos β) 2)
    have h1 : sinh (m * β) * sinh β ≤ cosh (m * β) * cosh β := by
      refine (le_abs_self _).trans ?_
      rw [abs_mul]
      exact mul_le_mul (habs _).le (habs _).le (abs_nonneg _) (cosh_pos _).le
    have h2 := mul_lt_mul_of_pos_right hm (mul_pos (cosh_pos (m * β)) (cosh_pos β))
    linarith
  have h0 : h 0 = 0 := by simp [h]
  have hsinh : ∀ β, 0 ≤ β → m * sinh β ≤ sinh (m * β) := by
    intro β hβ
    have hd' : ∀ x, HasDerivAt (fun β => sinh (m * β) - m * sinh β) (cosh (m * x) * m - m * cosh x) x := fun x => by
      have := ((hasDerivAt_sinh (m * x)).comp x ((hasDerivAt_id x).const_mul m)).sub ((hasDerivAt_sinh x).const_mul m)
      simpa [Function.comp_def, Pi.sub_def] using this
    have := monotoneOn_of_deriv_nonneg (convex_Ici 0) (f := fun β => sinh (m * β) - m * sinh β)
      (fun x _ => (hd' x).continuousAt.continuousWithinAt) (fun x _ => (hd' x).differentiableAt.differentiableWithinAt) (fun x hx => by
        rw [interior_Ici] at hx
        rw [(hd' x).deriv]
        have hx0 : 0 < x := hx
        have : cosh x ≤ cosh (m * x) := by
          rw [cosh_le_cosh, abs_of_pos hx0, abs_of_pos (mul_pos hm0 hx0)]
          exact le_mul_of_one_le_left hx0.le hm.le
        have := mul_le_mul_of_nonneg_left this hm0.le
        linarith) (mem_Ici.2 le_rfl) (mem_Ici.2 hβ) hβ
    simpa [Function.comp_def] using this
  -- the interval for `α`
  set a := π / (4 * m) with ha
  set b := π / (2 * m) with hb
  have ha0 : 0 < a := by positivity
  have hab : a ≤ b := div_le_div_of_nonneg_left hπ.le (by linarith) (by linarith)
  have hma : m * a = π / 4 := by rw [ha, ← mul_div_assoc, mul_comm (4 : ℝ), mul_div_mul_left _ _ (zero_lt_one.trans hm).ne']
  have hmb : m * b = π / 2 := by rw [hb, ← mul_div_assoc, mul_comm (2 : ℝ), mul_div_mul_left _ _ (zero_lt_one.trans hm).ne']
  have hbπ : b < π / 2 := by
    have := mul_lt_mul_of_pos_right hm (ha0.trans_le hab); linarith
  have hsin : ∀ α ∈ Icc a b, 0 < sin α ∧ 0 < sin (m * α) := fun α hα => by
    have h1 := mul_le_mul_of_nonneg_left hα.2 hm0.le
    exact ⟨sin_pos_of_pos_of_lt_pi (ha0.trans_le hα.1) (by linarith [hα.2]),
      sin_pos_of_pos_of_lt_pi (mul_pos hm0 (ha0.trans_le hα.1)) (by linarith)⟩
  have hle1 : ∀ α ∈ Icc a b, sin α ≤ sin (m * α) := fun α hα => by
    have h1 := mul_le_mul_of_nonneg_left hα.2 hm0.le
    have h0 := ha0.trans_le hα.1
    exact sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) (le_mul_of_one_le_left h0.le hm.le)
  -- the solution of the imaginary part
  have hlarge : ∀ C : ℝ, 0 ≤ C → ∃ T, C ≤ h T := by
    intro C hC
    have hm1 : 0 < m - 1 := sub_pos.2 hm
    refine ⟨log (2 * C + 1) / (m - 1), (le_div_iff₀ (cosh_pos _)).2 ?_⟩
    set T := log (2 * C + 1) / (m - 1) with hT
    have hT0 : 0 ≤ T := div_nonneg (log_nonneg (by linarith)) hm1.le
    have e1 : exp (m * T) = (2 * C + 1) * exp T := by
      have : m * T = log (2 * C + 1) + T := by
        have : (m - 1) * T = log (2 * C + 1) := by rw [hT, mul_div_cancel₀ _ hm1.ne']
        linarith
      rw [this, exp_add, exp_log (by linarith)]
    have e2 : 1 ≤ exp T := one_le_exp hT0
    have e3 : exp (-(m * T)) ≤ 1 := exp_le_one_iff.2 (neg_nonpos.2 (mul_nonneg hm0.le hT0))
    have e4 : exp (-T) ≤ exp T := exp_le_exp.2 (by linarith)
    have e5 := mul_le_mul_of_nonneg_left e4 hC
    rw [sinh_eq, cosh_eq, e1]
    linarith
  have hodd : ∀ β, h (-β) = -h β := fun β => by simp [h, neg_div]
  have hsurj : Function.Surjective h := fun q => by
    obtain ⟨T, hT⟩ := hlarge |q| (abs_nonneg q)
    exact mem_range_of_exists_le_of_exists_ge hc ⟨-T, by rw [hodd]; linarith [neg_abs_le q]⟩ ⟨T, (le_abs_self q).trans hT⟩
  let I : ℝ ≃o ℝ := hmono.orderIsoOfSurjective h hsurj
  have hI : ∀ q, h (I.symm q) = q := fun q => I.apply_symm_apply q
  let B : ℝ → ℝ := fun α => I.symm (sin α / sin (m * α))
  have hB : ContinuousOn B (Icc a b) := I.symm.continuous.comp_continuousOn
    (ContinuousOn.div continuous_sin.continuousOn (continuous_sin.comp (continuous_const.mul continuous_id)).continuousOn
      fun α hα => (hsin α hα).2.ne')
  have hB0 : ∀ α ∈ Icc a b, 0 < B α := fun α hα => hmono.lt_iff_lt.1 (by
    rw [h0, hI]; exact div_pos (hsin α hα).1 (hsin α hα).2)
  have hBe : ∀ α ∈ Icc a b, sin (m * α) * sinh (m * B α) = sin α * cosh (B α) := fun α hα => by
    have := hI (sin α / sin (m * α))
    have := (div_eq_div_iff (cosh_pos (B α)).ne' (hsin α hα).2.ne').1 this
    linarith
  -- the real part
  let G : ℝ → ℝ := fun α => cos (m * α) * cosh (m * B α) - cos α * sinh (B α)
  have hG : ContinuousOn G (Icc a b) := by
    refine ((continuous_cos.comp (continuous_const.mul continuous_id)).continuousOn.mul
      (continuous_cosh.comp_continuousOn (continuousOn_const.mul hB))).sub (continuous_cos.continuousOn.mul (continuous_sinh.comp_continuousOn hB))
  have hGa : 0 ≤ G a := by
    have haI : a ∈ Icc a b := ⟨le_rfl, hab⟩
    have hβ := hB0 a haI
    have e := hBe a haI
    have e1 := hsinh _ hβ.le
    have s0 : 0 < sin (m * a) := (hsin a haI).2
    have sc : cos (m * a) = sin (m * a) := by rw [hma, cos_pi_div_four, sin_pi_div_four]
    have ss : 2 * sin (m * a) ^ 2 = 1 := by
      rw [hma, sin_pi_div_four, div_pow, sq_sqrt zero_le_two]; norm_num
    have hca : 0 < cos a := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
    have hch : cosh (B a) ≤ cosh (m * B a) := by
      rw [cosh_le_cosh, abs_of_pos hβ, abs_of_pos (mul_pos hm0 hβ)]
      exact le_mul_of_one_le_left hβ.le hm.le
    show 0 ≤ cos (m * a) * cosh (m * B a) - cos a * sinh (B a)
    rw [sc]
    -- multiply by `2 m sin (m a)`
    have k1 : 2 * m * sin (m * a) * (cos a * sinh (B a)) ≤ sin (2 * a) * cosh (B a) := by
      have := mul_le_mul_of_nonneg_left e1 (mul_nonneg (mul_nonneg zero_le_two s0.le) hca.le)
      rw [sin_two_mul]
      calc _ = 2 * sin (m * a) * cos a * (m * sinh (B a)) := by ring
        _ ≤ _ := this
        _ = 2 * cos a * (sin (m * a) * sinh (m * B a)) := by ring
        _ = _ := by rw [e]; ring
    have k2 : sin (2 * a) * cosh (B a) ≤ m * cosh (m * B a) := by
      refine mul_le_mul ((sin_le_one _).trans hm.le) hch (cosh_pos _).le hm0.le
    have k3 : 2 * m * sin (m * a) * (sin (m * a) * cosh (m * B a)) = m * cosh (m * B a) := by linear_combination m * cosh (m * B a) * ss
    refine sub_nonneg.2 (le_of_mul_le_mul_left (k1.trans (k2.trans k3.ge)) (by positivity))
  have hbI : b ∈ Icc a b := ⟨hab, le_rfl⟩
  have hGb : G b < 0 := by
    show cos (m * b) * cosh (m * B b) - cos b * sinh (B b) < 0
    rw [hmb, cos_pi_div_two, zero_mul, zero_sub]
    exact neg_neg_of_pos (mul_pos (cos_pos_of_mem_Ioo ⟨by linarith, hbπ⟩) (sinh_pos_iff.2 (hB0 b hbI)))
  obtain ⟨α, hα, hαG⟩ := intermediate_value_Icc' hab hG ⟨hGb.le, hGa⟩
  have hαb : α < b := lt_of_le_of_ne hα.2 fun e => hGb.ne (e ▸ hαG)
  exact ⟨α, B α, ha0.trans_le hα.1, hmb ▸ mul_lt_mul_of_pos_left hαb hm0, hB0 α hα, sub_eq_zero.1 hαG, hBe α hα⟩

end QOU.Core.LayeredGluing
