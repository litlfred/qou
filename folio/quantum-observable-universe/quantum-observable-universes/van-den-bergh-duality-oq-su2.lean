import CompactQuantumMetrics.OqSU2Dualizing
import MathlibExt.QuantumKoszul.VanDenBergh

/-!
# Van den Bergh duality for `O_q(SU(2))`

LaTeX label: `thm:van-den-bergh-duality-oq-su2`
-/

set_option autoImplicit false

open TensorProduct MulOpposite CategoryTheory Abelian Limits MathlibExt.RigidDual MathlibExt.QuantumKoszul

namespace QOU.QuantumObservableUniverses

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

universe u

/-- **Van den Bergh duality for `A = O_q(SU(2))`**, over a commutative ring `R` and for a unit `q`. Let `ν` be the
automorphism `α ↦ q² α`, `β ↦ β`, `γ ↦ γ`, `δ ↦ q⁻² δ`, and let `Q` be the functor `N ↦ N / ⟨u n - n ν (u)⟩` on
`A`-bimodules (`twistedQuotient`).

1. `Q` is right exact and `Q (N) = Ext³ (A, N)`.
2. For `i + j = 3`, the `j`-th left derived functor of `Q` is `Extⁱ (A, -)`, naturally in the bimodule.
3. The left derived functors of `Q` vanish above degree `3`. -/
theorem vanDenBergh_oqSU2 (R : Type u) [CommRing R] (q : Rˣ)
    [HasExt.{u} (ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ))] :
    (PreservesFiniteColimits (twistedQuotient (R := R) (nuAlgEquiv q)) ∧
      Nonempty (twistedQuotient (R := R) (nuAlgEquiv q) ≅
        extFunctorObj (ModuleCat.of (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ) (Env R (OqSU2 R q) (OqSU2 R q))) 3)) ∧
    (∀ i j : ℕ, i + j = 3 →
      ∃ e : ∀ N : ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ),
          ((twistedQuotient (R := R) (nuAlgEquiv q)).leftDerived j).obj N ≃+
            Ext (ModuleCat.of (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ) (Env R (OqSU2 R q) (OqSU2 R q))) N i,
        ∀ (N N' : ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ)) (f : N ⟶ N') (x : _),
          e N' (((twistedQuotient (R := R) (nuAlgEquiv q)).leftDerived j).map f x) =
            (e N x).comp (Ext.mk₀ f) (add_zero i)) ∧
    ∀ (j : ℕ), 3 < j → ∀ (N : ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ))
      (x : ((twistedQuotient (R := R) (nuAlgEquiv q)).leftDerived j).obj N), x = 0 := by
  have h := env_resolved (R := R) q
  have t := twisting (R := R) q
  have hl := env_leftRegular (R := R) q
  let e := twistedQuotientIso h t (isCoAntipode q)
  refine ⟨⟨?_, ⟨e⟩⟩, vanDenBergh h t (isCoAntipode q) hl, leftDerived_twistedQuotient_eq_zero h t (isCoAntipode q) hl⟩
  haveI := top_rightExact (h.dualityAt hl)
  exact preservesFiniteColimits_of_natIso e.symm

end QOU.QuantumObservableUniverses
