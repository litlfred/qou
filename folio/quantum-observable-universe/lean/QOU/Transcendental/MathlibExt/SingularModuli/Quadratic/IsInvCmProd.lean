import QOU.Transcendental.MathlibExt.SingularModuli.Quadratic.IsInvEqOfCls

/-!
# The modular invariant at quadratic points: `IsInv.cmProd`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsInv.cmProd`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Polynomial MathlibExt.IntegralMobius
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {n : ℤ} {f : ℂ → ℂ}

/-- The product of `f(τ) - f(M τ)` over the classes `M` of transformations of determinant `n`. -/
def cmProd (f : ℂ → ℂ) (n : ℤ) [Fintype (IntMob.Cls n)] (τ : ℂ) : ℂ :=
  ∏ q : IntMob.Cls n, (f τ - f (mob q.out τ))

/-- The product is again an invariant function. -/
theorem IsInv.cmProd (hf : IsInv f) (hn : 0 < n) [Fintype (IntMob.Cls n)] :
    IsInv (cmProd f n) := by
  have key : ∀ (γ : IntMob 1) (τ : ℂ), 0 < τ.im →
      SingularModuli.cmProd f n (mob γ τ) = SingularModuli.cmProd f n τ := fun γ τ h => by
    obtain ⟨-, h1, h2⟩ := differentiableAt_mob one_pos γ h
    rw [SingularModuli.cmProd, SingularModuli.cmProd,
      ← Equiv.prod_comp (IntMob.clsEquiv γ) fun q : IntMob.Cls n => f τ - f (mob q.out τ)]
    refine Finset.prod_congr rfl fun q _ => ?_
    have e : (⟦(IntMob.clsEquiv γ q).out⟧ : IntMob.Cls n) = ⟦IntMob.rmul q.out γ⟧ := by
      rw [Quotient.out_eq]
      exact congrArg (IntMob.clsMap γ) q.out_eq.symm
    rw [hf.mob_eq γ τ h, hf.eq_of_cls hn e h,
      ((differentiableAt_mob hn _ h).2.2 _).1
        (((h2 _).2 rfl).rmul (((differentiableAt_mob hn q.out h1).2.2 _).2 rfl))]
  refine ⟨fun τ h => DifferentiableAt.fun_finset_prod fun q _ => ?_, fun τ h => ?_, fun τ h => ?_⟩
  · obtain ⟨h1, h2, -⟩ := differentiableAt_mob hn q.out h
    exact (hf.diff τ h).sub ((hf.diff _ h2).comp τ h1)
  · rw [← key (IntMob.transl 1) τ h]; congr 1; simp [mob, IntMob.transl]
  · rw [← key IntMob.flip τ h]; congr 1; simp [mob, IntMob.flip, div_neg, neg_div]

end

end MathlibExt.SingularModuli
