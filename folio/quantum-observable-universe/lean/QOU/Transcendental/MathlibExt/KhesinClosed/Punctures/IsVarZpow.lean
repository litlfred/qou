import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap
import Mathlib.Analysis.Complex.Convex
import Mathlib.Analysis.Convex.Contractible
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# The winding number on a disc with finitely many punctures: `IsVar.zpow`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 IsVar.zpow
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

lemma IsVar.zpow {f : ℝ → Circle} {s t w : ℝ} (h : IsVar f s t w) (n : ℤ) :
    IsVar (fun u => f u ^ n) s t (n * w) := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  refine ⟨fun u => n * θ u, continuousOn_const.mul h1, fun u hu => ?_, by ring⟩
  beta_reduce
  refine Circle.ext ?_
  rw [h2 u hu, show ((Circle.exp (θ u) ^ n : Circle) : ℂ) = (Circle.exp (θ u) : ℂ) ^ n from
    map_zpow Circle.coeHom _ n, Circle.coe_exp, Circle.coe_exp, ← Complex.exp_int_mul]
  congr 1; push_cast; ring

end MathlibExt.KhesinClosed
