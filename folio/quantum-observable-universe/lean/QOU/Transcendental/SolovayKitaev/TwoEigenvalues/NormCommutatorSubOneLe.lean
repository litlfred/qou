import QOU.Transcendental.SolovayKitaev.TwoEigenvalues.NormCommutatorProjectionLe

/-!
# norm commutator sub one le

The commutator with `u` contracts the distance to scalars by the factor `|d - c|`.

One step of `TwoEigenvalues.lean`.

Archimedean step: T3 `norm_commutator_sub_one_le`
-/

namespace QOU.InformationTheory

open Filter Topology
open scoped commutatorElement

variable {𝓡 : Type*} [CStarAlgebra 𝓡] [Nontrivial 𝓡]

section Pair

variable {P : 𝓡} (hP : P * P = P) (hs : star P = P) {c d : ℂ} (hcd : c ≠ d) {u : unitary 𝓡}
  (hu : (u : 𝓡) = c • 1 + (d - c) • P)

include hP hs hu in
/-- The commutator with `u` contracts the distance to scalars by the factor `|d - c|`. -/
theorem norm_commutator_sub_one_le (y : unitary 𝓡) (μ : ℂ) :
    ‖((⁅y, u⁆ : unitary 𝓡) : 𝓡) - 1‖ ≤ ‖d - c‖ * ‖(y : 𝓡) - μ • 1‖ := by
  have h6 : u * y * (y⁻¹ * u⁻¹) = 1 := by simp [mul_assoc]
  have h5 : (⁅y, u⁆ : unitary 𝓡) = y * u * (y⁻¹ * u⁻¹) := by
    simp [commutatorElement_def, mul_assoc]
  have h7 : (u : 𝓡) * (y : 𝓡) * ((y⁻¹ * u⁻¹ : unitary 𝓡) : 𝓡) = 1 :=
    congrArg (fun z : unitary 𝓡 => (z : 𝓡)) h6
  have e : ((⁅y, u⁆ : unitary 𝓡) : 𝓡) - 1 =
      (d - c) • ((y : 𝓡) * P - P * y) * ((y⁻¹ * u⁻¹ : unitary 𝓡) : 𝓡) := by
    have e2 : (d - c) • ((y : 𝓡) * P - P * y) = (y : 𝓡) * u - u * y := by
      rw [hu]; simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]; module
    rw [e2, sub_mul, h7, h5]; rfl
  rw [e]
  calc _ ≤ ‖(d - c) • ((y : 𝓡) * P - P * y)‖ * 1 :=
        (norm_mul_le _ _).trans_eq (by rw [CStarRing.norm_coe_unitary])
    _ ≤ _ := by rw [mul_one, norm_smul]; gcongr; exact norm_commutator_projection_le hP hs _ μ

end Pair

end QOU.InformationTheory
