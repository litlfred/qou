import QOU.Transcendental.MassTheory.OrthoschemeWedgePair.WedgeFstPos

/-!
# `OrthoschemeWedgePair`, step 8 of 13: `wedge_eq_union`

Split from `QOU.Transcendental.MassTheory.OrthoschemeWedgePair` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeWedgePair.lean`.

Archimedean step: T3 wedge_eq_union
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The wedge splits, exactly, by the sign of `y`.**

    wedge  =  orthoBase  ∪  (reflY ⁻¹' orthoBase)  ∪  spine

Not an a.e. statement: this is a genuine partition of the open wedge into its
upper half, its lower half, and the spine between them. -/
theorem wedge_eq_union {R ψ : ℝ} (hψ0 : 0 < ψ) (hψ : ψ < π / 2) :
    wedge R ψ = orthoBase R ψ ∪ (reflY ⁻¹' orthoBase R ψ) ∪ wedgeSpine R ψ := by
  have htan : 0 < Real.tan ψ := Real.tan_pos_of_pos_of_lt_pi_div_two hψ0 hψ
  ext w
  constructor
  · intro hw
    have hx : 0 < w.1 := wedge_fst_pos hψ0 hψ hw
    obtain ⟨hxlt, habs⟩ := hw
    rcases lt_trichotomy w.2 0 with hy | hy | hy
    · -- lower half
      refine Or.inl (Or.inr ?_)
      rw [Set.mem_preimage, reflY_apply]
      refine ⟨hx, hxlt, by simpa using hy, ?_⟩
      show -w.2 < w.1 * Real.tan ψ
      rwa [abs_of_neg hy] at habs
    · -- the spine
      exact Or.inr ⟨Set.mem_Ioo.mpr ⟨hx, hxlt⟩, hy⟩
    · -- upper half
      refine Or.inl (Or.inl ⟨hx, hxlt, hy, ?_⟩)
      rwa [abs_of_pos hy] at habs
  · rintro ((⟨hx, hxlt, hy, hylt⟩ | hlow) | ⟨hspine, hy0⟩)
    · exact ⟨hxlt, by rwa [abs_of_pos hy]⟩
    · rw [Set.mem_preimage, reflY_apply] at hlow
      obtain ⟨hx, hxlt, hy, hylt⟩ := hlow
      refine ⟨hxlt, ?_⟩
      have hy' : w.2 < 0 := by simpa using hy
      rwa [abs_of_neg hy']
    · obtain ⟨hx, hxlt⟩ := Set.mem_Ioo.mp hspine
      have : w.2 = 0 := hy0
      refine ⟨hxlt, ?_⟩
      rw [this, abs_zero]
      positivity

end QOU.Archimedean.HyperbolicVolume
