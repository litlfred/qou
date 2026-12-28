import QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm.CrossIntegralFive

/-!
# The ideal volume integral is a multiple of the Bloch–Wigner function

The volume integral of an ideal tetrahedron depends only on the cross-ratio of its vertices. As a function
of the cross-ratio it is continuous, satisfies the five-term relation and changes sign under complex
conjugation, so it is a constant multiple of the Bloch–Wigner function.

Archimedean step: T3 `MathlibExt.GeneralLinear.exists_crossIntegral_eq`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

open QOU.Archimedean

/-- **The integral over an ideal simplex is a multiple of the Bloch–Wigner function of the cross-ratio.** -/
theorem exists_crossIntegral_eq : ∃ c : ℝ, ∀ z : ℂ, z ≠ 0 → z ≠ 1 → crossIntegral z = c * FiveTermProof.blochD z :=
  blochSuslinRigidity_blochD.uniqueness crossIntegral continuousOn_crossIntegral ⟨fun _ => crossIntegral_inv, crossIntegral_conj⟩ crossIntegral_five

end MathlibExt.GeneralLinear
