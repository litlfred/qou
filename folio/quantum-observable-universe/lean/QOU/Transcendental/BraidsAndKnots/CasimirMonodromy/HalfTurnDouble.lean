import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirModule
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.GenFundOfSmul

/-!
# A map that doubles the residues halves the coupling

`halfTurnEnd_double`: if `L Ω_ab = 2 Ω'_ab L` for `a ≠ b`, then `L` carries the half-turn transport
for `Ω` with coupling `κ/2` to that for `Ω'` with coupling `κ`.

Archimedean step: T3 `halfTurnEnd_double`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

theorem halfTurnEnd_double {m : ℕ} {V W : Type*} [AddCommGroup V] [Module ℂ V]
    [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    {Ω : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} {Ω' : Fin (m + 1) → Fin (m + 1) →
        Module.End ℂ W}
    (hΩ : General.FourT Ω) (hΩ' : General.FourT Ω') {L : V →ₗ[ℂ] W}
    (hL : ∀ a b, a ≠ b → L ∘ₗ Ω a b = ((2 : ℂ) • Ω' a b) ∘ₗ L) (κ : ℂ) (j : Fin m) :
    L ∘ₗ halfTurnEnd hΩ (κ / 2) j = halfTurnEnd hΩ' κ j ∘ₗ L := by
  have h4 : General.FourT fun a b => (2 : ℂ) • Ω' a b :=
    ⟨fun a b => congrArg _ (hΩ'.symm a b), fun a b c d h1 h2 h3 h5 =>
      ((hΩ'.disj a b c d h1 h2 h3 h5).smul_left _).smul_right _, fun a b c h1 h2 h3 => by
        have := ((hΩ'.tri a b c h1 h2 h3).smul_left (2 : ℂ)).smul_right (2 : ℂ)
        rwa [smul_add] at this⟩
  have h1 : halfTurnEnd h4 (κ / 2) j = halfTurnEnd hΩ' κ j := by
    refine (genFundOf_smul (c := 2) (fun _ _ _ => rfl) hΩ' h4 (κ / 2) j).trans ?_
    rw [mul_div_cancel₀ κ two_ne_zero]; rfl
  rw [← h1]
  exact genFundOf_mem_fin (LinearMap.intertwined L) hΩ h4 hL (κ / 2) j

end KZHolonomy
