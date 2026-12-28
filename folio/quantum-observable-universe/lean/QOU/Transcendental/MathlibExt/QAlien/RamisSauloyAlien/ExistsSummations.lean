import QOU.Transcendental.MathlibExt.QAlien.RamisSauloyAlien.LSPure

/-!
# The `q`-alien derivations of Ramis and Sauloy: `exists_summations`

A step of `RamisSauloyAlien`.

Archimedean step: T1 exists_summations
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

/-- A family of summations `S A d`, as in the hypothesis of the theorem, exists. -/
theorem exists_summations {q : ℂ} (hq : 1 < ‖q‖) :
    ∃ S : ∀ A : QModule, ℂ → ℂ → A.E →L[ℂ] A.E,
      ∀ A d, d ≠ 0 → NonResonant q d A A → A.IsSummation q d (S A d) := by
  have h : ∀ (A : QModule) (d : ℂ), ∃ F : ℂ → A.E →L[ℂ] A.E,
      d ≠ 0 → NonResonant q d A A → A.IsSummation q d F := fun A d => by
    by_cases h : d ≠ 0 ∧ NonResonant q d A A
    · obtain ⟨F, hF⟩ := A.exists_isSummation hq h.1 h.2
      exact ⟨F, fun _ _ => hF⟩
    · exact ⟨0, fun h1 h2 => (h ⟨h1, h2⟩).elim⟩
  choose S hS using h
  exact ⟨S, hS⟩

end QModule

end MathlibExt.QAlien
