import QOU.Transcendental.MathlibExt.CuspNbhds
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem

/-!
# The horoballs of a cusped hyperbolic manifold are cusp neighbourhoods

Archimedean step: T3 CuspSystem.cuspNbhds
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics MathlibExt.CuspChains

/-- **The horoballs of the cusps are cusp neighbourhoods.** -/
theorem CuspSystem.cuspNbhds {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2} {pt : S → Option ℂ}
    {κ : S → ℝ} (h : CuspSystem φ pt κ) : CuspNbhds Γ fun c => {y | horo (cuspVec pt κ c) y < 0} where
  isOpen c := isOpen_lt (LipschitzWith.of_le_add fun y y' => h.toHoro.1.lip c y y').continuous continuous_const
  smul_mem γ {c y} hy := (h.toHoro.1.inv γ c y).trans_lt hy
  eq_of_mem {c c' y} := h.disj c c' y
  thick := by
    obtain ⟨A, hA, hAt⟩ := h.thick
    exact ⟨A, hA, fun y hy => hAt y fun c => not_lt.1 (hy c)⟩

end QOU.HyperbolicVolume
