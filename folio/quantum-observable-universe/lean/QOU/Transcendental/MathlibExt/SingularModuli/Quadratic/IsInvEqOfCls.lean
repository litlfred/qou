import QOU.Transcendental.MathlibExt.SingularModuli.Quadratic.IsInvMobEq

/-!
# The modular invariant at quadratic points: `IsInv.eq_of_cls`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsInv.eq_of_cls`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Polynomial MathlibExt.IntegralMobius
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {n : ℤ} {f : ℂ → ℂ}

/-- The value of an invariant function at `M τ` depends only on the class of `M`. -/
theorem IsInv.eq_of_cls (hf : IsInv f) (hn : 0 < n) {M N : IntMob n}
    (e : (⟦M⟧ : IntMob.Cls n) = ⟦N⟧) {τ : ℂ} (h : 0 < τ.im) : f (mob M τ) = f (mob N τ) := by
  obtain ⟨γ, rfl⟩ := Quotient.exact e
  obtain ⟨-, h1, h2⟩ := differentiableAt_mob hn M h
  obtain ⟨-, -, h3⟩ := differentiableAt_mob one_pos γ h1
  rw [((differentiableAt_mob hn _ h).2.2 _).1 (((h2 _).2 rfl).lmul ((h3 _).2 rfl)),
    hf.mob_eq γ _ h1]

end

end MathlibExt.SingularModuli
