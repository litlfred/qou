import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirModule
import BraidKnotOctonion.RowsComparison

/-!
# The Casimir monodromy commutes with maps of modules

`casimir_natural`: a linear map that commutes with the simple raising and lowering operators of `𝔤𝔩_{m+1}` commutes with the monodromy of the Casimir connection.

Archimedean step: T3 `casimir_natural`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QOU.BraidsAndKnots.CasimirFlatness

theorem casimir_natural {m : ℕ} {V W : Type*} [AddCommGroup V] [Module ℂ V] [Module.Finite ℂ V] [AddCommGroup W] [Module ℂ W] [Module.Finite ℂ W]
    {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} {y : Fin (m + 1) → Fin (m + 1) → Module.End ℂ W} (hx : GLRelations x) (hy : GLRelations y)
    {f : V →ₗ[ℂ] W} (hE : ∀ (i : Fin m) v, f (x i.castSucc i.succ v) = y i.castSucc i.succ (f v))
    (hF : ∀ (i : Fin m) v, f (x i.succ i.castSucc v) = y i.succ i.castSucc (f v)) (κ : ℂ) (j : Fin m) (v : V) :
    f ((casimirRep hx κ (σ j) : Module.End ℂ V) v) = (casimirRep hy κ (σ j) : Module.End ℂ W) (f v) :=
  LinearMap.congr_fun (casimirRep_intertwine hx hy (offdiag_of_simple hx hy hE hF) κ j) v

end KZHolonomy
