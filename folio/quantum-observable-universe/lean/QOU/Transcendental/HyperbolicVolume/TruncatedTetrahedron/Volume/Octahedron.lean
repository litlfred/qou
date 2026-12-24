import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.ExpNegOne
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.SurfaceCollapse
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.TriEq
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.TriLeft
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.TriSubTri
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.TriSwap
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.TriSwapPrime
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.TrianglesOne
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.VertOne
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.ZptOne

/-!
# The regular ideal octahedron

When all dihedral angles are zero the truncated tetrahedron is the regular ideal octahedron. Its
volume is found by cutting it into four ideal tetrahedra around an axis, each with the shape `i`.

The other steps are in the modules of `Octahedron/`, one theorem in each.

Archimedean step: T3 twoVol_zero
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochGroupComplex

/-- **Twice the volume of the regular ideal octahedron.** -/
theorem twoVol_zero : twoVol (fun _ => 0) = 8 * blochD I := by
  have h : IsAngles fun _ => 0 := ⟨fun _ => le_refl _, fun _ => by simp [Real.pi_pos]⟩
  have h1 : cosv (fun _ => 0) = fun _ => 1 := by funext e; simp [cosv]
  have h2 := twoVol_eq h
  rw [h1, triangles_one] at h2
  have h3 : Signs (fun _ : Fin 6 => (1 : ℝ)) := by rw [← h1]; exact signs_cos h
  have h4 : (0 : ℝ) ≤ twoVol fun _ => 0 := mul_nonneg two_pos.le ENNReal.toReal_nonneg
  rcases eq_or_eq_neg_of_sq_eq_sq _ 1 ((orient_sq h3).trans (one_pow 2).symm) with h5 | h5
  · rw [h2, h5, one_mul]
  · rw [h2, h5] at h4
    linarith [blochD_I_pos]

end QOU.HyperbolicVolume.TruncatedTetrahedron
