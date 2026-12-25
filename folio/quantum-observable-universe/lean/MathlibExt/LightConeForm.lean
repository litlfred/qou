/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.NonnegativeQuadraticForm
import MathlibExt.DetFin
import Mathlib.LinearAlgebra.Determinant

set_option autoImplicit false

/-!
# The form `v₀ v₁ - v₂² - v₃²`

The form of signature `(1, 3)` in light cone coordinates over a commutative ring, its symmetric product (`2 h = 1`),
and the determinant of the products of four vectors (`det_products`).
-/

namespace MathlibExt.LightCone

open OrthantGaussian

variable {R : Type*} [CommRing R] {h : R}

/-- the form -/
def form (v : Fin 4 → R) : R := v 0 * v 1 - v 2 ^ 2 - v 3 ^ 2

/-- the symmetric product of the form, for `2 h = 1` -/
def bil (h : R) (v w : Fin 4 → R) : R := h * (v 0 * w 1 + v 1 * w 0) - v 2 * w 2 - v 3 * w 3

/-- the combination `∑ s_i P_i`, as an endomorphism of `R⁴` -/
def comb (P : Fin 4 → Fin 4 → R) : Module.End R (Fin 4 → R) := Fintype.linearCombination R P

theorem comb_apply (P : Fin 4 → Fin 4 → R) (s : Fin 4 → R) (i : Fin 4) : comb P s i = ∑ j, s j * P j i := by
  simp [comb, Fintype.linearCombination_apply]

theorem det_comb (P : Fin 4 → Fin 4 → R) : LinearMap.det (comb P) =
    P 0 0 * (P 1 1 * (P 2 2 * P 3 3 - P 2 3 * P 3 2) - P 1 2 * (P 2 1 * P 3 3 - P 2 3 * P 3 1) + P 1 3 * (P 2 1 * P 3 2 - P 2 2 * P 3 1)) -
    P 0 1 * (P 1 0 * (P 2 2 * P 3 3 - P 2 3 * P 3 2) - P 1 2 * (P 2 0 * P 3 3 - P 2 3 * P 3 0) + P 1 3 * (P 2 0 * P 3 2 - P 2 2 * P 3 0)) +
    P 0 2 * (P 1 0 * (P 2 1 * P 3 3 - P 2 3 * P 3 1) - P 1 1 * (P 2 0 * P 3 3 - P 2 3 * P 3 0) + P 1 3 * (P 2 0 * P 3 1 - P 2 1 * P 3 0)) -
    P 0 3 * (P 1 0 * (P 2 1 * P 3 2 - P 2 2 * P 3 1) - P 1 1 * (P 2 0 * P 3 2 - P 2 2 * P 3 0) + P 1 2 * (P 2 0 * P 3 1 - P 2 1 * P 3 0)) := by
  have e : ∀ i j, LinearMap.toMatrix' (comb P) i j = P j i := fun i j => by
    rw [LinearMap.toMatrix'_apply, comb_apply]; (try simp [Pi.single_apply])
  rw [← LinearMap.det_toMatrix', (LinearMap.toMatrix' (comb P)).det_fin_four]
  simp only [e]; ring

theorem det_comb_neg (P : Fin 4 → Fin 4 → R) : LinearMap.det (comb fun i j => -P i j) = LinearMap.det (comb P) := by
  rw [det_comb, det_comb]; ring

theorem det_comb_eq_zero {P : Fin 4 → Fin 4 → R} {i j : Fin 4} (hij : i ≠ j) (h : P i = P j) :
    LinearMap.det (comb P) = 0 := by
  rw [det_comb]
  fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | (simp only [Fin.mk_one, Fin.zero_eta, Fin.reduceFinMk, Fin.isValue] at h; rw [h]; ring)

theorem form_comb (hh : 2 * h = 1) {P G : Fin 4 → Fin 4 → R} (hG : ∀ i j, bil h (P i) (P j) = G i j) (s : Fin 4 → R) : form (comb P s) = quad G s := by
  unfold quad
  simp only [← hG, form, comb_apply, bil, Fin.sum_univ_four]
  linear_combination -((s 0 * P 0 0 + s 1 * P 1 0 + s 2 * P 2 0 + s 3 * P 3 0) * (s 0 * P 0 1 + s 1 * P 1 1 + s 2 * P 2 1 + s 3 * P 3 1)) * hh

/-- the determinant of the products -/
theorem det_products {P G : Fin 4 → Fin 4 → R} (hG : ∀ i j, bil h (P i) (P j) = G i j) :
    LinearMap.det (comb G) = -(h ^ 2 * LinearMap.det (comb P) ^ 2) := by
  have e : comb G = comb (fun a i => P i a) ∘ₗ comb ![![0, h, 0, 0], ![h, 0, 0, 0], ![0, 0, -1, 0], ![0, 0, 0, -1]] ∘ₗ comb P := by
    refine LinearMap.ext fun s => funext fun i => ?_
    simp only [LinearMap.comp_apply, comb_apply, ← hG, bil, Fin.sum_univ_four]
    simp; ring
  have t : LinearMap.det (comb fun a i => P i a) = LinearMap.det (comb P) := by rw [det_comb, det_comb]; ring
  have d : LinearMap.det (comb ![![0, h, 0, 0], ![h, 0, 0, 0], ![0, 0, -1, 0], ![0, 0, 0, -1]]) = -h ^ 2 := by
    rw [det_comb]; simp; ring
  rw [e, LinearMap.det_comp, LinearMap.det_comp, t, d]; ring

theorem bil_self (hh : 2 * h = 1) (v : Fin 4 → R) : bil h v v = form v := by unfold bil form; linear_combination v 0 * v 1 * hh

theorem bil_comm (v w : Fin 4 → R) : bil h v w = bil h w v := by unfold bil; ring

theorem bil_add (v w u : Fin 4 → R) : bil h (v + w) u = bil h v u + bil h w u := by simp only [bil, Pi.add_apply]; ring

theorem bil_smul (c : R) (v u : Fin 4 → R) : bil h (c • v) u = c * bil h v u := by simp only [bil, Pi.smul_apply, smul_eq_mul]; ring

theorem bil_add' (v w u : Fin 4 → R) : bil h u (v + w) = bil h u v + bil h u w := by rw [bil_comm, bil_add, bil_comm v, bil_comm w]

theorem bil_smul' (c : R) (v u : Fin 4 → R) : bil h u (c • v) = c * bil h u v := by rw [bil_comm, bil_smul, bil_comm]

/-- a vector in an orthonormal frame -/
def frame (α β γ δ : R) : Fin 4 → R := ![α + β, α - β, γ, δ]

theorem bil_frame (α β γ δ α' β' γ' δ' : R) : bil h (frame α β γ δ) (frame α' β' γ' δ') = 2 * h * (α * α' - β * β') - γ * γ' - δ * δ' := by
  simp [bil, frame]; ring

/-- four vectors whose products have an invertible determinant are independent -/
theorem comb_injective {P G : Fin 4 → Fin 4 → R} (hG : ∀ i j, bil h (P i) (P j) = G i j) (hd : IsUnit (LinearMap.det (comb G))) :
    Function.Injective (comb P) := by
  have dn : IsUnit (LinearMap.det (comb P)) := by
    refine isUnit_of_mul_isUnit_right (x := -(h ^ 2 * LinearMap.det (comb P))) ?_
    rw [det_products hG] at hd
    convert hd using 1; ring
  exact ((Module.End.isUnit_iff _).1 ((LinearMap.isUnit_iff_isUnit_det _).2 dn)).1

/-- four vectors in an orthonormal frame with given products. `S i = 1` and `u v = 1`. -/
theorem frame_solution {X F A B C D S u w N i v : R} (hs : S * i = 1) (hu : u * v = 1) (sq : S ^ 2 = F ^ 2 - 1)
    (eu : u ^ 2 = 1 + 2 * F * B * D - F ^ 2 - B ^ 2 - D ^ 2) (hN : N = (F ^ 2 - 1) * X + A * B + C * D - F * (A * D + B * C))
    (j : u ^ 2 * (1 + 2 * F * A * C - F ^ 2 - A ^ 2 - C ^ 2) = N ^ 2 + S ^ 2 * w ^ 2) :
    B ^ 2 - ((B * F - D) * i) ^ 2 - (u * i) ^ 2 = 1 ∧ F * B - S * ((B * F - D) * i) = D ∧ F * A - S * ((A * F - C) * i) = C ∧
    A * B - (A * F - C) * i * ((B * F - D) * i) - -N * i * v * (u * i) = X ∧
    A ^ 2 - ((A * F - C) * i) ^ 2 - (-N * i * v) ^ 2 - (w * v) ^ 2 = 1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · linear_combination i ^ 2 * (B ^ 2 - 1) * sq - i ^ 2 * eu - (B ^ 2 - 1) * (S * i + 1) * hs
  · linear_combination -(B * F - D) * hs
  · linear_combination -(A * F - C) * hs
  · linear_combination -(A * B - X) * (S * i + 1) * hs + i ^ 2 * (A * B - X) * sq + N * i ^ 2 * hu + i ^ 2 * hN
  · linear_combination -(A ^ 2 - 1) * (S * i + 1) * hs + i ^ 2 * (A ^ 2 - 1) * sq -
      i ^ 2 * (1 + 2 * F * A * C - F ^ 2 - A ^ 2 - C ^ 2) * (u * v + 1) * hu + v ^ 2 * i ^ 2 * j + v ^ 2 * w ^ 2 * (S * i + 1) * hs

end MathlibExt.LightCone
