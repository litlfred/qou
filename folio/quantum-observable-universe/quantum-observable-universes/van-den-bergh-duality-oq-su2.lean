import CompactQuantumMetrics.OqSU2Dualizing
import MathlibExt.QuantumKoszul.Hochschild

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
automorphism `α ↦ q² α`, `β ↦ β`, `γ ↦ γ`, `δ ↦ q⁻² δ`, and let `N^ν` be the bimodule `N` with the right action
`n · u = n ν (u)` (`twistBimodule`). `H_j (A, -)` is Hochschild homology (`hochschild`).

1. For `i + j = 3`, `Extⁱ (A, N) = H_j (A, N^ν)`, naturally in the bimodule `N`.
2. `H_j (A, N) = 0` for `j > 3` and every bimodule `N`. -/
theorem vanDenBergh_oqSU2 (R : Type u) [CommRing R] (q : Rˣ)
    [HasExt.{u} (ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ))] :
    (∀ i j : ℕ, i + j = 3 →
      ∃ e : ∀ N : ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ),
          (hochschild R (OqSU2 R q) j).obj ((twistBimodule (nuAlgEquiv q)).obj N) ≃+
            Ext (ModuleCat.of (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ) (Env R (OqSU2 R q) (OqSU2 R q))) N i,
        ∀ (N N' : ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ)) (f : N ⟶ N') (x : _),
          e N' ((hochschild R (OqSU2 R q) j).map ((twistBimodule (nuAlgEquiv q)).map f) x) =
            (e N x).comp (Ext.mk₀ f) (add_zero i)) ∧
    ∀ (j : ℕ), 3 < j → ∀ (N : ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ)) (x : (hochschild R (OqSU2 R q) j).obj N),
      x = 0 :=
  ⟨hochschild_duality (env_resolved q) (twisting q) (isCoAntipode q) (env_leftRegular q),
    hochschild_eq_zero (env_resolved q) (twisting q) (isCoAntipode q) (env_leftRegular q)⟩

end QOU.QuantumObservableUniverses
