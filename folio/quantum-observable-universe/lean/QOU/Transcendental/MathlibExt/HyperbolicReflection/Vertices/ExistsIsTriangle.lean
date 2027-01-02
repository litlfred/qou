import QOU.Transcendental.MathlibExt.HyperbolicReflection.TrianglePoint.ExistsJoinedIn
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Vertices.Det3Sq

/-!
# The sides of a hyperbolic triangle with given angles

Archimedean step: T3 `exists_isTriangle`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane

/-- The angle `t` at `A` of the triangle `A, B, C`, by the law of cosines. -/
def LawOfCosines (A B C : ℍ) (t : ℝ) : Prop :=
  Real.cosh (dist B C) = Real.cosh (dist A B) * Real.cosh (dist A C) -
    Real.sinh (dist A B) * Real.sinh (dist A C) * Real.cos t

/-- The sides of a triangle with angles `t i` at the vertices `P i`. -/
theorem exists_isTriangle {P : Fin 3 → ℍ} {t : Fin 3 → ℝ} (hP : ∀ i, P (i + 1) ≠ P (i + 2))
    (ht : ∀ i, LawOfCosines (P i) (P (i + 1)) (P (i + 2)) (t i)) (hs : Real.sin (t 0) ≠ 0) :
    ∃ n : Fin 3 → Form, IsTriangle n P ∧ (∀ i, (n i).pair (n i) = 1) ∧
      ∀ i, (n (i + 1)).pair (n (i + 2)) = -Real.cos (t i) := by
  set D := det3 (P 0) (P 1) (P 2) with hD
  have hS : ∀ i, 0 < Real.sinh (dist (P (i + 1)) (P (i + 2))) := fun i =>
    Real.sinh_pos_iff.2 (dist_pos.2 (hP i))
  have hD0 : D ≠ 0 := by
    intro h0
    have h1 := det3_sq (P 1) (P 2) (P 0)
    have h2 := ht 0
    have h3 : 0 < Real.sinh (dist (P 2) (P 0)) := hS 1
    have h4 : 0 < Real.sinh (dist (P 0) (P 1)) := hS 2
    simp only [LawOfCosines, Fin.isValue, zero_add] at h2
    rw [det3_rotate, ← hD, h0, h2, dist_comm (P 0) (P 2)] at h1
    have h5 : Real.sinh (dist (P 2) (P 0)) ^ 2 * Real.sinh (dist (P 0) (P 1)) ^ 2 *
        Real.sin (t 0) ^ 2 = 0 := by
      rw [Real.sin_sq]; linear_combination -h1 / 4
    have := mul_pos (pow_pos h3 2) (pow_pos h4 2)
    exact hs (pow_eq_zero_iff two_ne_zero |>.1 ((mul_eq_zero.1 h5).resolve_left this.ne'))
  obtain ⟨e, he, heD⟩ : ∃ e : ℝ, e ^ 2 = 1 ∧ 0 < e * D := by
    rcases lt_or_gt_of_ne hD0 with h1 | h1
    · exact ⟨-1, by norm_num, by linarith⟩
    · exact ⟨1, by norm_num, by linarith⟩
  let r : Fin 3 → ℝ := fun i => e / Real.sinh (dist (P (i + 1)) (P (i + 2)))
  let N : Fin 3 → Form := fun i => cross (P (i + 1)) (P (i + 2))
  let n : Fin 3 → Form := fun i => ⟨r i * (N i).u, r i * (N i).v, r i * (N i).w⟩
  have hpair : ∀ i j, (n i).pair (n j) = r i * r j * (N i).pair (N j) := by
    intro i j; simp only [n, Form.pair]; ring
  have hwall : ∀ i j, wall (n i) (P j) = r i * det3 (P j) (P (i + 1)) (P (i + 2)) := by
    intro i j; rw [wall_eq]; simp only [n, N, det3]; ring
  have hrot : ∀ i, det3 (P i) (P (i + 1)) (P (i + 2)) = D := by
    intro i
    fin_cases i
    · rfl
    · exact det3_rotate _ _ _
    · exact (det3_rotate _ _ _).trans (det3_rotate _ _ _)
  refine ⟨n, ⟨?_, ?_⟩, ?_, ?_⟩
  · intro i j hij
    rw [hwall]
    have h3 : j = i + 1 ∨ j = i + 2 := by revert i j; decide
    rcases h3 with rfl | rfl <;> (simp only [det3, cross]; ring)
  · intro i
    rw [hwall, hrot]
    have := div_pos heD (hS i)
    simp only [r]
    rw [div_mul_eq_mul_div]; exact this
  · intro i
    rw [hpair, pair_cross_self]
    have := (hS i).ne'
    simp only [r]
    field_simp
    exact he
  · intro i
    have h4 : ∀ i : Fin 3,
        i + 1 + 1 = i + 2 ∧ i + 1 + 2 = i ∧ i + 2 + 1 = i ∧ i + 2 + 2 = i + 1 := by
      decide
    obtain ⟨a1, a2, a3, a4⟩ := h4 i
    have h5 := hS (i + 1)
    have h6 := hS (i + 2)
    have h7 := ht i
    rw [hpair]
    simp only [r, N, a1, a2, a3, a4] at h5 h6 ⊢
    rw [pair_cross]
    simp only [LawOfCosines, dist_comm (P i) (P (i + 2))] at h7
    rw [h7]
    field_simp
    linear_combination (-(Real.cos (t i)) * Real.sinh (dist (P (i + 2)) (P i)) *
      Real.sinh (dist (P i) (P (i + 1)))) * he

end MathlibExt.UpperHalfPlaneWall
