import QOU.Transcendental.MassTheory.ConeAngleIdentityReal.ConeAngleAddSumExteriorDihedralMul

/-
  Archimedean wrapper of `QOU.MassTheory.ConeAngleIdentity`: the Euclidean
  vertex star, whose flat relation uses the straight angle `π` as a real
  angle measure (the `exp` label of the half-turn root of unity, owner ruling
  2026-11-27).  Same namespace; original names kept.

The earlier steps of this file are a chain of modules under `ConeAngleIdentityReal/`, one
archimedean step each (issue #12834).

Archimedean step: T1 offset_is_load_bearing
-/

namespace QOU.Archimedean

open Finset

open scoped BigOperators

variable {ι : Type*} (V : VertexStar ι)
/-- A concrete instance showing the `π`-offset is load-bearing: with a `π/2`
offset the complementary sum is `π`, not `2·π`, so the identity is falsifiable. -/
theorem offset_is_load_bearing :
    let corners : Finset (Fin 2) := Finset.univ
    let interiorAngle : Fin 2 → ℝ := fun _ => Real.pi / 2
    let exteriorBad : Fin 2 → ℝ := fun _ => Real.pi / 2 - Real.pi / 2
    let coneAngle : ℝ := ∑ i ∈ corners, interiorAngle i
    coneAngle + ∑ i ∈ corners, exteriorBad i ≠ corners.card • Real.pi := by
  intro corners interiorAngle exteriorBad coneAngle
  show (∑ i ∈ corners, interiorAngle i) + ∑ i ∈ corners, exteriorBad i
      ≠ corners.card • Real.pi
  have hcorners : corners = (Finset.univ : Finset (Fin 2)) := rfl
  simp only [hcorners, exteriorBad, interiorAngle, sub_self, Finset.sum_const_zero,
    add_zero, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  -- Goal: (↑2) * (π/2) ≠ (↑2) * π, i.e. π ≠ 2π, false only because π ≠ 0.
  intro h
  push_cast at h
  -- h : 2 * (π/2) = 2 * π  ⟹  π = 0, contradicting `Real.pi_ne_zero`.
  exact Real.pi_ne_zero (by linarith)

end QOU.Archimedean
