import QOU.Transcendental.MathlibExt.QAlien.RamisSauloyAlien.LSLeibniz

/-!
# The `q`-alien derivations of Ramis and Sauloy: `LS_pure`

A step of `RamisSauloyAlien`.

Archimedean step: T1 LS_pure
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

/-- On a pure module the operators `LS_{d,a}` vanish. -/
theorem LS_pure (hU : ∀ z, A.U z = 0) (h0 : NonResonant q c₀ A A) {d : ℂ} (hd : d ≠ 0)
    (hod : OffSpiral q d a) (h1 : NonResonant q d A A) : LS S c₀ a A d = 0 := by
  obtain ⟨Θ, h⟩ := exists_isTheta hq
  rw [LS, (hS A c₀ hc₀ h0).unique h hc₀ h0 (isSummation_one q c₀ hU) ha ho,
    (hS A d hd h1).unique h hd h1 (isSummation_one q d hU) ha hod, stokes,
    Ring.inverse_one, one_mul, logOp_one]

end Local

end QModule

end MathlibExt.QAlien
