import QOU.Transcendental.SolovayKitaev.TwoEigenvalues.EqOfCommuteOfNormLt

/-!
# norm two smul sub one le

The reflection `2 P - 1` of a projection is a contraction.

One step of `TwoEigenvalues.lean`.

Archimedean step: T3 `norm_two_smul_sub_one_le`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [CStarAlgebra 𝓡] [Nontrivial 𝓡]

/-- The reflection `2 P - 1` of a projection is a contraction. -/
theorem norm_two_smul_sub_one_le {P : 𝓡} (hP : P * P = P) (hs : star P = P) :
    ‖(2 : ℂ) • P - 1‖ ≤ 1 := by
  have h : ((2 : ℂ) • P - 1) * ((2 : ℂ) • P - 1) = 1 := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, hP, one_mul, mul_one]
    module
  have hst : star ((2 : ℂ) • P - 1) = (2 : ℂ) • P - 1 := by
    rw [star_sub, star_smul, hs, star_one]; simp
  exact (CStarRing.norm_of_mem_unitary (unitary.mem_iff.2 ⟨by rw [hst, h], by rw [hst, h]⟩)).le

end QOU.InformationTheory
