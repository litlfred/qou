import MathlibContrib.GroupTheory.HoefsmitBarSelfDual
import Mathlib.Tactic.Ring

/-!
# `QOU.BringsSurface.HoefsmitBarSelfDual` (import shim)

This module moved to `MathlibContrib.GroupTheory.HoefsmitBarSelfDual` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import QOU.BringsSurface.HoefsmitBarSelfDual` lines keep working.
-/

namespace QOU.BringsSurface.HoefsmitBarSelfDual
variable {R : Type*} [CommRing R]
/-- The relations of `H₄(q)` for the images of the three generators. -/
def IsHeckeFour {n : ℕ} (q : Rˣ) (ρ : FreeGroup (Fin 3) →* Equiv.Perm (Fin n → R)) : Prop :=
  ρ (.of 0) * ρ (.of 1) * ρ (.of 0) = ρ (.of 1) * ρ (.of 0) * ρ (.of 1) ∧
  ρ (.of 1) * ρ (.of 2) * ρ (.of 1) = ρ (.of 2) * ρ (.of 1) * ρ (.of 2) ∧
  ρ (.of 0) * ρ (.of 2) = ρ (.of 2) * ρ (.of 0) ∧
  ∀ i x, ρ (.of i) (ρ (.of i) x) = ((q : R) - ((q⁻¹ : Rˣ) : R)) • ρ (.of i) x + x

theorem quad_of_shift {n : ℕ} (q : Rˣ) (f : Equiv.Perm (Fin n → R))
    (h : ∀ x, shift q f (f x) = x) (x : Fin n → R) :
    f (f x) = ((q : R) - ((q⁻¹ : Rˣ) : R)) • f x + x := by
  funext k
  have e := congrFun (h x) k
  simp only [shift, QOU.BringsSurface.HoefsmitBarSelfDual.h] at e
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  linear_combination e

theorem rho22_hecke (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1) :
    IsHeckeFour q (rho22 q u2 hu2) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have ku2 : ((q : R) ^ 2 + 1) * ((u2⁻¹ : Rˣ) : R) = 1 := by rw [← hu2]; exact u2.mul_inv
  have e0 : rho22 q u2 hu2 (.of 0) = perm22_0 q := by simp [rho22]
  have e1 : rho22 q u2 hu2 (.of 1) = perm22_1 q u2 hu2 := by simp [rho22]
  have e2 : rho22 q u2 hu2 (.of 2) = perm22_2 q := by simp [rho22]
  have b1 : perm22_0 q * perm22_1 q u2 hu2 * perm22_0 q = perm22_1 q u2 hu2 * perm22_0 q * perm22_1 q u2 hu2 := by
    refine Equiv.ext fun x => ?_
    change gen22_0 q (gen22_1 q u2 (gen22_0 q x)) = gen22_1 q u2 (gen22_0 q (gen22_1 q u2 x))
    funext k
    fin_cases k <;> simp [gen22_0, gen22_1] <;>
      (generalize ((q⁻¹ : Rˣ) : R) = p at * ; generalize ((u2⁻¹ : Rˣ) : R) = v2 at * ; grind)
  have b2 : perm22_1 q u2 hu2 * perm22_2 q * perm22_1 q u2 hu2 = perm22_2 q * perm22_1 q u2 hu2 * perm22_2 q := by
    refine Equiv.ext fun x => ?_
    change gen22_1 q u2 (gen22_2 q (gen22_1 q u2 x)) = gen22_2 q (gen22_1 q u2 (gen22_2 q x))
    funext k
    fin_cases k <;> simp [gen22_1, gen22_2] <;>
      (generalize ((q⁻¹ : Rˣ) : R) = p at * ; generalize ((u2⁻¹ : Rˣ) : R) = v2 at * ; grind)
  have b3 : perm22_0 q * perm22_2 q = perm22_2 q * perm22_0 q := by
    refine Equiv.ext fun x => ?_
    change gen22_0 q (gen22_2 q x) = gen22_2 q (gen22_0 q x)
    funext k
    fin_cases k <;> simp [gen22_0, gen22_2]
  refine ⟨by rw [e0, e1, b1], by rw [e1, e2, b2], by rw [e0, e2, b3], fun i => ?_⟩
  refine quad_of_shift q _ ?_
  fin_cases i
  · change ∀ x, shift q (rho22 q u2 hu2 (.of 0)) _ = x
    rw [e0]; exact shift_gen22_0 q
  · change ∀ x, shift q (rho22 q u2 hu2 (.of 1)) _ = x
    rw [e1]; exact shift_gen22_1 q u2 hu2
  · change ∀ x, shift q (rho22 q u2 hu2 (.of 2)) _ = x
    rw [e2]; exact shift_gen22_2 q

theorem rho31_hecke (q u2 u3 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1)
    (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    IsHeckeFour q (rho31 q u2 u3 hu2 hu3) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have ku2 : ((q : R) ^ 2 + 1) * ((u2⁻¹ : Rˣ) : R) = 1 := by rw [← hu2]; exact u2.mul_inv
  have ku3 : ((q : R) ^ 4 + (q : R) ^ 2 + 1) * ((u3⁻¹ : Rˣ) : R) = 1 := by rw [← hu3]; exact u3.mul_inv
  have e0 : rho31 q u2 u3 hu2 hu3 (.of 0) = perm31_0 q := by simp [rho31]
  have e1 : rho31 q u2 u3 hu2 hu3 (.of 1) = perm31_1 q u2 hu2 := by simp [rho31]
  have e2 : rho31 q u2 u3 hu2 hu3 (.of 2) = perm31_2 q u3 hu3 := by simp [rho31]
  have b1 : perm31_0 q * perm31_1 q u2 hu2 * perm31_0 q = perm31_1 q u2 hu2 * perm31_0 q * perm31_1 q u2 hu2 := by
    refine Equiv.ext fun x => ?_
    change gen31_0 q (gen31_1 q u2 (gen31_0 q x)) = gen31_1 q u2 (gen31_0 q (gen31_1 q u2 x))
    funext k
    fin_cases k <;> simp [gen31_0, gen31_1] <;>
      (generalize ((q⁻¹ : Rˣ) : R) = p at * ;
        generalize ((u2⁻¹ : Rˣ) : R) = v2 at * ; generalize ((u3⁻¹ : Rˣ) : R) = v3 at * ; grind)
  have b2 : perm31_1 q u2 hu2 * perm31_2 q u3 hu3 * perm31_1 q u2 hu2 = perm31_2 q u3 hu3 * perm31_1 q u2 hu2 * perm31_2 q u3 hu3 := by
    refine Equiv.ext fun x => ?_
    change gen31_1 q u2 (gen31_2 q u3 (gen31_1 q u2 x)) = gen31_2 q u3 (gen31_1 q u2 (gen31_2 q u3 x))
    funext k
    fin_cases k <;> simp [gen31_1, gen31_2] <;>
      (generalize ((q⁻¹ : Rˣ) : R) = p at * ;
        generalize ((u2⁻¹ : Rˣ) : R) = v2 at * ; generalize ((u3⁻¹ : Rˣ) : R) = v3 at * ; grind)
  have b3 : perm31_0 q * perm31_2 q u3 hu3 = perm31_2 q u3 hu3 * perm31_0 q := by
    refine Equiv.ext fun x => ?_
    change gen31_0 q (gen31_2 q u3 x) = gen31_2 q u3 (gen31_0 q x)
    funext k
    fin_cases k <;> simp [gen31_0, gen31_2] <;> ring
  refine ⟨by rw [e0, e1, b1], by rw [e1, e2, b2], by rw [e0, e2, b3], fun i => ?_⟩
  refine quad_of_shift q _ ?_
  fin_cases i
  · change ∀ x, shift q (rho31 q u2 u3 hu2 hu3 (.of 0)) _ = x
    rw [e0]; exact shift_gen31_0 q
  · change ∀ x, shift q (rho31 q u2 u3 hu2 hu3 (.of 1)) _ = x
    rw [e1]; exact shift_gen31_1 q u2 hu2
  · change ∀ x, shift q (rho31 q u2 u3 hu2 hu3 (.of 2)) _ = x
    rw [e2]; exact shift_gen31_2 q u3 hu3

theorem rho211_hecke (q u2 u3 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1)
    (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    IsHeckeFour q (rho211 q u2 u3 hu2 hu3) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have ku2 : ((q : R) ^ 2 + 1) * ((u2⁻¹ : Rˣ) : R) = 1 := by rw [← hu2]; exact u2.mul_inv
  have ku3 : ((q : R) ^ 4 + (q : R) ^ 2 + 1) * ((u3⁻¹ : Rˣ) : R) = 1 := by rw [← hu3]; exact u3.mul_inv
  have e0 : rho211 q u2 u3 hu2 hu3 (.of 0) = perm211_0 q := by simp [rho211]
  have e1 : rho211 q u2 u3 hu2 hu3 (.of 1) = perm211_1 q u2 hu2 := by simp [rho211]
  have e2 : rho211 q u2 u3 hu2 hu3 (.of 2) = perm211_2 q u3 hu3 := by simp [rho211]
  have b1 : perm211_0 q * perm211_1 q u2 hu2 * perm211_0 q = perm211_1 q u2 hu2 * perm211_0 q * perm211_1 q u2 hu2 := by
    refine Equiv.ext fun x => ?_
    change gen211_0 q (gen211_1 q u2 (gen211_0 q x)) = gen211_1 q u2 (gen211_0 q (gen211_1 q u2 x))
    funext k
    fin_cases k <;> simp [gen211_0, gen211_1] <;>
      (generalize ((q⁻¹ : Rˣ) : R) = p at * ;
        generalize ((u2⁻¹ : Rˣ) : R) = v2 at * ; generalize ((u3⁻¹ : Rˣ) : R) = v3 at * ; grind)
  have b2 : perm211_1 q u2 hu2 * perm211_2 q u3 hu3 * perm211_1 q u2 hu2 = perm211_2 q u3 hu3 * perm211_1 q u2 hu2 * perm211_2 q u3 hu3
      := by
    refine Equiv.ext fun x => ?_
    change gen211_1 q u2 (gen211_2 q u3 (gen211_1 q u2 x)) = gen211_2 q u3 (gen211_1 q u2 (gen211_2 q u3 x))
    funext k
    fin_cases k <;> simp [gen211_1, gen211_2] <;>
      (generalize ((q⁻¹ : Rˣ) : R) = p at * ;
        generalize ((u2⁻¹ : Rˣ) : R) = v2 at * ; generalize ((u3⁻¹ : Rˣ) : R) = v3 at * ; grind)
  have b3 : perm211_0 q * perm211_2 q u3 hu3 = perm211_2 q u3 hu3 * perm211_0 q := by
    refine Equiv.ext fun x => ?_
    change gen211_0 q (gen211_2 q u3 x) = gen211_2 q u3 (gen211_0 q x)
    funext k
    fin_cases k <;> simp [gen211_0, gen211_2] <;> ring
  refine ⟨by rw [e0, e1, b1], by rw [e1, e2, b2], by rw [e0, e2, b3], fun i => ?_⟩
  refine quad_of_shift q _ ?_
  fin_cases i
  · change ∀ x, shift q (rho211 q u2 u3 hu2 hu3 (.of 0)) _ = x
    rw [e0]; exact shift_gen211_0 q
  · change ∀ x, shift q (rho211 q u2 u3 hu2 hu3 (.of 1)) _ = x
    rw [e1]; exact shift_gen211_1 q u2 hu2
  · change ∀ x, shift q (rho211 q u2 u3 hu2 hu3 (.of 2)) _ = x
    rw [e2]; exact shift_gen211_2 q u3 hu3

/-- **Every item of the page.** On each cell of `H₄(q)` of dimension greater than one, `(2,2)`, `(3,1)`
and `(2,1,1)`, the coefficient bar intertwines the action of a word `w` with that of `bar w`. On the
first basis vector `e` of the figure-eight cell, `*(σ₁ e) = q⁻¹ e` and `σ₁ (* e) = q e`, so for
`q² ≠ 1` the coefficient bar does not commute with the braid action. The three actions satisfy the
relations of `H₄(q)`. -/
theorem bar_braid_every_item (σ : R →+* R) (q u2 : Rˣ)
    (hu2 : (u2 : R) = (q : R) ^ 2 + 1) (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R)) :
    (∀ (w : FreeGroup (Fin 3)) (x : Fin 2 → R),
      (fun k => σ (rho22 q u2 hu2 w x k)) =
        rho22 q u2 hu2 (braidBar w) (fun k => σ (x k))) ∧
    (∀ (u3 : Rˣ) (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1) (w : FreeGroup (Fin 3))
      (x : Fin 3 → R),
      (fun k => σ (rho31 q u2 u3 hu2 hu3 w x k)) =
          rho31 q u2 u3 hu2 hu3 (braidBar w) (fun k => σ (x k)) ∧
        (fun k => σ (rho211 q u2 u3 hu2 hu3 w x k)) =
          rho211 q u2 u3 hu2 hu3 (braidBar w) (fun k => σ (x k))) ∧
    ((fun k => σ (rho22 q u2 hu2 (FreeGroup.of 0) ![1, 0] k)) = ((q⁻¹ : Rˣ) : R) • ![1, 0] ∧
      rho22 q u2 hu2 (FreeGroup.of 0) (fun k => σ ((![1, 0] : Fin 2 → R) k)) = (q : R) • ![1, 0]) ∧
    ((q : R) ^ 2 ≠ 1 →
      ¬ ∀ (w : FreeGroup (Fin 3)) (x : Fin 2 → R),
        (fun k => σ (rho22 q u2 hu2 w x k)) = rho22 q u2 hu2 w (fun k => σ (x k)))  ∧
    IsHeckeFour q (rho22 q u2 hu2) ∧
    ∀ (u3 : Rˣ) (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1),
      IsHeckeFour q (rho31 q u2 u3 hu2 hu3) ∧ IsHeckeFour q (rho211 q u2 u3 hu2 hu3) := by
  have he : ∀ x : Fin 2 → R, rho22 q u2 hu2 (FreeGroup.of 0) x = gen22_0 q x := fun x => by
    rw [rho22, FreeGroup.lift_apply_of]; rfl
  have h1 : (fun k => σ (rho22 q u2 hu2 (FreeGroup.of 0) ![1, 0] k)) =
      ((q⁻¹ : Rˣ) : R) • ![1, 0] := by
    rw [he]; funext k; fin_cases k <;> simp [gen22_0, hσ]
  have h2 : rho22 q u2 hu2 (FreeGroup.of 0) (fun k => σ ((![1, 0] : Fin 2 → R) k)) =
      (q : R) • ![1, 0] := by
    rw [he]; funext k; fin_cases k <;> simp [gen22_0]
  refine ⟨figure_8_bar_equivariant σ q u2 hu2 hσ, fun u3 hu3 w x =>
    ⟨cell31_bar_equivariant σ q u2 u3 hu2 hu3 hσ w x,
      cell211_bar_equivariant σ q u2 u3 hu2 hu3 hσ w x⟩, ⟨h1, h2⟩, fun hq h => hq ?_,
    rho22_hecke q u2 hu2, fun u3 hu3 => ⟨rho31_hecke q u2 u3 hu2 hu3, rho211_hecke q u2 u3 hu2 hu3⟩⟩
  have e := congrFun ((h1.symm.trans (h _ _)).trans h2) 0
  have e' : ((q⁻¹ : Rˣ) : R) = q := by simpa using e
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [e'] at hqq
  rw [pow_two, hqq]

end QOU.BringsSurface.HoefsmitBarSelfDual

