/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.EllipticUniformization.DiscNeZero
import QOU.Transcendental.MathlibExt.EllipticUniformization.JInvFormula
import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Homothety.EisSmul

/-!
# Eisenstein sums depend only on the lattice

Archimedean step: T3 `eis_eq_of_range`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli

namespace MathlibExt.ModularInvariantOrbits

theorem eis_eq_of_range {G G' : Type*} [AddCommGroup G] [AddCommGroup G'] {ω : G →+ ℂ} {ω' :
    G' →+ ℂ}
    (h : Function.Injective ω) (h' : Function.Injective ω') (hr : Set.range ω = Set.range ω') (k :
        ℕ) :
    ∑' g, ((ω g) ^ k)⁻¹ = ∑' g, ((ω' g) ^ k)⁻¹ := by
  let c : Set.range ω ≃ Set.range ω' := Equiv.subtypeEquivRight fun x => by rw [hr]
  let e : G ≃ G' := (Equiv.ofInjective ω h).trans
    (c.trans (Equiv.ofInjective ω' h').symm)
  have he : ∀ g, ω' (e g) = ω g := fun g => by
    have h1 := (Equiv.ofInjective ω' h').apply_symm_apply
        (c (Equiv.ofInjective ω h g))
    exact congrArg Subtype.val h1
  rw [← e.tsum_eq]
  exact tsum_congr fun g => by rw [he]

end MathlibExt.ModularInvariantOrbits
