import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Cusp.BorelDiscSubset

/-!
# McSpirit–Rolen, Theorem 1.5: the Type-6 obstruction at a rational cusp

A step of `Theorem15`.

Archimedean step: T2 type6_obstruction_aux
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- **Type 6, the obstruction at a rational cusp**, for a representative with `a < 0`. -/
theorem type6_obstruction_aux {a b c d : ℤ} (hc : c ≠ 0) (ha : a < 0) (hdet : a * d - b * c = 1) :
    ∃ φ : PowerSeries ℂ, ∀ (θ : ℝ) (w : ℂ), 0 < w.im → 0 < Real.cos (θ - w.arg) →
      0 < (c : ℝ) * Real.cos θ → IsBorelLaplaceSum φ θ w
        (type6 (-(d / c) + w) - (c * w)⁻¹ * type6 (a / c - 1 / ((c : ℂ) ^ 2 * w)) -
          ((|c| : ℤ) * type6Singular ((c : ℂ) ^ 2 * w) - (c * w)⁻¹)) := by
  obtain ⟨ε, s, hε, hs, hcs⟩ : ∃ ε s : ℤ, (ε = 1 ∨ ε = -1) ∧ 0 < s ∧ c = ε * s := by
    rcases lt_or_gt_of_ne hc with h | h
    · exact ⟨-1, -c, .inr rfl, by omega, by ring⟩
    · exact ⟨1, c, .inl rfl, h, by ring⟩
  have habs : |c| = s := by
    rcases hε with rfl | rfl <;> rw [hcs] <;> simp [abs_of_pos hs]
  have hε2 : ε * ε = 1 := by rcases hε with rfl | rfl <;> norm_num
  have hε0 : ε ≠ 0 := by rcases hε with rfl | rfl <;> norm_num
  obtain ⟨H, hH, hHe⟩ := extends_of_ne (a := s) (b := ε * d) (c := -(ε * a)) (d := -(ε * b))
    (neg_ne_zero.2 (mul_ne_zero hε0 ha.ne)) (by
      rw [hcs] at hdet; linear_combination hdet + a * d * hε2)
  set α : ℝ := -(a * c) with hα
  have hsR : (0 : ℝ) < s := by exact_mod_cast hs
  have hsC : (s : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  have hcC : (c : ℂ) ≠ 0 := by exact_mod_cast hc
  have hεC : (ε : ℂ) * ε = 1 := by exact_mod_cast hε2
  have hεC0 : (ε : ℂ) ≠ 0 := by exact_mod_cast hε0
  have hcsC : (c : ℂ) = ε * s := by exact_mod_cast hcs
  have hdetC : (a : ℂ) * d - b * c = 1 := by exact_mod_cast hdet
  have hαC : (α : ℂ) = -(a * c) := by rw [hα]; push_cast; ring
  have hαc : ∀ θ : ℝ, 0 < (c : ℝ) * Real.cos θ → 0 < α * Real.cos θ := fun θ h => by
    have : (a : ℝ) < 0 := by exact_mod_cast ha
    rw [hα]; nlinarith
  -- the denominator of the second factor
  have hrow : ∀ w : ℂ, ((-(ε * a) : ℤ) : ℂ) * (-(d / c) + w) + ((-(ε * b) : ℤ) : ℂ) =
      (1 + α * w) / s := fun w => by
    push_cast
    rw [hαC, eq_div_iff hsC]
    have e : (ε : ℂ) * s = c := hcsC.symm
    have e2 : (s : ℂ) = ε * c := by rw [hcsC]; linear_combination (-(s : ℂ)) * hεC
    rw [e2]; field_simp
    linear_combination (-(a : ℂ) * (c * w - d) - b * c) * hεC + hdetC
  set U : Set ℂ := {w | 1 + α * w ∈ slitPlane} with hU
  have hUo : IsOpen U := isOpen_slitPlane.preimage (by fun_prop)
  have h0U : (0 : ℂ) ∈ U := by simp [hU]
  set L : ℂ → ℂ := fun w => log (1 + α * w) with hL
  have hLd : DifferentiableOn ℂ L U := fun w hw =>
    ((by fun_prop : DifferentiableAt ℂ (fun w : ℂ => 1 + α * w) w).clog hw).differentiableWithinAt
  set G : ℂ → ℂ := fun w => H (-(d / c) + w) + 4 / (2 * π * I * s) * dslope L 0 w with hG
  have hGd : DifferentiableOn ℂ G U := by
    refine DifferentiableOn.add (fun w hw => ?_)
      (((differentiableOn_dslope (hUo.mem_nhds h0U)).2 hLd).const_mul _)
    have h1 := hH (-(d / c) + w) (by
      rintro ⟨r, hr, h⟩
      rw [hrow, div_eq_iff hsC] at h
      have h3 : 1 + (α : ℂ) * w = ((r * s : ℝ) : ℂ) := by rw [h]; push_cast; ring
      have h4 : 1 + (α : ℂ) * w ∈ slitPlane := hw
      rw [h3, ofReal_mem_slitPlane] at h4
      nlinarith)
    exact (DifferentiableAt.comp (𝕜 := ℂ) (g := H) (f := fun w : ℂ => -((d : ℂ) / c) + w) w h1
      (by fun_prop)).differentiableWithinAt
  refine ⟨taylorSeries G + PowerSeries.C (s : ℂ) *
    moebiusSeries α ((c : ℝ) ^ 2 : ℝ) type6Series, fun θ w hw hθ hcθ => ?_⟩
  have hw0 : w ≠ 0 := by rintro rfl; simp at hw
  obtain ⟨r1, r2⟩ := re_dir θ hw0 hθ
  have hα0 := hαc θ hcθ
  have hdisc := borelDisc_subset hα0 r1
  have b1 := isBorelLaplaceSum_taylor hUo hGd r1 r2 hdisc
  -- the point `w'`
  have hz : 0 < (-(d / c) + w : ℂ).im := by
    have : (-(d / c) + w : ℂ) = ((-(d / c) : ℝ) : ℂ) + w := by push_cast; ring
    rw [this, add_im, ofReal_im, zero_add]; exact hw
  have hαne : α ≠ 0 := by rintro h; rw [h, zero_mul] at hα0; exact hα0.false
  have hD : 1 + (α : ℂ) * w ≠ 0 := fun h => by
    have := congrArg Complex.im h
    simp [hαne, hw.ne'] at this
  have hc2 : (0 : ℝ) < (c : ℝ) ^ 2 := by
    have : (c : ℝ) ≠ 0 := by exact_mod_cast hc
    positivity
  set w' : ℂ := ((c : ℝ) ^ 2 : ℝ) * w / (1 + α * w) with hw'
  have hw'i : 0 < w'.im := by
    have e : w'.im = (c : ℝ) ^ 2 * w.im / normSq (1 + α * w) := by
      rw [hw', div_im, ← sub_div]; congr 1; simp [-ofReal_pow]; ring
    rw [e]; exact div_pos (mul_pos hc2 hw) (normSq_pos.2 hD)
  have hw'0 : w' ≠ 0 := fun h => by rw [h] at hw'i; simp at hw'i
  -- the direction is admissible at `w'`
  have hinv : exp (θ * I) / w' = ((c : ℝ) ^ 2 : ℝ)⁻¹ * (exp (θ * I) / w + α * exp (θ * I)) := by
    have : (((c : ℝ) ^ 2 : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hc2.ne'
    rw [hw', ofReal_inv]; field_simp
  have hre' : 0 < (exp (θ * I) / w').re := by
    rw [hinv, re_ofReal_mul, add_re, re_ofReal_mul, exp_ofReal_mul_I_re]
    positivity
  have hθ' : 0 < Real.cos (θ - w'.arg) := by
    have e : (exp (θ * I) / w').re = Real.cos (θ - w'.arg) / ‖w'‖ := by
      conv_lhs => rw [← norm_mul_exp_arg_mul_I w']
      rw [show exp (θ * I) / (‖w'‖ * exp (w'.arg * I)) =
        exp (((θ - w'.arg : ℝ) : ℂ) * I) / (‖w'‖ : ℝ) by
          push_cast; rw [sub_mul, exp_sub]; field_simp, div_ofReal_re, exp_ofReal_mul_I_re]
    rw [e] at hre'
    exact (div_pos_iff_of_pos_right (norm_pos_iff.2 hw'0)).1 hre'
  have hεθ : 0 < (ε : ℝ) * Real.cos θ := by
    have e : (c : ℝ) * Real.cos θ = s * (ε * Real.cos θ) := by rw [hcs]; push_cast; ring
    rw [e] at hcθ; exact (mul_pos_iff_of_pos_left hsR).1 hcθ
  have b2 := ((isBorelLaplaceSum_type6' (ε := ε) (by exact_mod_cast hε) hw'i hθ' hεθ).moebius
    hc2 hw0 hD r2).const_mul s
  convert b1.add b2 using 1
  -- the algebra
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hlog : log (-2 * π * I * w') = log (-2 * π * I * ((c : ℂ) ^ 2 * w)) - log (1 + α * w) := by
    have e : -2 * π * I * w' = -2 * π * I * ((c : ℂ) ^ 2 * w) / (1 + α * w) := by
      rw [hw']; push_cast; ring
    have h1 := (re_t hw'i).1
    rw [e] at h1 ⊢
    refine log_div_of_re (re_t ?_).1 hD h1
    rw [show (c : ℂ) ^ 2 * w = (((c : ℝ) ^ 2 : ℝ) : ℂ) * w by push_cast; ring, im_ofReal_mul]
    positivity
  have hds : dslope L 0 w = w⁻¹ * log (1 + α * w) := by
    rw [dslope_of_ne _ hw0, slope_def_field]; simp [hL]; ring
  have harg1 : -1 / w' = a / c - 1 / ((c : ℂ) ^ 2 * w) := by
    rw [hw']; push_cast; rw [hαC]; field_simp; ring
  have harg2 : (((s : ℤ) : ℂ) * (-(d / c) + w) + ((ε * d : ℤ) : ℂ)) / ((1 + α * w) / s) = w' := by
    rw [hw', div_div_eq_mul_div]; congr 1; push_cast
    have e2 : (s : ℂ) = ε * c := by rw [hcsC]; linear_combination (-(s : ℂ)) * hεC
    rw [e2]; field_simp
    linear_combination (c * w) * hεC
  have hci : ((c : ℂ) * w)⁻¹ = ε * ((s : ℂ) * w)⁻¹ := by
    rw [hcsC]; field_simp; linear_combination -hεC
  have hs2 : (s : ℂ) ^ 2 = (c : ℂ) ^ 2 := by
    rw [hcsC]; linear_combination (-(s : ℂ) ^ 2) * hεC
  simp only [hG]
  rw [hHe _ hz, hrow, harg2, hds, harg1, habs, type6Singular, type6Singular, hlog]
  have hw's : w' = (s : ℂ) ^ 2 * w / (1 + α * w) := by rw [hw', hs2]; push_cast; rfl
  generalize type6 w' = T
  generalize type6 (a / c - 1 / ((c : ℂ) ^ 2 * w)) = X
  generalize log (-2 * π * I * ((c : ℂ) ^ 2 * w)) = ℓ
  generalize log (1 + α * w) = ℓ'
  rw [hw's, hci, ← hs2]
  generalize 1 + (α : ℂ) * w = D at hD ⊢
  push_cast
  field_simp
  ring

end QOU.MassTheory.McSpiritRolenModularResurgence
