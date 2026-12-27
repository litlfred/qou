import QOU.Transcendental.MathlibExt.QAlien.RamisSauloyAlien.IsSummationOne

/-!
# The `q`-alien derivations of Ramis and Sauloy: `LS_functorial`

A step of `RamisSauloyAlien`.

Archimedean step: T1 LS_functorial
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

section Local

variable {q : ℂ} (hq : 1 < ‖q‖) {S : ∀ A : QModule, ℂ → ℂ → A.E →L[ℂ] A.E}
  (hS : ∀ A d, d ≠ 0 → NonResonant q d A A → A.IsSummation q d (S A d)) {a c₀ : ℂ} (ha : a ≠ 0)
  (hc₀ : c₀ ≠ 0) (ho : OffSpiral q c₀ a) {A B C : QModule}

include hq hS ha hc₀ ho

/-- For nonresonant directions `d` the operators `LS_{d,a}` commute with morphisms. -/
theorem LS_functorial (h0 : NonResonant q c₀ A A) (h0' : NonResonant q c₀ B B)
    (h0'' : NonResonant q c₀ A B) {f : ℂ → A.E →L[ℂ] B.E} (hf : IsMorphism q A B f) {d : ℂ}
    (hd : d ≠ 0) (hod : OffSpiral q d a) (h1 : NonResonant q d A A) (h1' : NonResonant q d B B)
    (h1'' : NonResonant q d A B) :
    (LS S c₀ a B d).comp (fibre a f) = (fibre a f).comp (LS S c₀ a A d) := by
  obtain ⟨Θ, h⟩ := exists_isTheta hq
  have uA := (hS A c₀ hc₀ h0).unipotent a
  have uB := (hS B c₀ hc₀ h0').unipotent a
  exact logOp_intertwine (stokes_up uA ((hS A d hd h1).unipotent a))
    (stokes_up uB ((hS B d hd h1').unipotent a)) (stokes_intertwine uA uB
      (summation_functorial hq h hc₀ h0'' hf (hS A c₀ hc₀ h0) (hS B c₀ hc₀ h0') ha ho)
      (summation_functorial hq h hd h1'' hf (hS A d hd h1) (hS B d hd h1') ha hod))

end Local

end QModule

end MathlibExt.QAlien
