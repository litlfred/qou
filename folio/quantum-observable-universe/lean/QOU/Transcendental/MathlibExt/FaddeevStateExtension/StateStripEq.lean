import QOU.Transcendental.MathlibExt.FaddeevStateExtension.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateExtension.AnalyticAtStateStrip

/-!
# `FaddeevStateExtension`, step 4 of 8: `stateStrip_eq`

One archimedean step per module; the overview is in `FaddeevStateExtension.lean`.

Archimedean step: T2 stateStrip_eq
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

/-- The value does not depend on the line. -/
theorem stateStrip_eq {h h' : ℝ} {b ζ : ℂ} (hb : 0 < b.re) (ha : Admissible h b ζ)
    (ha' : Admissible h' b ζ) : stateStrip h b ζ = stateStrip h' b ζ := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have hQ : (b + b⁻¹).re = b.re + b⁻¹.re := add_re _ _
  let S : Set ℂ := {ζ | |ζ.re| < (b + b⁻¹).re / 2 - max h h'}
  have hS : IsPreconnected S := by
    have : S = re ⁻¹' Ioo (-((b + b⁻¹).re / 2 - max h h')) ((b + b⁻¹).re / 2 - max h h') := by
      ext z; simp only [S, mem_setOf_eq, mem_preimage, mem_Ioo, abs_lt]
    rw [this]
    exact ((convex_Ioo _ _).linear_preimage reLm).isPreconnected
  have m1 := le_max_left h h'
  have m2 := le_max_right h h'
  have m0 : max h h' < 0 := max_lt ha.1 ha'.1
  have adm : ∀ k, Admissible k b ζ → k ≤ max h h' →
      AnalyticOnNhd ℂ (stateStrip k b) S := fun k hk hk' z hz =>
    AnalyticAt.comp' (g := fun p : ℂ × ℂ => stateStrip k p.2 p.1) (f := fun z => (z, b))
      (analyticAt_stateStrip hb ⟨hk.1, hk.2.1, hk.2.2.1, by
        have : |z.re| < _ := hz
        linarith⟩) (analyticAt_id.prod analyticAt_const)
  have h0 : (0 : ℂ) ∈ S := show |(0 : ℂ).re| < _ by rw [zero_re, abs_zero]; linarith
  have hζ : ζ ∈ S := show |ζ.re| < _ by
    rcases max_choice h h' with e | e <;> rw [e]
    exacts [ha.2.2.2, ha'.2.2.2]
  refine (adm h ha m1).eqOn_of_preconnected_of_eventuallyEq (adm h' ha' m2) hS h0 ?_ hζ
  have hm : 0 < min b.re b⁻¹.re := lt_min hb hbi
  have n1 := min_le_left b.re b⁻¹.re
  have n2 := min_le_right b.re b⁻¹.re
  have c0 : ContinuousAt (fun z : ℂ => |z.re|) 0 := by fun_prop
  filter_upwards [c0.eventually (gt_mem_nhds (by
    rw [zero_re, abs_zero]; linarith : |(0 : ℂ).re| < (b + b⁻¹).re / 2 - min b.re b⁻¹.re / 2))]
    with z hz
  have k : ∀ k, Admissible k b ζ → stateStrip k b z = lineState (min b.re b⁻¹.re / 2) b z :=
    fun k hk => by
      have := lineState_sub hb hk.1 (half_pos hm) hk.2.1 hk.2.2.1 (by linarith) (by linarith) hz
      unfold stateStrip
      linear_combination -this
  rw [k h ha, k h' ha']

end Complex.Faddeev
