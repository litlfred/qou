import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.SummableNormRpow

/-!
# `G₄` and `G₆` in theta nullvalues: `isLattice_per`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `isLattice_per`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

theorem isLattice_per {τ : ℂ} (h : 0 < τ.im) : IsLattice (per τ) where
  inj := by
    refine (injective_iff_map_eq_zero _).2 fun v hv => ?_
    rw [per_apply] at hv
    have h1 := congrArg Complex.im hv
    simp only [add_im, mul_im, intCast_re, intCast_im, zero_mul, add_zero, zero_im,
      mul_eq_zero, h.ne', or_false, Int.cast_eq_zero] at h1
    rw [h1] at hv
    funext i
    fin_cases i
    · exact h1
    · simpa using hv
  summable := by
    obtain ⟨C, hC⟩ := norm_per_inv_le |τ.re| h
    refine .of_nonneg_of_le (fun _ => by positivity) (fun v => ?_)
      ((summable_norm_rpow le_rfl).mul_left (C ^ 3))
    simpa using hC τ le_rfl le_rfl 3 v
  cover := by
    refine ⟨‖τ‖ + 1, fun z => ⟨![⌊z.im / τ.im⌋, ⌊(z - ⌊z.im / τ.im⌋ * τ).re⌋], ?_⟩⟩
    rw [per_pair]
    set m := ⌊z.im / τ.im⌋
    set w := z - m * τ with hw
    have e : z - (m * τ + ⌊w.re⌋) = (Int.fract (z.im / τ.im) * τ.im : ℝ) * I +
        (Int.fract w.re : ℝ) := by
      have e1 : w.im = Int.fract (z.im / τ.im) * τ.im := by
        rw [Int.fract, sub_mul, div_mul_cancel₀ _ h.ne', hw]; simp [m]
      rw [← e1, ← Int.self_sub_floor, ofReal_sub]
      apply Complex.ext
      · simp only [sub_re, add_re, mul_re, intCast_re, intCast_im, ofReal_re, ofReal_im, I_re,
          I_im, hw]
        ring
      · simp [hw]
    rw [e]
    refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg
        (mul_nonneg (Int.fract_nonneg _) h.le)]
      exact (mul_le_of_le_one_left h.le (Int.fract_lt_one _).le).trans
        ((le_abs_self _).trans (abs_im_le_norm τ))
    · rw [norm_real, Real.norm_of_nonneg (Int.fract_nonneg _)]
      exact (Int.fract_lt_one _).le

end

end MathlibExt.ModularInvariantOrbits
