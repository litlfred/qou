import QOU.Transcendental.MathlibExt.FaddeevStateExtension.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateExtension.ContinuousAtStripWidth
import QOU.Transcendental.MathlibExt.FaddeevStateExtension.StateWideAnalyticAt
import QOU.Transcendental.MathlibExt.FaddeevStateExtension.StateWideStep

/-!
# The state integral as an analytic function of `(ζ, b)` for `Re b > 0`

-- Ref: [garoufalidis-wheeler-modular] §5.5.

The state integral, defined on a strip in `ζ`, extends to an analytic function on
`ℂ × {Re b > 0}`.

*Why.* The value does not depend on the line `Re w = h`, so the strips for all admissible `h` give one
function on `|Re ζ| < Re Q / 2 + min(Re b, Re b⁻¹)`. For `|b|² < 2` the difference equation with step
`b` widens this strip to all `ζ`, and for `|b|² > 1/2` the one with step `b⁻¹` does. For a fixed `b`
both results are entire and agree on the strip, so they agree everywhere.

Archimedean step: T1 exists_state_extension
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

/-- **The state integral extends to an analytic function of `(ζ, b)`, `Re b > 0`.** -/
theorem exists_state_extension : ∃ G : ℂ → ℂ → ℂ,
    (∀ ζ b, 0 < b.re → AnalyticAt ℂ (fun p : ℂ × ℂ => G p.1 p.2) (ζ, b)) ∧
      ∀ ζ b, 0 < b.re → |ζ.re| < stripWidth b → G ζ b = stateWide ζ b := by
  have inv_pos' : ∀ b : ℂ, 0 < b.re → b ≠ 0 ∧ 0 < b⁻¹.re := fun b hb => by
    have hb0 : b ≠ 0 := by rintro rfl; simp at hb
    exact ⟨hb0, by rw [inv_re]; have := normSq_pos.2 hb0; positivity⟩
  have ho : IsOpen {b : ℂ | 0 < b.re} := isOpen_lt continuous_const continuous_re
  have good : ∀ (B : Set ℂ) (β : ℂ → ℂ), (∀ b ∈ B, 0 < b.re) → (∀ b ∈ B, β b = b ∨ β b = b⁻¹) →
      (∀ b ∈ B, (β b).re < 2 * min b.re b⁻¹.re) → StripRecursion.Good B β
        (fun ζ b => 2 - exp (-(2 * Real.pi * I * ζ * β b))) stripWidth stateWide := by
    intro B β h1 h2 h3
    refine ⟨fun b hb => continuousAt_stripWidth (inv_pos' b (h1 b hb)).1, fun b hb => ?_,
      fun ζ b hb hζ => stateWide_analyticAt (h1 b hb) hζ,
      fun ζ b hb hζ => stateWide_step (h1 b hb) (h2 b hb) (h3 b hb) hζ⟩
    have := h3 b hb
    have := inv_pos' b (h1 b hb)
    have := h1 b hb
    have hQ : (b + b⁻¹).re = b.re + b⁻¹.re := add_re _ _
    unfold stripWidth
    have m1 := min_le_left b.re b⁻¹.re
    have m2 := min_le_right b.re b⁻¹.re
    linarith
  have ex : ∀ (B : Set ℂ) (β : ℂ → ℂ), IsOpen B → (∀ b ∈ B, AnalyticAt ℂ β b) →
      (∀ b ∈ B, 0 < b.re) → (∀ b ∈ B, β b = b ∨ β b = b⁻¹) →
      (∀ b ∈ B, (β b).re < 2 * min b.re b⁻¹.re) → ∃ G : ℂ → ℂ → ℂ,
        (∀ ζ, ∀ b ∈ B, AnalyticAt ℂ (fun p : ℂ × ℂ => G p.1 p.2) (ζ, b)) ∧
        ∀ ζ, ∀ b ∈ B, |ζ.re| < stripWidth b → G ζ b = stateWide ζ b := by
    intro B β hB hβ h1 h2 h3
    refine StripRecursion.exists_extension hB hβ (fun b hb => ?_) (fun ζ b hb => ?_)
      (good B β h1 h2 h3)
    · rcases h2 b hb with h | h <;> rw [h]
      exacts [h1 b hb, (inv_pos' b (h1 b hb)).2]
    · have : AnalyticAt ℂ (fun p : ℂ × ℂ => β p.2) (ζ, b) :=
        AnalyticAt.comp' (g := β) (f := fun p : ℂ × ℂ => p.2) (hβ b hb) analyticAt_snd
      exact analyticAt_const.sub (((analyticAt_const.mul analyticAt_fst).mul this).neg.cexp)
  have re_inv : ∀ b : ℂ, b⁻¹.re * normSq b = b.re := fun b => by
    rcases eq_or_ne b 0 with rfl | hb
    · simp
    · rw [inv_re, div_mul_cancel₀ _ (normSq_pos.2 hb).ne']
  obtain ⟨G₁, a1, e1⟩ := ex ({b : ℂ | 0 < b.re} ∩ {b | normSq b < 2}) id
    (ho.inter (isOpen_lt continuous_normSq continuous_const)) (fun b _ => analyticAt_id)
    (fun b hb => hb.1) (fun b _ => Or.inl rfl) (fun b hb => by
      have h1 : 0 < b.re := hb.1
      have h2 : normSq b < 2 := hb.2
      have h3 := re_inv b
      have h4 := (inv_pos' b h1).2
      show b.re < _
      rcases min_choice b.re b⁻¹.re with e | e <;> rw [e]
      · linarith
      · nlinarith)
  obtain ⟨G₂, a2, e2⟩ := ex ({b : ℂ | 0 < b.re} ∩ {b | 1 / 2 < normSq b}) (fun b => b⁻¹)
    (ho.inter (isOpen_lt continuous_const continuous_normSq))
    (fun b hb => analyticAt_inv (inv_pos' b hb.1).1)
    (fun b hb => hb.1) (fun b _ => Or.inr rfl) (fun b hb => by
      have h1 : 0 < b.re := hb.1
      have h2 : 1 / 2 < normSq b := hb.2
      have h3 := re_inv b
      have h4 := (inv_pos' b h1).2
      show b⁻¹.re < _
      rcases min_choice b.re b⁻¹.re with e | e <;> rw [e]
      · nlinarith
      · linarith)
  have agree : ∀ ζ b, 0 < b.re → normSq b < 2 → 1 / 2 < normSq b → G₁ ζ b = G₂ ζ b := by
    intro ζ b hb h1 h2
    have c1 : AnalyticOnNhd ℂ (fun ζ => G₁ ζ b) univ := fun z _ =>
      AnalyticAt.comp' (g := fun p : ℂ × ℂ => G₁ p.1 p.2) (f := fun z => (z, b))
        (a1 z b ⟨hb, h1⟩) (analyticAt_id.prod analyticAt_const)
    have c2 : AnalyticOnNhd ℂ (fun ζ => G₂ ζ b) univ := fun z _ =>
      AnalyticAt.comp' (g := fun p : ℂ × ℂ => G₂ p.1 p.2) (f := fun z => (z, b))
        (a2 z b ⟨hb, h2⟩) (analyticAt_id.prod analyticAt_const)
    refine c1.eqOn_of_preconnected_of_eventuallyEq c2 isPreconnected_univ (mem_univ 0) ?_
      (mem_univ ζ)
    have c0 : ContinuousAt (fun z : ℂ => |z.re|) 0 := by fun_prop
    have hw : |(0 : ℂ).re| < stripWidth b := by
      have := (inv_pos' b hb).2
      have hQ : (b + b⁻¹).re = b.re + b⁻¹.re := add_re _ _
      have hm : 0 < min b.re b⁻¹.re := lt_min hb this
      rw [zero_re, abs_zero]; unfold stripWidth; linarith
    filter_upwards [c0.eventually (gt_mem_nhds hw)] with z hz
    rw [e1 z b ⟨hb, h1⟩ hz, e2 z b ⟨hb, h2⟩ hz]
  refine ⟨fun ζ b => if normSq b ≤ 1 then G₁ ζ b else G₂ ζ b, fun ζ b hb => ?_,
    fun ζ b hb hζ => ?_⟩
  · have cn : ContinuousAt (fun p : ℂ × ℂ => normSq p.2) (ζ, b) :=
      continuous_normSq.continuousAt.comp continuousAt_snd
    have cr : ContinuousAt (fun p : ℂ × ℂ => p.2.re) (ζ, b) := by fun_prop
    rcases lt_or_ge (normSq b) 2 with h1 | h1
    · refine (a1 ζ b ⟨hb, h1⟩).congr ?_
      filter_upwards [cn.eventually (gt_mem_nhds h1), cr.eventually (lt_mem_nhds hb)] with p h2 h3
      split_ifs with h4
      · rfl
      · exact agree _ _ h3 h2 (by linarith [not_le.1 h4])
    · refine (a2 ζ b ⟨hb, show 1 / 2 < normSq b by linarith⟩).congr ?_
      filter_upwards [cn.eventually (lt_mem_nhds (by linarith : 1 < normSq b))] with p h2
      rw [if_neg (not_le.2 h2)]
  · dsimp only
    split_ifs with h4
    · exact e1 ζ b ⟨hb, show normSq b < 2 by linarith⟩ hζ
    · exact e2 ζ b ⟨hb, show 1 / 2 < normSq b by linarith [not_le.1 h4]⟩ hζ

end Complex.Faddeev
