import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CoeffNatural
import MathlibExt.FormalExtension

/-!
# The coefficients of the formal Casimir monodromy in a basis

`casimirCoeff_coord`: the coefficients in the coordinates of a basis are those of the module in these coordinates.

Archimedean step: T3 `casimirCoeff_coord`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.BraidsAndKnots.CasimirFlatness GenericSolution

variable {m : ℕ}

theorem casimirCoeff_coord {V ι : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [Fintype ι] [DecidableEq ι] (b : Module.Basis ι ℂ V)
    {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} (hx : GLRelations x) (hx' : GLRelations fun a c => coordV b (x a c)) (j : Fin m) (n : ℕ) :
    casimirCoeff hx' j n = coordV b (casimirCoeff hx j n) := by
  have hb : ∀ (T : Module.End ℂ V) v, coordV b T (b.equivFun v) = b.equivFun (T v) := fun T v => by
    change b.equivFun (T (b.equivFun.symm (b.equivFun v))) = _
    rw [LinearEquiv.symm_apply_apply]
  have h1 := casimirCoeff_natural hx hx' (L := b.equivFun.toLinearMap) (fun a c _ => LinearMap.ext fun v => (hb _ v).symm) j n
  refine LinearMap.ext fun w => ?_
  have h2 := LinearMap.congr_fun h1 (b.equivFun.symm w)
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply] at h2
  exact h2.symm

end KZHolonomy
