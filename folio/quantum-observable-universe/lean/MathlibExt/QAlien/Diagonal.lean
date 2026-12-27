import MathlibExt.QAlien.Slopes
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Tactic.Abel

/-!
# Diagonal operators for a grading by slopes

`σ.dg f` multiplies the part of slope `μ` by `f μ`. If `f μ g μ = 1` for all `μ`, then `σ.dg f` and
`σ.dg g` are inverse. An operator which preserves the slopes commutes with `σ.dg f`. For a
bilinear map which adds the slopes and a multiplicative `f`, the operators are compatible.

The last two lemmas are identities in an algebra over a commutative ring. They are the recursion
step for a rescaled difference equation.
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

theorem zpow_mul_inv_zpow {G : Type*} [CommGroupWithZero G] {t : G} (ht : t ≠ 0) (μ : ℤ) :
    t ^ μ * t⁻¹ ^ μ = 1 := by
  rw [← mul_zpow, mul_inv_cancel₀ ht, one_zpow]

theorem inv_zpow_mul_zpow {G : Type*} [CommGroupWithZero G] {t : G} (ht : t ≠ 0) (μ : ℤ) :
    t⁻¹ ^ μ * t ^ μ = 1 := by
  rw [← mul_zpow, inv_mul_cancel₀ ht, one_zpow]

namespace Slopes

variable {R : Type*} [CommRing R] {E E' E'' : Type*} [AddCommGroup E] [Module R E]
  [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousConstSMul R E]
  [AddCommGroup E'] [Module R E'] [TopologicalSpace E'] [IsTopologicalAddGroup E']
  [ContinuousConstSMul R E'] [AddCommGroup E''] [Module R E''] [TopologicalSpace E'']
  [IsTopologicalAddGroup E''] [ContinuousConstSMul R E'']
  (σ : Slopes R E) (τ : Slopes R E') (ρ : Slopes R E'')

/-- Diagonal operators with inverse entries are inverse. -/
theorem dg_mul_dg {f g : ℤ → R} (h : ∀ μ, f μ * g μ = 1) : σ.dg f * σ.dg g = 1 := by
  rw [dg_mul]; simp only [h, dg_one]

/-- Diagonal operators with inverse entries are inverse, on elements. -/
theorem dg_dg {f g : ℤ → R} (h : ∀ μ, f μ * g μ = 1) (x : E) : σ.dg f (σ.dg g x) = x :=
  DFunLike.congr_fun (σ.dg_mul_dg h) x

variable {σ} in
/-- An operator which preserves the slopes commutes with the diagonal operators. -/
theorem comm_dg {G : E →L[R] E} (hG : ∀ μ x, σ.P μ (G x) = G (σ.P μ x)) (f : ℤ → R) :
    G * σ.dg f = σ.dg f * G :=
  ext_blk σ σ fun μ ν x => by
    simp only [ContinuousLinearMap.mul_apply, P_dg, dg_P, map_smul, hG, P_apply]
    split_ifs with h
    · rw [h]
    · simp

variable {σ τ ρ} in
/-- A bilinear map which adds the slopes is compatible with the diagonal operators of a
multiplicative `f`. -/
theorem dg_bilinear (b : E →ₗ[R] E' →ₗ[R] E'')
    (hs : ∀ μ ν x y, ρ.P (μ + ν) (b (σ.P μ x) (τ.P ν y)) = b (σ.P μ x) (τ.P ν y)) {f : ℤ → R}
    (hf : ∀ μ ν, f (μ + ν) = f μ * f ν) (x : E) (y : E') :
    ρ.dg f (b x y) = b (σ.dg f x) (τ.dg f y) := by
  have key : ∀ μ ν, ρ.dg f (b (σ.P μ x) (τ.P ν y)) =
      b (σ.dg f (σ.P μ x)) (τ.dg f (τ.P ν y)) := fun μ ν => by
    rw [← hs, dg_P, hf, hs, dg_P, dg_P, map_smul, map_smul, LinearMap.smul_apply, smul_smul,
      mul_comm]
  have hx := σ.sum_apply x
  have hy := τ.sum_apply y
  generalize σ.s = s at hx
  generalize τ.s = s' at hy
  rw [← hx, ← hy]
  simp only [map_sum, LinearMap.sum_apply]
  exact Finset.sum_congr rfl fun ν _ => Finset.sum_congr rfl fun μ _ => key μ ν

end Slopes

/-- The defect after one more step of the recursion. -/
theorem defect_step {S R : Type*} [CommRing S] [Ring R] [Algebra S R] {Yq Y L Zq Z W D : R}
    {a b : S} (h : Zq * L - L * Z = -(a • D)) :
    (a • Yq + Zq) * L - L * (a • Y + Z) - W * ((a * b) • 1 + (a • Y + Z)) =
      a • ((Yq * L - L * Y - W * (b • 1 + Y)) - D) - W * Z := by
  rw [sub_eq_iff_eq_add] at h
  simp only [add_mul, mul_add, h, smul_sub, mul_smul_comm, smul_mul_assoc, mul_smul, smul_add]
  abel

/-- The rescaled equation in one degree. -/
theorem step_equation {S R : Type*} [CommRing S] [Ring R] [Algebra S R] {w w' G G' Zq Z D : R}
    {a b : S} (hw : w * w' = 1) (hG : G' * G = 1) (h : a • Zq - G * Z * G' = b • -(w' * D * G'))
    (hZ : Zq * w = a • (w * Zq)) : Zq * (w * G) - w * G * Z = -(b • D) := by
  have h4 := congrArg (fun X => w * X * G) h
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_neg, neg_mul, smul_neg] at h4
  have h5 : w * (w' * D * G') * G = D := by
    rw [mul_assoc, mul_assoc _ G', hG, mul_one, ← mul_assoc, hw, one_mul]
  have h6 : w * (G * Z * G') * G = w * G * Z := by
    rw [mul_assoc, mul_assoc _ G', hG, mul_one, mul_assoc]
  rw [h5, h6, ← smul_mul_assoc, ← hZ] at h4
  rw [← mul_assoc]; exact h4

end MathlibExt.QAlien
