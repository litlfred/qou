import QOU.Transcendental.MassTheory.BlochWignerPositive.SinAddSubSin

/-!
# `BlochWignerPositive`, step 5 of 9: `lob_add_sub_pos`

Split from `QOU.Transcendental.MassTheory.BlochWignerPositive` so that each module carries one archimedean step
(per-theorem strangler, bean qou-tnz8). The overview is in the root file, which holds
the three regulator statements and imports this chain. Names and namespaces are unchanged.

Archimedean step: T3 lob_add_sub_pos
-/

namespace QOU.Archimedean.BlochWignerPositive

open Real QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof
open QOU.Archimedean.NahmBlochBridge QOU.Archimedean.LeptonBundleNahm QOU.Archimedean.NeumannZagierBloch
open QOU.Archimedean.NahmRegulator QOU.Archimedean.LeptonBundleRegulator

noncomputable section

/-- **The Lobachevsky sum is positive.** For `0 < β < π` and `0 < α < π − β`,
`Λ(α) + Λ(β) − Λ(α + β) > 0`. -/
theorem lob_add_sub_pos {α β : ℝ} (hβ0 : 0 < β) (hβπ : β < π) (hα0 : 0 < α)
    (hα : α < π - β) : 0 < Lob α + Lob β - Lob (α + β) := by
  set φ : ℝ → ℝ := fun x => Lob x + Lob β - Lob (x + β) with hφ
  set m : ℝ := (π - β) / 2 with hm
  have hcont : Continuous φ :=
    ((continuous_Lob.add continuous_const).sub (continuous_Lob.comp (continuous_id.add
      continuous_const)))
  have hsinb : 0 < Real.sin (β / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hderiv : ∀ x, 0 < x → x < π - β →
      HasDerivAt φ (-Real.log (2 * Real.sin x) + Real.log (2 * Real.sin (x + β))) x := by
    intro x hx0 hx
    have h1 := hasDerivAt_Lob hx0 (by linarith)
    have h2 := (hasDerivAt_Lob (t := x + β) (by linarith) (by linarith)).comp x
      ((hasDerivAt_id x).add_const β)
    have := (h1.add_const (Lob β)).sub h2
    convert this using 1
    all_goals try (funext w; rfl)
    simp
  have hsx : ∀ x, 0 < x → x < π - β → 0 < Real.sin x ∧ 0 < Real.sin (x + β) := fun x hx0 hx =>
    ⟨Real.sin_pos_of_pos_of_lt_pi hx0 (by linarith),
      Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)⟩
  have hinc : StrictMonoOn φ (Set.Icc 0 m) := by
    refine strictMonoOn_of_deriv_pos (convex_Icc 0 m) hcont.continuousOn ?_
    intro x hx
    rw [interior_Icc] at hx
    obtain ⟨hx0, hxm⟩ := hx
    rw [(hderiv x hx0 (by linarith)).deriv]
    obtain ⟨s1, s2⟩ := hsx x hx0 (by linarith)
    have hc : 0 < Real.cos (x + β / 2) :=
      Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
    have hlt : Real.sin x < Real.sin (x + β) := by
      have := sin_add_sub_sin x β; nlinarith [mul_pos hsinb hc]
    have := Real.log_lt_log (by linarith) (by linarith : 2 * Real.sin x < 2 * Real.sin (x + β))
    linarith
  have hdec : StrictAntiOn φ (Set.Icc m (π - β)) := by
    refine strictAntiOn_of_deriv_neg (convex_Icc m (π - β)) hcont.continuousOn ?_
    intro x hx
    rw [interior_Icc] at hx
    obtain ⟨hxm, hx⟩ := hx
    rw [(hderiv x (by linarith) hx).deriv]
    obtain ⟨s1, s2⟩ := hsx x (by linarith) hx
    have hc : Real.cos (x + β / 2) < 0 :=
      Real.cos_neg_of_pi_div_two_lt_of_lt (by linarith) (by linarith)
    have hlt : Real.sin (x + β) < Real.sin x := by
      have := sin_add_sub_sin x β; nlinarith [mul_pos hsinb (neg_pos.2 hc)]
    have := Real.log_lt_log (by linarith) (by linarith : 2 * Real.sin (x + β) < 2 * Real.sin x)
    linarith
  have hφ0 : φ 0 = 0 := by simp [hφ]
  have hφe : φ (π - β) = 0 := by
    simp only [hφ, show π - β + β = π by ring, Lob_pi, Lob_pi_sub]; ring
  show 0 < φ α
  rcases le_or_gt α m with h | h
  · have := hinc ⟨le_refl 0, by linarith⟩ ⟨hα0.le, h⟩ hα0
    linarith
  · have := hdec ⟨h.le, hα.le⟩ ⟨by linarith, le_refl _⟩ hα
    linarith

end

end QOU.Archimedean.BlochWignerPositive
