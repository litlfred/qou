import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.DegreeExpPath
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.DegreeStdPathExpPath
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.MulStdPathMem
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Structure

/-!
# The end of a lift determines the degrees of the loop: `end_class_ui`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `end_class_ui`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The end class in one direction, for paths over the constant map `i`. -/
lemma end_class_ui {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {j : Fin 3} {q : Fin 3 → ℤ} (hs : SphMap (stdMap j) q) {y : pathGroup fun _ => ui} {n : ℤ}
    (h0 : ∀ x, y.1 (0, x) = 1) (h1 : ∀ x, (y.1 (1, x) : ℍ[ℝ]) = rotIQ (2 * π * (n * x j))) (b : Fin 3 → ℤ) (hu : UMap (expMap b (conjLoop y.1 fun _ => ui))) :
    D (expMap b (conjLoop y.1 fun _ => ui)) = -n * (2 * ∑ i, b i * q i) := by
  have cd := isCommDeg_pathGroup hD (f := fun _ => ui) fun _ => isUI_ui
  have d := (cd.dcomm_mul_left y (stdUPath j ^ n) (expPath b)).symm.trans (cd.dcomm_mem_left (mul_stdPath_mem h0 h1) (expPath b))
  have z := cd.dcomm_zpow_left (stdUPath j) (expPath b) n
  have e2 := degree_expPath hD y b hu
  have e3 := degree_stdPath_expPath hD hs b
  rw [← e2, ← e3, neg_mul, eq_neg_iff_add_eq_zero, ← smul_eq_mul, ← z]
  exact d

end QOU.TripleLinking
