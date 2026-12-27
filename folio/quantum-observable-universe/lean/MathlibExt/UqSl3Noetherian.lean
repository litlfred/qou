/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.GAlgebraTools
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# `U_q(sl₃)` is Noetherian

`U_q(sl₃)` over a commutative ring `R`, with generators `E₁, E₂, F₁, F₂, K₁^{±1}, K₂^{±1}`,
a unit `q`, and an arbitrary scalar `c` in place of `(q − q⁻¹)⁻¹` (so no field, and no
invertibility of `q − q⁻¹`, is needed). The quantum Serre relations are imposed for `E` and `F`.

With the `q`-root vectors `E₁₂ = E₁E₂ − q E₂E₁` and `F₁₂ = F₁F₂ − q F₂F₁` the ten generators
`E₁₂, F₁₂, E₁, E₂, F₁, F₂, K₁, K₁⁻¹, K₂, K₂⁻¹` satisfy, for every pair `i < j`,
`x_j x_i = (unit) · x_i x_j + (lower terms)` for the degree-lexicographic order
(`isGRel`): the Serre relations give `E₁₂E₁ = q E₁E₁₂` and `E₂E₁₂ = q E₁₂E₂`, the `K`'s act
diagonally, and the mixed relations (`F₁_E₁₂`, `F₁₂_E₁₂`, …) have corrections of degree at most
two whose letters all come after the smaller index. The G-algebra theorem
(`GAlgebra.isNoetherianRing`) then gives:

* `isNoetherianRing`: `U_q(sl₃)` is **left Noetherian** when `R` is Noetherian;
* `isNoetherianRing_op`: it is **right Noetherian**, through the anti-automorphism
  `E ↦ E, F ↦ F, K ↦ K⁻¹` (`tau`).

Only spanning by ordered monomials is used, not the PBW theorem. Over a field the result is
classical (the filtration argument of De Concini–Kac, 1990; see Brown–Goodearl, *Lectures on
algebraic quantum groups*, 2002); here it holds over any Noetherian commutative ring.
-/

set_option autoImplicit false

namespace UqSl3

/-- Generators `E₁, E₂, F₁, F₂, K₁, K₁⁻¹, K₂, K₂⁻¹`. -/
inductive Gen
  | E1 | E2 | F1 | F2 | K1 | K1i | K2 | K2i
  deriving DecidableEq

variable {R : Type*} [CommRing R] (q : Rˣ) (c : R)

local notation "ι" => FreeAlgebra.ι R

/-- `q^k`. -/
abbrev u (k : ℤ) : R := ((q ^ k : Rˣ) : R)

/-- The relations of `U_q(sl₃)`; `c` stands for `(q − q⁻¹)⁻¹` and is arbitrary. -/
inductive Rel : FreeAlgebra R Gen → FreeAlgebra R Gen → Prop
  | K1K1i : Rel (ι .K1 * ι .K1i) 1
  | K1iK1 : Rel (ι .K1i * ι .K1) 1
  | K2K2i : Rel (ι .K2 * ι .K2i) 1
  | K2iK2 : Rel (ι .K2i * ι .K2) 1
  | K2K1 : Rel (ι .K2 * ι .K1) (ι .K1 * ι .K2)
  | K1E1 : Rel (ι .K1 * ι .E1) (u q 2 • (ι .E1 * ι .K1))
  | K1E2 : Rel (ι .K1 * ι .E2) (u q (-1) • (ι .E2 * ι .K1))
  | K2E1 : Rel (ι .K2 * ι .E1) (u q (-1) • (ι .E1 * ι .K2))
  | K2E2 : Rel (ι .K2 * ι .E2) (u q 2 • (ι .E2 * ι .K2))
  | K1F1 : Rel (ι .K1 * ι .F1) (u q (-2) • (ι .F1 * ι .K1))
  | K1F2 : Rel (ι .K1 * ι .F2) (u q 1 • (ι .F2 * ι .K1))
  | K2F1 : Rel (ι .K2 * ι .F1) (u q 1 • (ι .F1 * ι .K2))
  | K2F2 : Rel (ι .K2 * ι .F2) (u q (-2) • (ι .F2 * ι .K2))
  | F1E1 : Rel (ι .F1 * ι .E1) (ι .E1 * ι .F1 - c • (ι .K1 - ι .K1i))
  | F2E2 : Rel (ι .F2 * ι .E2) (ι .E2 * ι .F2 - c • (ι .K2 - ι .K2i))
  | F2E1 : Rel (ι .F2 * ι .E1) (ι .E1 * ι .F2)
  | F1E2 : Rel (ι .F1 * ι .E2) (ι .E2 * ι .F1)
  | serreE1 : Rel (ι .E1 * (ι .E1 * ι .E2) - (u q 1 + u q (-1)) • (ι .E1 * (ι .E2 * ι .E1)) +
      ι .E2 * (ι .E1 * ι .E1)) 0
  | serreE2 : Rel (ι .E2 * (ι .E2 * ι .E1) - (u q 1 + u q (-1)) • (ι .E2 * (ι .E1 * ι .E2)) +
      ι .E1 * (ι .E2 * ι .E2)) 0
  | serreF1 : Rel (ι .F1 * (ι .F1 * ι .F2) - (u q 1 + u q (-1)) • (ι .F1 * (ι .F2 * ι .F1)) +
      ι .F2 * (ι .F1 * ι .F1)) 0
  | serreF2 : Rel (ι .F2 * (ι .F2 * ι .F1) - (u q 1 + u q (-1)) • (ι .F2 * (ι .F1 * ι .F2)) +
      ι .F1 * (ι .F2 * ι .F2)) 0

/-- **`U_q(sl₃)`** over `R`. -/
abbrev Uq : Type _ := RingQuot (Rel q c)

/-- The generators in `U_q(sl₃)`. -/
noncomputable def g (x : Gen) : Uq q c := RingQuot.mkAlgHom R (Rel q c) (ι x)

local notation "𝔼₁" => g q c Gen.E1
local notation "𝔼₂" => g q c Gen.E2
local notation "𝔽₁" => g q c Gen.F1
local notation "𝔽₂" => g q c Gen.F2
local notation "𝕂₁" => g q c Gen.K1
local notation "𝕁₁" => g q c Gen.K1i
local notation "𝕂₂" => g q c Gen.K2
local notation "𝕁₂" => g q c Gen.K2i

theorem rel {a b : FreeAlgebra R Gen} (h : Rel q c a b) :
    RingQuot.mkAlgHom R (Rel q c) a = RingQuot.mkAlgHom R (Rel q c) b :=
  RingQuot.mkAlgHom_rel R h

macro "rw_rel" : tactic =>
  `(tactic| simp only [g, ← map_mul, ← map_smul, ← map_sub, ← map_add, ← map_one (RingQuot.mkAlgHom _ _),
      ← map_zero (RingQuot.mkAlgHom _ _)])

theorem K1K1i : 𝕂₁ * 𝕁₁ = 1 := by rw_rel; simpa using rel q c Rel.K1K1i
theorem K1iK1 : 𝕁₁ * 𝕂₁ = 1 := by rw_rel; simpa using rel q c Rel.K1iK1
theorem K2K2i : 𝕂₂ * 𝕁₂ = 1 := by rw_rel; simpa using rel q c Rel.K2K2i
theorem K2iK2 : 𝕁₂ * 𝕂₂ = 1 := by rw_rel; simpa using rel q c Rel.K2iK2
theorem K2K1 : 𝕂₂ * 𝕂₁ = 𝕂₁ * 𝕂₂ := by rw_rel; exact rel q c Rel.K2K1
theorem K1E1 : 𝕂₁ * 𝔼₁ = u q 2 • (𝔼₁ * 𝕂₁) := by rw_rel; exact rel q c Rel.K1E1
theorem K1E2 : 𝕂₁ * 𝔼₂ = u q (-1) • (𝔼₂ * 𝕂₁) := by rw_rel; exact rel q c Rel.K1E2
theorem K2E1 : 𝕂₂ * 𝔼₁ = u q (-1) • (𝔼₁ * 𝕂₂) := by rw_rel; exact rel q c Rel.K2E1
theorem K2E2 : 𝕂₂ * 𝔼₂ = u q 2 • (𝔼₂ * 𝕂₂) := by rw_rel; exact rel q c Rel.K2E2
theorem K1F1 : 𝕂₁ * 𝔽₁ = u q (-2) • (𝔽₁ * 𝕂₁) := by rw_rel; exact rel q c Rel.K1F1
theorem K1F2 : 𝕂₁ * 𝔽₂ = u q 1 • (𝔽₂ * 𝕂₁) := by rw_rel; exact rel q c Rel.K1F2
theorem K2F1 : 𝕂₂ * 𝔽₁ = u q 1 • (𝔽₁ * 𝕂₂) := by rw_rel; exact rel q c Rel.K2F1
theorem K2F2 : 𝕂₂ * 𝔽₂ = u q (-2) • (𝔽₂ * 𝕂₂) := by rw_rel; exact rel q c Rel.K2F2
theorem F1E1 : 𝔽₁ * 𝔼₁ = 𝔼₁ * 𝔽₁ - c • (𝕂₁ - 𝕁₁) := by rw_rel; exact rel q c Rel.F1E1
theorem F2E2 : 𝔽₂ * 𝔼₂ = 𝔼₂ * 𝔽₂ - c • (𝕂₂ - 𝕁₂) := by rw_rel; exact rel q c Rel.F2E2
theorem F2E1 : 𝔽₂ * 𝔼₁ = 𝔼₁ * 𝔽₂ := by rw_rel; exact rel q c Rel.F2E1
theorem F1E2 : 𝔽₁ * 𝔼₂ = 𝔼₂ * 𝔽₁ := by rw_rel; exact rel q c Rel.F1E2
theorem serreE1 : 𝔼₁ * (𝔼₁ * 𝔼₂) - (u q 1 + u q (-1)) • (𝔼₁ * (𝔼₂ * 𝔼₁)) +
    𝔼₂ * (𝔼₁ * 𝔼₁) = 0 := by rw_rel; simpa using rel q c Rel.serreE1
theorem serreE2 : 𝔼₂ * (𝔼₂ * 𝔼₁) - (u q 1 + u q (-1)) • (𝔼₂ * (𝔼₁ * 𝔼₂)) +
    𝔼₁ * (𝔼₂ * 𝔼₂) = 0 := by rw_rel; simpa using rel q c Rel.serreE2
theorem serreF1 : 𝔽₁ * (𝔽₁ * 𝔽₂) - (u q 1 + u q (-1)) • (𝔽₁ * (𝔽₂ * 𝔽₁)) +
    𝔽₂ * (𝔽₁ * 𝔽₁) = 0 := by rw_rel; simpa using rel q c Rel.serreF1
theorem serreF2 : 𝔽₂ * (𝔽₂ * 𝔽₁) - (u q 1 + u q (-1)) • (𝔽₂ * (𝔽₁ * 𝔽₂)) +
    𝔽₁ * (𝔽₂ * 𝔽₂) = 0 := by rw_rel; simpa using rel q c Rel.serreF2

/-! ## Generic commutation helpers -/

section Helpers

variable {A : Type*} [Ring A] [Algebra R A]

theorem kinv {k ki x : A} {a : Rˣ} (h1 : k * ki = 1) (h2 : ki * k = 1)
    (h : k * x = (a : R) • (x * k)) : ki * x = ((a⁻¹ : Rˣ) : R) • (x * ki) := by
  have : x * ki = (a : R) • (ki * x) := by
    calc x * ki = ki * k * x * ki := by rw [h2, one_mul]
      _ = (a : R) • (ki * x) := by
        rw [mul_assoc ki, h, mul_smul_comm, smul_mul_assoc, mul_assoc, mul_assoc, h1, mul_one]
  rw [this, smul_smul, Units.inv_mul, one_smul]

theorem kmul {k x y : A} {a b : R} (hx : k * x = a • (x * k)) (hy : k * y = b • (y * k)) :
    k * (x * y) = (a * b) • (x * y * k) := by
  rw [← mul_assoc, hx, smul_mul_assoc, mul_assoc, hy, mul_smul_comm, smul_smul, mul_assoc]

theorem kcomb {k x y : A} {a b : R} (r : R) (hx : k * x = a • (x * k)) (hy : k * y = b • (y * k)) :
    k * (x * y - r • (y * x)) = (a * b) • ((x * y - r • (y * x)) * k) := by
  rw [mul_sub, mul_smul_comm, kmul hx hy, kmul hy hx, sub_mul, smul_mul_assoc, smul_sub,
    smul_smul, smul_smul, mul_comm b a, mul_comm r (a * b)]

theorem assoc_of {x y r : A} (h : y * x = r) (z : A) : y * (x * z) = r * z := by
  rw [← mul_assoc, h]

end Helpers

theorem u_mul (a b : ℤ) : u q a * u q b = u q (a + b) := by
  simp only [u, ← Units.val_mul, ← zpow_add]

theorem u_zero : u q 0 = 1 := by simp [u]

theorem u_mul_assoc (a b : ℤ) (x : R) : u q a * (u q b * x) = u q (a + b) * x := by
  rw [← mul_assoc, u_mul]

theorem c_u (a : ℤ) (y : R) : c * (u q a * y) = u q a * (c * y) := mul_left_comm _ _ _

theorem c_u' (a : ℤ) : c * u q a = u q a * c := mul_comm _ _

/-- The root vectors `E₁₂ = E₁E₂ − q E₂E₁` and `F₁₂ = F₁F₂ − q F₂F₁`. -/
noncomputable def E12 : Uq q c := 𝔼₁ * 𝔼₂ - u q 1 • (𝔼₂ * 𝔼₁)
noncomputable def F12 : Uq q c := 𝔽₁ * 𝔽₂ - u q 1 • (𝔽₂ * 𝔽₁)

local notation "𝔼₁₂" => E12 q c
local notation "𝔽₁₂" => F12 q c

theorem hu : u q 1 * u q (-1) = 1 := by rw [u_mul]; exact u_zero q

theorem hu2 : u q 1 * u q 1 = u q 2 := by rw [u_mul]; rfl

theorem E12_E1 : 𝔼₁₂ * 𝔼₁ = u q 1 • (𝔼₁ * 𝔼₁₂) := by
  have h := serreE1 q c
  simp only [E12, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc, smul_sub,
    smul_smul] at h ⊢
  linear_combination (norm := module) (-u q 1) • h - hu q • (𝔼₁ * (𝔼₂ * 𝔼₁))

theorem E2_E12 : 𝔼₂ * 𝔼₁₂ = u q 1 • (𝔼₁₂ * 𝔼₂) := by
  have h := serreE2 q c
  simp only [E12, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc, smul_sub,
    smul_smul] at h ⊢
  linear_combination (norm := module) (-u q 1) • h - hu q • (𝔼₂ * (𝔼₁ * 𝔼₂))

theorem F12_F1 : 𝔽₁₂ * 𝔽₁ = u q 1 • (𝔽₁ * 𝔽₁₂) := by
  have h := serreF1 q c
  simp only [F12, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc, smul_sub,
    smul_smul] at h ⊢
  linear_combination (norm := module) (-u q 1) • h - hu q • (𝔽₁ * (𝔽₂ * 𝔽₁))

theorem F2_F12 : 𝔽₂ * 𝔽₁₂ = u q 1 • (𝔽₁₂ * 𝔽₂) := by
  have h := serreF2 q c
  simp only [F12, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc, smul_sub,
    smul_smul] at h ⊢
  linear_combination (norm := module) (-u q 1) • h - hu q • (𝔽₂ * (𝔽₁ * 𝔽₂))

theorem E2_E1 : 𝔼₂ * 𝔼₁ = u q (-1) • (𝔼₁ * 𝔼₂) - u q (-1) • 𝔼₁₂ := by
  simp only [E12, smul_sub, smul_smul]
  rw [mul_comm (u q (-1)) (u q 1), hu, one_smul, sub_sub_cancel]

theorem F2_F1 : 𝔽₂ * 𝔽₁ = u q (-1) • (𝔽₁ * 𝔽₂) - u q (-1) • 𝔽₁₂ := by
  simp only [F12, smul_sub, smul_smul]
  rw [mul_comm (u q (-1)) (u q 1), hu, one_smul, sub_sub_cancel]

theorem uinv (k : ℤ) : (((q ^ k)⁻¹ : Rˣ) : R) = u q (-k) := by simp [u, zpow_neg]

theorem K1iE1 : 𝕁₁ * 𝔼₁ = u q (-2) • (𝔼₁ * 𝕁₁) := by
  rw [kinv (K1K1i q c) (K1iK1 q c) (K1E1 q c), uinv]
theorem K1iE2 : 𝕁₁ * 𝔼₂ = u q 1 • (𝔼₂ * 𝕁₁) := by
  rw [kinv (K1K1i q c) (K1iK1 q c) (K1E2 q c), uinv]; rfl
theorem K2iE1 : 𝕁₂ * 𝔼₁ = u q 1 • (𝔼₁ * 𝕁₂) := by
  rw [kinv (K2K2i q c) (K2iK2 q c) (K2E1 q c), uinv]; rfl
theorem K2iE2 : 𝕁₂ * 𝔼₂ = u q (-2) • (𝔼₂ * 𝕁₂) := by
  rw [kinv (K2K2i q c) (K2iK2 q c) (K2E2 q c), uinv]
theorem K1iF1 : 𝕁₁ * 𝔽₁ = u q 2 • (𝔽₁ * 𝕁₁) := by
  rw [kinv (K1K1i q c) (K1iK1 q c) (K1F1 q c), uinv]; rfl
theorem K1iF2 : 𝕁₁ * 𝔽₂ = u q (-1) • (𝔽₂ * 𝕁₁) := by
  rw [kinv (K1K1i q c) (K1iK1 q c) (K1F2 q c), uinv]
theorem K2iF1 : 𝕁₂ * 𝔽₁ = u q (-1) • (𝔽₁ * 𝕁₂) := by
  rw [kinv (K2K2i q c) (K2iK2 q c) (K2F1 q c), uinv]
theorem K2iF2 : 𝕁₂ * 𝔽₂ = u q 2 • (𝔽₂ * 𝕁₂) := by
  rw [kinv (K2K2i q c) (K2iK2 q c) (K2F2 q c), uinv]; rfl

/-- Cross relation `F₁ E₁₂ = E₁₂ F₁ + c (q − q⁻¹) E₂ K₁`. -/
theorem F1_E12 : 𝔽₁ * 𝔼₁₂ = 𝔼₁₂ * 𝔽₁ + (c * (u q 1 - u q (-1))) • (𝔼₂ * 𝕂₁) := by
  have r1 := assoc_of (F1E1 q c)
  have r2 := assoc_of (F1E2 q c)
  simp only [E12, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, smul_sub, smul_smul,
    mul_assoc, r1, r2, F1E1, F1E2, K1E2, K1iE2]
  module

/-- Cross relation `F₂ E₁₂ = E₁₂ F₂ + c (1 − q²) E₁ K₂⁻¹`. -/
theorem F2_E12 : 𝔽₂ * 𝔼₁₂ = 𝔼₁₂ * 𝔽₂ + (c * (1 - u q 2)) • (𝔼₁ * 𝕁₂) := by
  have r1 := assoc_of (F2E1 q c)
  have r2 := assoc_of (F2E2 q c)
  simp only [E12, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, smul_sub, smul_smul,
    mul_assoc, r1, r2, F2E1, F2E2, K2E1, K2iE1]
  linear_combination (norm := module) hu q • (c • (𝔼₁ * 𝕂₂)) - hu2 q • (c • (𝔼₁ * 𝕁₂))

/-- Cross relation `E₁ F₁₂ = F₁₂ E₁ + c (q − q⁻¹) F₂ K₁⁻¹`. -/
theorem E1_F12 : 𝔼₁ * 𝔽₁₂ = 𝔽₁₂ * 𝔼₁ + (c * (u q 1 - u q (-1))) • (𝔽₂ * 𝕁₁) := by
  have r1 := assoc_of (F1E1 q c)
  have r2 := assoc_of (F2E1 q c)
  simp only [F12, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, smul_sub, smul_smul,
    mul_assoc, r1, r2, F1E1, F2E1, K1F2, K1iF2]
  module

/-- Cross relation `E₂ F₁₂ = F₁₂ E₂ + c (1 − q²) F₁ K₂`. -/
theorem E2_F12 : 𝔼₂ * 𝔽₁₂ = 𝔽₁₂ * 𝔼₂ + (c * (1 - u q 2)) • (𝔽₁ * 𝕂₂) := by
  have r1 := assoc_of (F1E2 q c)
  have r2 := assoc_of (F2E2 q c)
  simp only [F12, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, smul_sub, smul_smul,
    mul_assoc, r1, r2, F1E2, F2E2, K2F1, K2iF1]
  linear_combination (norm := module) (-1 : R) • hu2 q • (c • (𝔽₁ * 𝕂₂)) + hu q • (c • (𝔽₁ * 𝕁₂))

theorem K2iK1 : 𝕁₂ * 𝕂₁ = 𝕂₁ * 𝕁₂ := by
  have h := kinv (a := (1 : Rˣ)) (K2K2i q c) (K2iK2 q c) (by rw [K2K1, Units.val_one, one_smul])
  simpa using h

theorem K2K1i : 𝕂₂ * 𝕁₁ = 𝕁₁ * 𝕂₂ := by
  have h := kinv (a := (1 : Rˣ)) (K1K1i q c) (K1iK1 q c) (by rw [← K2K1, Units.val_one, one_smul])
  simpa using h.symm

theorem K2iK1i : 𝕁₂ * 𝕁₁ = 𝕁₁ * 𝕁₂ := by
  have h := kinv (a := (1 : Rˣ)) (K1K1i q c) (K1iK1 q c) (by rw [← K2iK1, Units.val_one, one_smul])
  simpa using h.symm

/-- Cross relation `F₁₂ E₁₂ = E₁₂ F₁₂ − c² (1 − q²) (K₁K₂ − K₁⁻¹K₂⁻¹)`. -/
theorem F12_E12 : 𝔽₁₂ * 𝔼₁₂ = 𝔼₁₂ * 𝔽₁₂ - (c * c * (1 - u q 2)) • (𝕂₁ * 𝕂₂) +
    (c * c * (1 - u q 2)) • (𝕁₁ * 𝕁₂) := by
  have r1 := assoc_of (F1E1 q c)
  have r2 := assoc_of (F2E2 q c)
  have r3 := assoc_of (F1E2 q c)
  have r4 := assoc_of (F2E1 q c)
  have k2 := assoc_of (K1E2 q c)
  have k3 := assoc_of (K2E1 q c)
  have k6 := assoc_of (K1iE2 q c)
  have k7 := assoc_of (K2iE1 q c)
  simp only [E12, F12, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, smul_sub, smul_smul,
    mul_assoc, r1, r2, r3, r4, k2, k3, k6, k7,
    F1E1, F2E2, F1E2, F2E1, K1E2, K2E1, K1iE2, K2iE1,
    K1F2, K2F1, K1iF2, K2iF1, K2K1, K2iK1, K2K1i, K2iK1i]
  linear_combination (norm := module) hu q • ((c - c * u q 1 ^ 2) • (𝔼₁ * (𝔽₁ * 𝕂₂)))
    - hu q • ((2 * c * c) • (𝕂₁ * 𝕂₂)) + hu2 q • ((c * c) • (𝕂₁ * 𝕂₂)) + hu q • ((c * c) • (𝕁₁ * 𝕂₂))
    - hu q • ((c - c * u q 1 ^ 2) • (𝔼₁ * (𝔽₁ * 𝕁₂)))
    - hu2 q • ((c * c) • (𝕁₁ * 𝕁₂)) + hu q • ((c * c) • (𝕂₁ * 𝕁₂))

/-! ## Commutation of `K`'s with the root vectors -/

theorem swapU {A : Type*} [Ring A] [Algebra R A] {x y : A} {a : Rˣ}
    (h : x * y = (a : R) • (y * x)) : y * x = ((a⁻¹ : Rˣ) : R) • (x * y) := by
  rw [h, smul_smul, Units.inv_mul, one_smul]

theorem K1_E12 : 𝕂₁ * 𝔼₁₂ = (u q 2 * u q (-1)) • (𝔼₁₂ * 𝕂₁) := kcomb _ (K1E1 q c) (K1E2 q c)
theorem K1i_E12 : 𝕁₁ * 𝔼₁₂ = (u q (-2) * u q 1) • (𝔼₁₂ * 𝕁₁) := kcomb _ (K1iE1 q c) (K1iE2 q c)
theorem K2_E12 : 𝕂₂ * 𝔼₁₂ = (u q (-1) * u q 2) • (𝔼₁₂ * 𝕂₂) := kcomb _ (K2E1 q c) (K2E2 q c)
theorem K2i_E12 : 𝕁₂ * 𝔼₁₂ = (u q 1 * u q (-2)) • (𝔼₁₂ * 𝕁₂) := kcomb _ (K2iE1 q c) (K2iE2 q c)
theorem K1_F12 : 𝕂₁ * 𝔽₁₂ = (u q (-2) * u q 1) • (𝔽₁₂ * 𝕂₁) := kcomb _ (K1F1 q c) (K1F2 q c)
theorem K1i_F12 : 𝕁₁ * 𝔽₁₂ = (u q 2 * u q (-1)) • (𝔽₁₂ * 𝕁₁) := kcomb _ (K1iF1 q c) (K1iF2 q c)
theorem K2_F12 : 𝕂₂ * 𝔽₁₂ = (u q 1 * u q (-2)) • (𝔽₁₂ * 𝕂₂) := kcomb _ (K2F1 q c) (K2F2 q c)
theorem K2i_F12 : 𝕁₂ * 𝔽₁₂ = (u q (-1) * u q 2) • (𝔽₁₂ * 𝕁₂) := kcomb _ (K2iF1 q c) (K2iF2 q c)

/-! ## The G-algebra structure -/

/-- The generators in the order `E₁₂, F₁₂, E₁, E₂, F₁, F₂, K₁, K₁⁻¹, K₂, K₂⁻¹`. -/
noncomputable def gens : Fin 10 → Uq q c
  | 0 => 𝔼₁₂ | 1 => 𝔽₁₂ | 2 => 𝔼₁ | 3 => 𝔼₂ | 4 => 𝔽₁ | 5 => 𝔽₂
  | 6 => 𝕂₁ | 7 => 𝕁₁ | 8 => 𝕂₂ | 9 => 𝕁₂

section GHelpers

open Finsupp

variable {A : Type*} [Ring A] [Algebra R A] {n : ℕ} (x : Fin n → A)

theorem degLex_pair_lt {s s' i j : Fin n} (hs : i < s) (hs' : i < s') (hij : i < j) :
    (MonomialOrder.degLex : MonomialOrder (Fin n)).toSyn (single s 1 + single s' 1) < (MonomialOrder.degLex : MonomialOrder (Fin n)).toSyn (single i 1 + single j 1) := by
  rw [MonomialOrder.degLex_lt_iff, Finsupp.DegLex.lt_iff]
  right
  rw [ofDegLex_toDegLex, ofDegLex_toDegLex, Finsupp.degree_add, Finsupp.degree_add,
    Finsupp.degree_single, Finsupp.degree_single, Finsupp.degree_single, Finsupp.degree_single]
  refine ⟨rfl, ?_⟩
  rw [Finsupp.lex_lt_iff]
  refine ⟨i, fun k hk => ?_, ?_⟩
  · simp [(lt_trans hk hs).ne', (lt_trans hk hs').ne', hk.ne', (lt_trans hk hij).ne']
  · simp [hs.ne', hs'.ne', hij.ne']

theorem gpure {i j : Fin n} (a : Rˣ) (h : x j * x i = (a : R) • (x i * x j)) :
    ∃ c : Rˣ, x j * x i - (c : R) • (x i * x j) ∈ GAlgebra.Flt (R := R) x MonomialOrder.degLex (single i 1 + single j 1) :=
  ⟨a, by rw [h, sub_self]; exact zero_mem _⟩

theorem g1 {i j s : Fin n} (a : Rˣ) (r : R) (h : x j * x i = (a : R) • (x i * x j) + r • x s) :
    ∃ c : Rˣ, x j * x i - (c : R) • (x i * x j) ∈ GAlgebra.Flt (R := R) x MonomialOrder.degLex (single i 1 + single j 1) :=
  ⟨a, by
    rw [h, add_sub_cancel_left, ← GAlgebra.mono_single x s]
    exact GAlgebra.smul_mono_mem_Flt _ _ _ (GAlgebra.degLex_single_lt _ _ _)⟩

theorem g11 {i j s t : Fin n} (a : Rˣ) (r r' : R)
    (h : x j * x i = (a : R) • (x i * x j) + r • x s + r' • x t) :
    ∃ c : Rˣ, x j * x i - (c : R) • (x i * x j) ∈ GAlgebra.Flt (R := R) x MonomialOrder.degLex (single i 1 + single j 1) :=
  ⟨a, by
    rw [h, add_assoc, add_sub_cancel_left, ← GAlgebra.mono_single x s, ← GAlgebra.mono_single x t]
    exact add_mem (GAlgebra.smul_mono_mem_Flt _ _ _ (GAlgebra.degLex_single_lt _ _ _))
      (GAlgebra.smul_mono_mem_Flt _ _ _ (GAlgebra.degLex_single_lt _ _ _))⟩

theorem g2 {i j s s' : Fin n} (a : Rˣ) (r : R) (hss : s < s') (hs : i < s) (hs' : i < s')
    (hij : i < j) (h : x j * x i = (a : R) • (x i * x j) + r • (x s * x s')) :
    ∃ c : Rˣ, x j * x i - (c : R) • (x i * x j) ∈ GAlgebra.Flt (R := R) x MonomialOrder.degLex (single i 1 + single j 1) :=
  ⟨a, by
    rw [h, add_sub_cancel_left, ← GAlgebra.mono_pair x hss]
    exact GAlgebra.smul_mono_mem_Flt _ _ _ (degLex_pair_lt hs hs' hij)⟩

theorem g22 {i j s s' t t' : Fin n} (a : Rˣ) (r r' : R) (hss : s < s') (hs : i < s)
    (hs' : i < s') (htt : t < t') (ht : i < t) (ht' : i < t') (hij : i < j)
    (h : x j * x i = (a : R) • (x i * x j) + r • (x s * x s') + r' • (x t * x t')) :
    ∃ c : Rˣ, x j * x i - (c : R) • (x i * x j) ∈ GAlgebra.Flt (R := R) x MonomialOrder.degLex (single i 1 + single j 1) :=
  ⟨a, by
    rw [h, add_assoc, add_sub_cancel_left, ← GAlgebra.mono_pair x hss, ← GAlgebra.mono_pair x htt]
    exact add_mem (GAlgebra.smul_mono_mem_Flt _ _ _ (degLex_pair_lt hs hs' hij))
      (GAlgebra.smul_mono_mem_Flt _ _ _ (degLex_pair_lt ht ht' hij))⟩

end GHelpers

/-- **`U_q(sl₃)` is a G-algebra** for the degree-lexicographic order. -/
theorem isGRel : GAlgebra.IsGRel (R := R) (gens q c) MonomialOrder.degLex := by
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp at hij
  · -- (0,1)
    exact g22 (gens q c) (s := 6) (s' := 8) (t := 7) (t' := 9) 1 (-(c * c * (1 - u q 2))) (c * c * (1 - u q 2)) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by show 𝔽₁₂ * 𝔼₁₂ = _ • (𝔼₁₂ * 𝔽₁₂) + _ • (𝕂₁ * 𝕂₂) + _ • (𝕁₁ * 𝕁₂); rw [F12_E12, Units.val_one, one_smul]; module)
  · -- (0,2)
    exact gpure (gens q c) ((q ^ (1:ℤ))⁻¹) (swapU (E12_E1 q c))
  · -- (0,3)
    exact gpure (gens q c) (q ^ (1:ℤ)) (E2_E12 q c)
  · -- (0,4)
    exact g2 (gens q c) (s := 3) (s' := 6) 1 _ (by decide) (by decide) (by decide) (by decide) (by show 𝔽₁ * 𝔼₁₂ = _ • (𝔼₁₂ * 𝔽₁) + _ • (𝔼₂ * 𝕂₁); rw [F1_E12, Units.val_one, one_smul])
  · -- (0,5)
    exact g2 (gens q c) (s := 2) (s' := 9) 1 _ (by decide) (by decide) (by decide) (by decide) (by show 𝔽₂ * 𝔼₁₂ = _ • (𝔼₁₂ * 𝔽₂) + _ • (𝔼₁ * 𝕁₂); rw [F2_E12, Units.val_one, one_smul])
  · -- (0,6)
    exact gpure (gens q c) (q ^ (2:ℤ) * q ^ (-1:ℤ)) (K1_E12 q c)
  · -- (0,7)
    exact gpure (gens q c) (q ^ (-2:ℤ) * q ^ (1:ℤ)) (K1i_E12 q c)
  · -- (0,8)
    exact gpure (gens q c) (q ^ (-1:ℤ) * q ^ (2:ℤ)) (K2_E12 q c)
  · -- (0,9)
    exact gpure (gens q c) (q ^ (1:ℤ) * q ^ (-2:ℤ)) (K2i_E12 q c)
  · -- (1,2)
    exact g2 (gens q c) (s := 5) (s' := 7) 1 _ (by decide) (by decide) (by decide) (by decide) (by show 𝔼₁ * 𝔽₁₂ = _ • (𝔽₁₂ * 𝔼₁) + _ • (𝔽₂ * 𝕁₁); rw [E1_F12, Units.val_one, one_smul])
  · -- (1,3)
    exact g2 (gens q c) (s := 4) (s' := 8) 1 _ (by decide) (by decide) (by decide) (by decide) (by show 𝔼₂ * 𝔽₁₂ = _ • (𝔽₁₂ * 𝔼₂) + _ • (𝔽₁ * 𝕂₂); rw [E2_F12, Units.val_one, one_smul])
  · -- (1,4)
    exact gpure (gens q c) ((q ^ (1:ℤ))⁻¹) (swapU (F12_F1 q c))
  · -- (1,5)
    exact gpure (gens q c) (q ^ (1:ℤ)) (F2_F12 q c)
  · -- (1,6)
    exact gpure (gens q c) (q ^ (-2:ℤ) * q ^ (1:ℤ)) (K1_F12 q c)
  · -- (1,7)
    exact gpure (gens q c) (q ^ (2:ℤ) * q ^ (-1:ℤ)) (K1i_F12 q c)
  · -- (1,8)
    exact gpure (gens q c) (q ^ (1:ℤ) * q ^ (-2:ℤ)) (K2_F12 q c)
  · -- (1,9)
    exact gpure (gens q c) (q ^ (-1:ℤ) * q ^ (2:ℤ)) (K2i_F12 q c)
  · -- (2,3)
    exact g1 (gens q c) (s := 0) (q ^ (-1:ℤ)) (-u q (-1)) (by show 𝔼₂ * 𝔼₁ = _ • (𝔼₁ * 𝔼₂) + _ • 𝔼₁₂; rw [E2_E1]; module)
  · -- (2,4)
    exact g11 (gens q c) (s := 6) (t := 7) 1 (-c) c (by show 𝔽₁ * 𝔼₁ = _ • (𝔼₁ * 𝔽₁) + _ • 𝕂₁ + _ • 𝕁₁; rw [F1E1, Units.val_one, one_smul]; module)
  · -- (2,5)
    exact gpure (gens q c) (1 : Rˣ) (by show _ = ((1 : Rˣ) : R) • _; rw [Units.val_one, one_smul]; exact F2E1 q c)
  · -- (2,6)
    exact gpure (gens q c) (q ^ (2:ℤ)) (K1E1 q c)
  · -- (2,7)
    exact gpure (gens q c) (q ^ (-2:ℤ)) (K1iE1 q c)
  · -- (2,8)
    exact gpure (gens q c) (q ^ (-1:ℤ)) (K2E1 q c)
  · -- (2,9)
    exact gpure (gens q c) (q ^ (1:ℤ)) (K2iE1 q c)
  · -- (3,4)
    exact gpure (gens q c) (1 : Rˣ) (by show _ = ((1 : Rˣ) : R) • _; rw [Units.val_one, one_smul]; exact F1E2 q c)
  · -- (3,5)
    exact g11 (gens q c) (s := 8) (t := 9) 1 (-c) c (by show 𝔽₂ * 𝔼₂ = _ • (𝔼₂ * 𝔽₂) + _ • 𝕂₂ + _ • 𝕁₂; rw [F2E2, Units.val_one, one_smul]; module)
  · -- (3,6)
    exact gpure (gens q c) (q ^ (-1:ℤ)) (K1E2 q c)
  · -- (3,7)
    exact gpure (gens q c) (q ^ (1:ℤ)) (K1iE2 q c)
  · -- (3,8)
    exact gpure (gens q c) (q ^ (2:ℤ)) (K2E2 q c)
  · -- (3,9)
    exact gpure (gens q c) (q ^ (-2:ℤ)) (K2iE2 q c)
  · -- (4,5)
    exact g1 (gens q c) (s := 1) (q ^ (-1:ℤ)) (-u q (-1)) (by show 𝔽₂ * 𝔽₁ = _ • (𝔽₁ * 𝔽₂) + _ • 𝔽₁₂; rw [F2_F1]; module)
  · -- (4,6)
    exact gpure (gens q c) (q ^ (-2:ℤ)) (K1F1 q c)
  · -- (4,7)
    exact gpure (gens q c) (q ^ (2:ℤ)) (K1iF1 q c)
  · -- (4,8)
    exact gpure (gens q c) (q ^ (1:ℤ)) (K2F1 q c)
  · -- (4,9)
    exact gpure (gens q c) (q ^ (-1:ℤ)) (K2iF1 q c)
  · -- (5,6)
    exact gpure (gens q c) (q ^ (1:ℤ)) (K1F2 q c)
  · -- (5,7)
    exact gpure (gens q c) (q ^ (-1:ℤ)) (K1iF2 q c)
  · -- (5,8)
    exact gpure (gens q c) (q ^ (-2:ℤ)) (K2F2 q c)
  · -- (5,9)
    exact gpure (gens q c) (q ^ (2:ℤ)) (K2iF2 q c)
  · -- (6,7)
    exact gpure (gens q c) (1 : Rˣ) (by show _ = ((1 : Rˣ) : R) • _; rw [Units.val_one, one_smul]; exact (K1iK1 q c).trans (K1K1i q c).symm)
  · -- (6,8)
    exact gpure (gens q c) (1 : Rˣ) (by show _ = ((1 : Rˣ) : R) • _; rw [Units.val_one, one_smul]; exact K2K1 q c)
  · -- (6,9)
    exact gpure (gens q c) (1 : Rˣ) (by show _ = ((1 : Rˣ) : R) • _; rw [Units.val_one, one_smul]; exact K2iK1 q c)
  · -- (7,8)
    exact gpure (gens q c) (1 : Rˣ) (by show _ = ((1 : Rˣ) : R) • _; rw [Units.val_one, one_smul]; exact K2K1i q c)
  · -- (7,9)
    exact gpure (gens q c) (1 : Rˣ) (by show _ = ((1 : Rˣ) : R) • _; rw [Units.val_one, one_smul]; exact K2iK1i q c)
  · -- (8,9)
    exact gpure (gens q c) (1 : Rˣ) (by show _ = ((1 : Rˣ) : R) • _; rw [Units.val_one, one_smul]; exact (K2iK2 q c).trans (K2K2i q c).symm)

theorem adjoin_gens : Algebra.adjoin R (Set.range (gens q c)) = ⊤ := by
  suffices h : ∀ f, RingQuot.mkAlgHom R (Rel q c) f ∈ Algebra.adjoin R (Set.range (gens q c)) by
    refine eq_top_iff.mpr fun z _ => ?_
    obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel q c) z
    exact h f
  intro f
  induction f using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ r
  | grade1 x =>
    cases x
    · exact Algebra.subset_adjoin ⟨2, rfl⟩
    · exact Algebra.subset_adjoin ⟨3, rfl⟩
    · exact Algebra.subset_adjoin ⟨4, rfl⟩
    · exact Algebra.subset_adjoin ⟨5, rfl⟩
    · exact Algebra.subset_adjoin ⟨6, rfl⟩
    · exact Algebra.subset_adjoin ⟨7, rfl⟩
    · exact Algebra.subset_adjoin ⟨8, rfl⟩
    · exact Algebra.subset_adjoin ⟨9, rfl⟩
  | mul a b ha hb => rw [map_mul]; exact Subalgebra.mul_mem _ ha hb
  | add a b ha hb => rw [map_add]; exact Subalgebra.add_mem _ ha hb

/-- **`U_q(sl₃)` is left Noetherian** over any Noetherian commutative ring, any unit `q`, any `c`. -/
theorem isNoetherianRing [IsNoetherianRing R] : IsNoetherianRing (Uq q c) :=
  GAlgebra.isNoetherianRing (isGRel q c) (adjoin_gens q c)

/-! ## Right Noetherian: the anti-automorphism `E ↦ E, F ↦ F, K ↦ K⁻¹` -/

/-- Images of the generators under `τ`, in the opposite algebra. -/
noncomputable def tauGen : Gen → (Uq q c)ᵐᵒᵖ
  | .E1 => MulOpposite.op 𝔼₁ | .E2 => MulOpposite.op 𝔼₂
  | .F1 => MulOpposite.op 𝔽₁ | .F2 => MulOpposite.op 𝔽₂
  | .K1 => MulOpposite.op 𝕁₁ | .K1i => MulOpposite.op 𝕂₁
  | .K2 => MulOpposite.op 𝕁₂ | .K2i => MulOpposite.op 𝕂₂

/-- The anti-automorphism `τ : U_q(sl₃) → U_q(sl₃)ᵐᵒᵖ`, `E ↦ E, F ↦ F, K ↦ K⁻¹`. -/
noncomputable def tau : Uq q c →ₐ[R] (Uq q c)ᵐᵒᵖ :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (tauGen q c), fun a b h => by
    apply MulOpposite.unop_injective
    cases h <;>
    simp only [map_mul, map_smul, map_sub, map_add, map_one, map_zero, FreeAlgebra.lift_ι_apply,
      tauGen, MulOpposite.unop_add, MulOpposite.unop_sub, MulOpposite.unop_mul,
      MulOpposite.unop_smul, MulOpposite.unop_op, MulOpposite.unop_one, MulOpposite.unop_zero,
      mul_assoc]
    · exact K1K1i q c
    · exact K1iK1 q c
    · exact K2K2i q c
    · exact K2iK2 q c
    · exact (K2iK1i q c).symm
    · rw [K1iE1 q c, smul_smul, u_mul]; norm_num [u_zero]
    · rw [K1iE2 q c, smul_smul, u_mul]; norm_num [u_zero]
    · rw [K2iE1 q c, smul_smul, u_mul]; norm_num [u_zero]
    · rw [K2iE2 q c, smul_smul, u_mul]; norm_num [u_zero]
    · rw [K1iF1 q c, smul_smul, u_mul]; norm_num [u_zero]
    · rw [K1iF2 q c, smul_smul, u_mul]; norm_num [u_zero]
    · rw [K2iF1 q c, smul_smul, u_mul]; norm_num [u_zero]
    · rw [K2iF2 q c, smul_smul, u_mul]; norm_num [u_zero]
    · rw [F1E1 q c]; module
    · rw [F2E2 q c]; module
    · exact (F2E1 q c).symm
    · exact (F1E2 q c).symm
    · rw [← serreE1 q c]; abel
    · rw [← serreE2 q c]; abel
    · rw [← serreF1 q c]; abel
    · rw [← serreF2 q c]; abel⟩

theorem tau_g (x : Gen) : tau q c (g q c x) = tauGen q c x := by
  simp [tau, g]

theorem tau_surjective : Function.Surjective (tau q c) := by
  intro z
  obtain ⟨w, hw⟩ := RingQuot.mkAlgHom_surjective R (Rel q c) z.unop
  rw [← MulOpposite.op_unop z, ← hw]
  clear hw z
  induction w using FreeAlgebra.induction with
  | grade0 r => exact ⟨algebraMap R _ r, by simp [AlgHom.commutes]⟩
  | grade1 x =>
    cases x
    · exact ⟨𝔼₁, tau_g q c _⟩
    · exact ⟨𝔼₂, tau_g q c _⟩
    · exact ⟨𝔽₁, tau_g q c _⟩
    · exact ⟨𝔽₂, tau_g q c _⟩
    · exact ⟨𝕁₁, tau_g q c _⟩
    · exact ⟨𝕂₁, tau_g q c _⟩
    · exact ⟨𝕁₂, tau_g q c _⟩
    · exact ⟨𝕂₂, tau_g q c _⟩
  | mul a b ha hb =>
    obtain ⟨a', ha'⟩ := ha
    obtain ⟨b', hb'⟩ := hb
    exact ⟨b' * a', by rw [map_mul, ha', hb', map_mul, MulOpposite.op_mul]⟩
  | add a b ha hb =>
    obtain ⟨a', ha'⟩ := ha
    obtain ⟨b', hb'⟩ := hb
    exact ⟨a' + b', by rw [map_add, ha', hb', map_add, MulOpposite.op_add]⟩

/-- **`U_q(sl₃)` is right Noetherian.** -/
theorem isNoetherianRing_op [IsNoetherianRing R] : IsNoetherianRing (Uq q c)ᵐᵒᵖ := by
  haveI := isNoetherianRing q c
  exact isNoetherianRing_of_surjective _ _ (tau q c).toRingHom (tau_surjective q c)

end UqSl3
