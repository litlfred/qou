import QOU.Transcendental.MathlibExt.KhesinClosed.Det3Map
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField
import QOU.Transcendental.MathlibExt.KhesinClosed.DiscCrossings
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace

/-!
# Charts onto `ℝ³`, and their orientation: `alternating_eq_det`

One step towards `chartDensity_ne_zero`; see `SmoothChart.lean`.

Archimedean step: T2 alternating_eq_det
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

/-- `ℝ³` with the maximum norm. -/
abbrev R3 := Fin 3 → ℝ

/-- An alternating form on the image of `ℝ³` is a multiple of the determinant. -/
lemma alternating_eq_det {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (f : V [⋀^Fin 3]→L[ℝ] ℝ) (L : R3 →L[ℝ] V) (p q v : R3) :
    f ![L p, L q, L v] = det3 p q v *
      f ![L (Pi.single 0 1), L (Pi.single 1 1), L (Pi.single 2 1)] := by
  have h1 := (f.toAlternatingMap.compLinearMap (L : R3 →ₗ[ℝ] V)).eq_smul_basis_det
    (Pi.basisFun ℝ (Fin 3))
  have h2 := congrArg (fun g => g ![p, q, v]) h1
  have e1 : ∀ a b c : R3, (fun i => L (![a, b, c] i)) = ![L a, L b, L c] := fun a b c => by
    funext i; fin_cases i <;> rfl
  have e2 : (fun i => (Pi.basisFun ℝ (Fin 3)) i) =
      ![Pi.single 0 1, Pi.single 1 1, Pi.single 2 1] := by
    funext i; fin_cases i <;> simp
  change f (fun i => L (![p, q, v] i)) =
    f (fun i => L ((Pi.basisFun ℝ (Fin 3)) i)) * (Pi.basisFun ℝ (Fin 3)).det ![p, q, v] at h2
  rw [e1, ← det3_eq_basis_det] at h2
  have e3 : (fun i => L ((Pi.basisFun ℝ (Fin 3)) i)) =
      ![L (Pi.single 0 1), L (Pi.single 1 1), L (Pi.single 2 1)] := by
    funext i; fin_cases i <;> simp
  rw [h2, e3, mul_comm]
  rfl

end MathlibExt.KhesinClosed
