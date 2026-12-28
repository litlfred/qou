/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.EllipticUniformization.DiscNeZero
import QOU.Transcendental.MathlibExt.EllipticUniformization.JInvFormula
import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Homothety.EisSmul

/-!
# The value of `j` depends only on the lattice

If the numbers `mα + nβ`, with `Im(α/β) > 0`, are a multiple of the lattice of `τ`, then
`j(α/β) = j(τ)`.

**Why.** The Eisenstein sums are sums over the points of the lattice, and `j` is a quotient of them
of weight zero.

Archimedean step: T3 `jInv_eq_of_range`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli

namespace MathlibExt.ModularInvariantOrbits

theorem eis_eq_of_range {G G' : Type*} [AddCommGroup G] [AddCommGroup G'] {ω : G →+ ℂ} {ω' :
    G' →+ ℂ}
    (h : Function.Injective ω) (h' : Function.Injective ω') (hr : Set.range ω = Set.range ω') (k :
        ℕ) :
    eis ω k = eis ω' k := by
  let e : G ≃ G' := (Equiv.ofInjective ω h).trans
    ((Equiv.setCongr hr).trans (Equiv.ofInjective ω' h').symm)
  have he : ∀ g, ω' (e g) = ω g := fun g => by
    have h1 := (Equiv.ofInjective ω' h').apply_symm_apply
        (Equiv.setCongr hr (Equiv.ofInjective ω h g))
    exact congrArg Subtype.val h1
  rw [eis, eis, ← e.tsum_eq]
  exact tsum_congr fun g => by rw [he]

theorem jInv_eq_of_range {τ α β l : ℂ} (hτ : 0 < τ.im) (hl : l ≠ 0) (hβ : β ≠ 0) (h : 0 <
    (α / β).im)
    (hr : ∀ z, z ∈ ((AddMonoidHom.mulLeft l).comp (per τ)).range ↔ ∃ m n : ℤ, z = m * α + n * β) :
    jInv (α / β) = jInv τ := by
  have inj : ∀ {c t : ℂ}, c ≠ 0 → 0 < t.im →
      Function.Injective ((AddMonoidHom.mulLeft c).comp (per t)) := fun hc ht _ _ e =>
    (isLattice_per ht).inj (mul_left_cancel₀ hc e)
  have h1 : Set.range ((AddMonoidHom.mulLeft β).comp (per (α / β))) =
      Set.range ((AddMonoidHom.mulLeft l).comp (per τ)) := by
    ext z
    refine Iff.trans ?_ (hr z).symm
    constructor
    · rintro ⟨v, rfl⟩
      refine ⟨v 0, v 1, ?_⟩
      show β * (v 0 * (α / β) + v 1) = _
      field_simp
    · rintro ⟨m, n, rfl⟩
      refine ⟨![m, n], ?_⟩
      show β * (m * (α / β) + n) = _
      field_simp
  have h4 := eis_eq_of_range (inj hβ h) (inj hl hτ) h1 4
  have h6 := eis_eq_of_range (inj hβ h) (inj hl hτ) h1 6
  rw [eis_smul, eis_smul] at h4 h6
  have d := (isLattice_per h).disc_ne_zero
  have e := jInv_mul_disc h
  have e' := jInv_mul_disc hτ
  set u := eis (per (α / β)) 4
  set v := eis (per (α / β)) 6
  set u' := eis (per τ) 4
  set v' := eis (per τ) 6
  have g4 : u' = (l / β) ^ 4 * u := by field_simp at h4 ⊢; linear_combination -h4
  have g6 : v' = (l / β) ^ 6 * v := by field_simp at h6 ⊢; linear_combination -h6
  rw [g4, g6] at e'
  have hc : (l / β) ^ 12 ≠ 0 := pow_ne_zero _ (div_ne_zero hl hβ)
  refine mul_right_cancel₀ (mul_ne_zero hc d) ?_
  linear_combination (l / β) ^ 12 * e - e'

end MathlibExt.ModularInvariantOrbits
