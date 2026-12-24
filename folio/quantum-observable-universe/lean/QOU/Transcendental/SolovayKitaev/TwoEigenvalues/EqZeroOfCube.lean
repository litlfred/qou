import QOU.Transcendental.SolovayKitaev.TangentLimit
import HeckeTemperleyLieb.PathTowerCorners
import Mathlib.Analysis.CStarAlgebra.Classes

/-!
# eq zero of cube

An element with `d ^ 3 = d` and norm below one is zero.

One step of `TwoEigenvalues.lean`.

Archimedean step: T3 `eq_zero_of_cube`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [CStarAlgebra 𝓡] [Nontrivial 𝓡]

omit [Nontrivial 𝓡] in
/-- An element with `d ^ 3 = d` and norm below one is zero. -/
theorem eq_zero_of_cube {d : 𝓡} (h : d * d * d = d) (hd : ‖d‖ < 1) : d = 0 := by
  by_contra hne
  have h0 : 0 < ‖d‖ := norm_pos_iff.2 hne
  have h1 : ‖d‖ ≤ ‖d‖ * ‖d‖ * ‖d‖ := by
    calc ‖d‖ = ‖d * d * d‖ := by rw [h]
      _ ≤ _ := (norm_mul_le _ _).trans (mul_le_mul_of_nonneg_right (norm_mul_le _ _) h0.le)
  nlinarith [mul_pos h0 h0, mul_lt_mul_of_pos_left hd h0]

end QOU.InformationTheory
