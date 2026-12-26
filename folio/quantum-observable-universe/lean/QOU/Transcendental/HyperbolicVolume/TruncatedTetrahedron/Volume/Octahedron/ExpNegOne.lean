import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSchlaefli
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.TriangleTerm
import QOU.Transcendental.MassTheory.BlochGroupComplex.BlochDFiveTermSolution
import QOU.Transcendental.MassTheory.BlochRigidity.Reflection
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# The regular ideal octahedron: `expNeg_one`

A step of `Octahedron.lean`.

Archimedean step: T3 expNeg_one
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochGroupComplex

theorem expNeg_one {i j : Fin 4} (hij : i ≠ j) : expNeg (fun _ => 1) i j = 1 := by
  have h : Signs fun _ : Fin 6 => (1 : ℝ) := by
    have := signs_cos (α := fun _ => 0) ⟨fun _ => le_refl _, fun _ => by simp [Real.pi_pos]⟩
    simpa using this
  have h1 := coshL_sq_sub_one h.diag h.det hij
  rw [one_pow, sub_self, mul_zero, zero_div] at h1
  obtain ⟨s0, -, s2⟩ := expNeg_eq h hij
  have h2 := one_le_coshL h hij
  have h3 : coshL (fun _ => 1) i j = 1 := by nlinarith
  rw [h3] at s2
  nlinarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
