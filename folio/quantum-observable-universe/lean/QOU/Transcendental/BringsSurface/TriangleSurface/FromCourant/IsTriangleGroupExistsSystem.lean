import QOU.Transcendental.BringsSurface.TriangleSurface.Courant
import QOU.Transcendental.MathlibExt.HyperbolicReflection.EvenPart.ExistsCompact
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Touch.JoinedInOfTouch
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Vertices.ExistsIsTriangle
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleArea.HypAreaTriangleLe
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Rotation.RotationEq
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Components.ComponentEq
import MathlibExt.CoxeterChamber.TwoInvolutions

/-!
# Fortier Bourque–Petri, Lemma 9.2, from Courant's theorem

Archimedean step: T3 `IsTriangleGroup.exists_system`
-/

set_option autoImplicit false

namespace QOU.BringsSurface.TriangleSurface

open UpperHalfPlane MathlibExt.UpperHalfPlaneWall MathlibExt.CoxeterChamber
open scoped MatrixGroups

/-- The Coxeter diagram of a triangle with angles `π/p`, `π/q`, `π/r`. The sides `i ≠ j` meet at
the vertex opposite to the third side, which has the number `-(i + j)` modulo `3`. -/
def triangleMatrix (p q r : ℕ) (hp : 2 ≤ p) (hq : 2 ≤ q) (hr : 2 ≤ r) :
    CoxeterMatrix (Fin 3) where
  M i j := if i = j then 1 else ![p, q, r] (-(i + j))
  isSymm := by ext i j; fin_cases i <;> fin_cases j <;> rfl
  diagonal i := by fin_cases i <;> rfl
  off_diagonal i j hij := by
    fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;> omega

/-- The geometry of a triangle group: the sides of its triangle, their reflections, and the
relation of the group to them. -/
theorem IsTriangleGroup.exists_system {p q r : ℕ} (hp : 2 ≤ p) (hq : 2 ≤ q) (hr : 2 ≤ r)
    {Γ : Subgroup SL(2, ℝ)} (hΓ : IsTriangleGroup p q r Γ) :
    ∃ (P : Fin 3 → ℍ) (n : Fin 3 → Form) (_ : IsTriangle n P)
      (h : IsWallSystem (triangleMatrix p q r hp hq hr) n), IsEvenPart h Γ 0 := by
  obtain ⟨A, B, C, x, y, z, hAB, hBC, hCA, hA, hB, hC, hx, hy, hz, rfl⟩ := hΓ
  have hpi := Real.pi_pos
  have hsin : Real.sin (Real.pi / p) ≠ 0 := by
    obtain ⟨h1, h2⟩ := angle_bounds hp
    exact (Real.sin_pos_of_pos_of_lt_pi h1 h2).ne'
  obtain ⟨n, hn, hself, hang⟩ := exists_isTriangle (P := ![A, B, C])
    (t := ![Real.pi / p, Real.pi / q, Real.pi / r])
    (by intro i; fin_cases i <;> simpa) (by intro i; fin_cases i <;> assumption) hsin
  have a0 : (n 1).pair (n 2) = -Real.cos (Real.pi / p) := hang 0
  have a1 : (n 2).pair (n 0) = -Real.cos (Real.pi / q) := hang 1
  have a2 : (n 0).pair (n 1) = -Real.cos (Real.pi / r) := hang 2
  have comm : ∀ m m' : Form, m.pair m' = m'.pair m := by
    intro m m'; simp only [Form.pair]; ring
  have h : IsWallSystem (triangleMatrix p q r hp hq hr) n := by
    refine ⟨?_, hself, ?_⟩
    · intro i j hij
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | assumption
    · intro i j hij
      fin_cases i <;> fin_cases j <;> first
        | exact absurd rfl hij
        | exact a0 | exact a1 | exact a2
        | exact (comm _ _).trans a0 | exact (comm _ _).trans a1 | exact (comm _ _).trans a2
  have rot : ∀ {i j k : Fin 3} {m : ℕ} {g : SL(2, ℝ)}, i ≠ k → j ≠ k →
      (n i).pair (n j) = -Real.cos (Real.pi / m) →
      IsRotation g (![A, B, C] k) (2 * Real.pi / m) →
      (∀ w, g • w = h.r i (h.r j w)) ∨ ∀ w, g • w = h.r j (h.r i w) := by
    intro i j k m g hik hjk hpair hg
    refine rotation_eq (hself i) (hself j) hpair (hn.zero i k hik) (hn.zero j k hjk) hg.1 ?_
    rw [hg.2]; congr 3; push_cast; ring
  have rx := rot (i := 1) (j := 2) (k := 0) (by decide) (by decide) a0 hx
  have ry := rot (i := 2) (j := 0) (k := 1) (by decide) (by decide) a1 hy
  have rz := rot (i := 0) (j := 1) (k := 2) (by decide) (by decide) a2 hz
  refine ⟨_, n, hn, h, ?_, _, rfl, ?_⟩
  · have inv : ∀ {i j : Fin 3} {g : SL(2, ℝ)}, (∀ w, g • w = h.r i (h.r j w)) →
        ∀ w, h.r j (h.r i w) = g⁻¹ • w := by
      intro i j g hg w
      rw [eq_inv_smul_iff, hg, h.r_r, h.r_r]
    have hy' : y ∈ Subgroup.closure {-1, x, y, z} := Subgroup.subset_closure (by simp)
    have hz' : z ∈ Subgroup.closure {-1, x, y, z} := Subgroup.subset_closure (by simp)
    intro i
    fin_cases i
    · exact ⟨1, one_mem _, fun w => by rw [one_smul]; exact h.r_r 0 w⟩
    · rcases rz with h1 | h1
      · exact ⟨_, inv_mem hz', inv h1⟩
      · exact ⟨_, hz', fun w => (h1 w).symm⟩
    · rcases ry with h1 | h1
      · exact ⟨_, hy', fun w => (h1 w).symm⟩
      · exact ⟨_, inv_mem hy', inv h1⟩
  · rintro g (rfl | rfl | rfl | rfl)
    · refine ⟨0, 0, fun w => ?_⟩
      rw [h.r_r]
      refine UpperHalfPlane.ext ?_
      rw [coe_specialLinearGroup_apply]; simp
    · rcases rx with h1 | h1
      exacts [⟨_, _, h1⟩, ⟨_, _, h1⟩]
    · rcases ry with h1 | h1
      exacts [⟨_, _, h1⟩, ⟨_, _, h1⟩]
    · rcases rz with h1 | h1
      exacts [⟨_, _, h1⟩, ⟨_, _, h1⟩]

end QOU.BringsSurface.TriangleSurface
