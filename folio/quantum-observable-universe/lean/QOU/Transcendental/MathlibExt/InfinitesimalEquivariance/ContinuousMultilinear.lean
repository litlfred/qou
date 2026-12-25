import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.NormedSpace.HahnBanach.Extension
import MathlibExt.MultilinearValues
import QOU.Transcendental.MathlibExt.SmoothVectors

/-!
# Equivariance under a one-parameter group implies equivariance under its generator, step 1 of 2: `continuous_multilinear`

The overview is in `QOU.Transcendental.MathlibExt.InfinitesimalEquivariance`.

Archimedean step: T3 `SmoothVectors.continuous_multilinear`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} {E : Submodule ℝ A} [FiniteDimensional ℝ E] {n : ℕ}

omit [CompleteSpace A] in
/-- A multilinear map on a finite-dimensional space is continuous. -/
theorem continuous_multilinear (θ : MultilinearMap ℝ (fun _ : Fin n => E) H) : Continuous θ := by
  let b := Module.finBasis ℝ E
  rw [← MultilinearValues.ext_values b θ]
  refine (continuous_finset_sum Finset.univ fun (x : Fin n → Fin (Module.finrank ℝ E)) _ =>
    (continuous_finset_prod Finset.univ
      fun i _ => ((LinearMap.continuous_of_finiteDimensional (b.coord (x i))).comp
        (continuous_apply i))).smul (continuous_const (y := θ fun i => b (x i)))).congr fun v => ?_
  exact (MultilinearValues.ext_apply b _ v).symm

end MathlibExt.SmoothVectors
