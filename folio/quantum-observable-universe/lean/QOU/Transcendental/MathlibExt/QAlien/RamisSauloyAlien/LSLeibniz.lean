import QOU.Transcendental.MathlibExt.QAlien.RamisSauloyAlien.LSFunctorial

/-!
# The `q`-alien derivations of Ramis and Sauloy: `LS_leibniz`

A step of `RamisSauloyAlien`.

Archimedean step: T1 LS_leibniz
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

/-- For nonresonant directions `d` the operators `LS_{d,a}` satisfy the Leibniz rule. -/
theorem LS_leibniz {b : A.E →ₗ[ℂ] B.E →ₗ[ℂ] C.E} (hb : IsTensor A B C b)
    (h0 : NonResonant q c₀ A A) (h0' : NonResonant q c₀ B B) (h0'' : NonResonant q c₀ C C) {d : ℂ}
    (hd : d ≠ 0) (hod : OffSpiral q d a) (h1 : NonResonant q d A A) (h1' : NonResonant q d B B)
    (h1'' : NonResonant q d C C) (x : A.E) (y : B.E) :
    LS S c₀ a C d (b x y) = b (LS S c₀ a A d x) y + b x (LS S c₀ a B d y) := by
  obtain ⟨Θ, h⟩ := exists_isTheta hq
  have uA := (hS A c₀ hc₀ h0).unipotent a
  have uB := (hS B c₀ hc₀ h0').unipotent a
  have uC := (hS C c₀ hc₀ h0'').unipotent a
  exact logOp_tensor hb (stokes_up uA ((hS A d hd h1).unipotent a))
    (stokes_up uB ((hS B d hd h1').unipotent a)) (stokes_up uC ((hS C d hd h1'').unipotent a))
    (stokes_tensor hb uA uB uC
      (summation_tensor hb h hc₀ h0'' (hS A c₀ hc₀ h0) (hS B c₀ hc₀ h0') (hS C c₀ hc₀ h0'') ha ho)
      (summation_tensor hb h hd h1'' (hS A d hd h1) (hS B d hd h1') (hS C d hd h1'') ha hod)) x y

end Local

end QModule

end MathlibExt.QAlien
