import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.CoordAPos
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.Defs

/-!
# A tetrahedron with given angles: `Bf_face`

A step of `Frame.lean`.

Archimedean step: T3 Bf_face
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem Bf_face (h : ∀ i, gcof x i i < 0) (hD : gdet x < 0) (h2 : 0 < x 2 + x 3 * x 4)
    (i j : Fin 4) : Bf (face x i) (face x j) = mat x (-1) i j := by
  have hA := (coordA_pos h h2).ne'
  have hAA : coordA x ^ 2 - 2 * (x 2 + x 3 * x 4) * coordA x + (1 - x 3 ^ 2) * (1 - x 4 ^ 2) = 0 := by
    have h3 : √(-gcof x 3 3) ^ 2 = -(1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2) :=
      Real.sq_sqrt (neg_pos.2 (h 3)).le
    unfold coordA
    linear_combination h3
  have hN : vnorm x 3 ^ 2 = gcof x 3 3 * gdet x :=
    Real.sq_sqrt (mul_nonneg_of_nonpos_of_nonpos (h 3).le hD.le)
  have hC := (h 3).ne
  have s0 := sum_gcof_mul x 3 0
  have s1 := sum_gcof_mul x 3 1
  have s2 := sum_gcof_mul x 3 2
  have s3 := sum_gcof_mul x 3 3
  rw [Fin.sum_univ_four] at s0 s1 s2 s3
  rw [if_neg (by decide)] at s0 s1 s2
  rw [if_pos rfl] at s3
  have r0 : gcof x 3 0 * -1 + gcof x 3 1 * x 3 + gcof x 3 2 * x 4 + gcof x 3 3 * x 5 = 0 := s0
  have r1 : gcof x 3 0 * x 3 + gcof x 3 1 * -1 + gcof x 3 2 * x 2 + gcof x 3 3 * x 1 = 0 := s1
  have r2 : gcof x 3 0 * x 4 + gcof x 3 1 * x 2 + gcof x 3 2 * -1 + gcof x 3 3 * x 0 = 0 := s2
  have r3 : gcof x 3 0 * x 5 + gcof x 3 1 * x 1 + gcof x 3 2 * x 0 + gcof x 3 3 * -1 = -gdet x := s3
  have b00 : Bf (face x 0) (face x 0) = -1 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have b01 : Bf (face x 0) (face x 1) = x 3 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have b02 : Bf (face x 0) (face x 2) = x 4 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have b11 : Bf (face x 1) (face x 1) = -1 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have b12 : Bf (face x 1) (face x 2) = x 2 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; field_simp; linear_combination hAA
  have b22 : Bf (face x 2) (face x 2) = -1 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; field_simp; ring
  have e3 : ∀ Y, Bf (face x 3) Y = (gcof x 3 3)⁻¹ * (vnorm x 3 * Bf (vec 0 0 0 1) Y -
      gcof x 3 0 * Bf (face x 0) Y - gcof x 3 1 * Bf (face x 1) Y - gcof x 3 2 * Bf (face x 2) Y) := by
    intro Y
    show Bf ((gcof x 3 3)⁻¹ • _) Y = _
    rw [Bf_smul_left, Bf_add_left, Bf_add_left, Bf_add_left, Bf_smul_left, Bf_smul_left,
      Bf_smul_left, Bf_smul_left]
    show _ = (gcof x 3 3)⁻¹ * (_ - _ * Bf (face₃ x 0) Y - _ * Bf (face₃ x 1) Y - _ * Bf (face₃ x 2) Y)
    ring
  have v0 : Bf (vec 0 0 0 1) (face x 0) = 0 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have v1 : Bf (vec 0 0 0 1) (face x 1) = 0 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have v2 : Bf (vec 0 0 0 1) (face x 2) = 0 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have v3 : Bf (vec 0 0 0 1) (face x 3) = -((gcof x 3 3)⁻¹ * vnorm x 3) := by
    rw [Bf_comm, e3, Bf_comm (face x 0), Bf_comm (face x 1), Bf_comm (face x 2), v0, v1, v2, Bf_vec]
    ring
  have b30 : Bf (face x 3) (face x 0) = x 5 := by
    rw [e3, v0, b00, Bf_comm (face x 1), Bf_comm (face x 2), b01, b02, inv_mul_eq_iff_eq_mul₀ hC]
    linear_combination -r0
  have b31 : Bf (face x 3) (face x 1) = x 1 := by
    rw [e3, v1, b01, b11, Bf_comm (face x 2), b12, inv_mul_eq_iff_eq_mul₀ hC]
    linear_combination -r1
  have b32 : Bf (face x 3) (face x 2) = x 0 := by
    rw [e3, v2, b02, b12, b22, inv_mul_eq_iff_eq_mul₀ hC]
    linear_combination -r2
  have b33 : Bf (face x 3) (face x 3) = -1 := by
    rw [e3, v3, Bf_comm (face x 0), Bf_comm (face x 1), Bf_comm (face x 2), b30, b31, b32,
      inv_mul_eq_iff_eq_mul₀ hC]
    have : vnorm x 3 * -((gcof x 3 3)⁻¹ * vnorm x 3) = -gdet x := by
      field_simp; linear_combination -hN
    rw [this]
    linear_combination -r3
  fin_cases i <;> fin_cases j
  · exact b00
  · exact b01
  · exact b02
  · exact (Bf_comm _ _).trans b30
  · exact (Bf_comm _ _).trans b01
  · exact b11
  · exact b12
  · exact (Bf_comm _ _).trans b31
  · exact (Bf_comm _ _).trans b02
  · exact (Bf_comm _ _).trans b12
  · exact b22
  · exact (Bf_comm _ _).trans b32
  · exact b30
  · exact b31
  · exact b32
  · exact b33

end QOU.HyperbolicVolume.TruncatedTetrahedron
