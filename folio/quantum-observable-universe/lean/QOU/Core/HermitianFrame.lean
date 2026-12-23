import QOU.Core.HermitianCone
import QOU.Core.DualFamily
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# QOU.Core.HermitianFrame — four ideal points and the functionals of the opposite faces

A `Frame` is four pairwise independent vectors `v m ∈ ℂ²` with positive weights `w m`, and four linear functions `l k` of
Hermitian matrices dual to the matrices `w m • v m (v m)*`: the ideal vertices of a tetrahedron and its faces. Every Hermitian
matrix is a unique combination of the four vertex matrices (`Frame.mat_l`). A combination with coefficients `t ≥ 0` has
positive determinant exactly when two coefficients are not zero (`Frame.Q_mat_pos_iff`): it is a point of `ℍ³` exactly when it is not a vertex.

-- Ref: [thurston1978] Ch. 4
-/

set_option autoImplicit false

namespace QOU.Core.HermitianCone

open Complex QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.UnitSphereInversion
open QOU.Core.DualFamily

/-- A tetrahedron with vertex matrices `w m • v m (v m)*` and functionals dual to them. -/
structure Frame where
  v : Fin 4 → ℂ × ℂ
  w : Fin 4 → ℝ
  l : Fin 4 → (ℝ × ℂ × ℝ) →ₗ[ℝ] ℝ
  w_pos : ∀ m, 0 < w m
  vdet_ne : ∀ a b, a ≠ b → vdet (v a) (v b) ≠ 0
  dual : ∀ k m, l k (w m • rk (v m)) = if k = m then 1 else 0

namespace Frame

variable (T : Frame)

/-- The Hermitian matrix with the given coordinates. -/
noncomputable def mat (t : Fin 4 → ℝ) : ℝ × ℂ × ℝ := ∑ m, t m • T.w m • rk (T.v m)

theorem l_mat (t : Fin 4 → ℝ) (k : Fin 4) : T.l k (T.mat t) = t k := by simp [mat, T.dual]

theorem mat_l (X : ℝ × ℂ × ℝ) : T.mat (fun k => T.l k X) = X :=
  (eq_sum_of_dual (LinearEquiv.ofFinrankEq _ _ (by simp [Complex.finrank_real_complex])) T.dual X).symm

theorem Q_mat_pos_iff {t : Fin 4 → ℝ} (ht : ∀ m, 0 ≤ t m) :
    0 < Q (T.mat t) ↔ 2 ≤ (Finset.univ.filter fun m => t m ≠ 0).card := by
  have h : T.mat t = ∑ m, (t m * T.w m) • rk (T.v m) := by simp only [mat, smul_smul]
  show _ ↔ 1 < _
  rw [h, Q_sum_pos_iff (fun m => mul_nonneg (ht m) (T.w_pos m).le) T.vdet_ne, Finset.one_lt_card]
  constructor
  · rintro ⟨a, b, hab, ha, hb⟩
    exact ⟨a, by simpa using left_ne_zero_of_mul ha, b, by simpa using left_ne_zero_of_mul hb, hab⟩
  · rintro ⟨a, ha, b, hb, hab⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at ha hb
    exact ⟨a, b, hab, mul_ne_zero ha (T.w_pos a).ne', mul_ne_zero hb (T.w_pos b).ne'⟩

theorem mat_c_pos {t : Fin 4 → ℝ} (ht : ∀ m, 0 ≤ t m) (hQ : 0 < Q (T.mat t)) : 0 < (T.mat t).2.2 := by
  have h : ∀ X : ℝ × ℂ × ℝ, 0 < Q X → 0 ≤ X.2.2 → 0 < X.2.2 := by
    intro X hX hc
    refine lt_of_le_of_ne hc fun h0 => ?_
    rw [Q, ← h0, mul_zero, zero_sub] at hX
    linarith [normSq_nonneg X.2.1]
  refine h _ hQ ?_
  rw [mat, Prod.snd_sum, Prod.snd_sum]
  exact Finset.sum_nonneg fun m _ => mul_nonneg (ht m) (mul_nonneg (T.w_pos m).le (normSq_nonneg _))

/-- The closed ideal tetrahedron. -/
abbrev Closed := {p : ↥(upperHalf : Set (Fin 3 → ℝ)) // ∀ k, 0 ≤ T.l k (lift p.1)}

theorem sum_l_pos (p : T.Closed) : 0 < ∑ k, T.l k (lift p.1.1) := by
  refine lt_of_le_of_ne (Finset.sum_nonneg fun k _ => p.2 k) fun h0 => ?_
  have h1 := (Finset.sum_eq_zero_iff_of_nonneg fun k _ => p.2 k).1 h0.symm
  have h2 : lift p.1.1 = 0 := by
    rw [← T.mat_l (lift p.1.1), mat]
    exact Finset.sum_eq_zero fun k hk => by rw [h1 k hk, zero_smul]
  exact one_ne_zero (congrArg (fun X : ℝ × ℂ × ℝ => X.2.2) h2)

end Frame

end QOU.Core.HermitianCone
