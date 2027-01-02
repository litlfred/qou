import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Group.Commutator
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Monoid.Unbundled.Pow
import Mathlib.Data.List.OfFn
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Group
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Abel

/-!
# Holonomy round one tile, and what a twisted trace sees of it

* `twisted_trace_commutator`: if `T (a b) = T (b σ(a))`, then `T (a b - b a) = T (b (σ(a) - a))`.
  The twisted trace of an ordinary commutator is the trace of the step difference of `σ`.
* `twisted_trace_twisted_commutator`: it kills the twisted commutator `a b - b σ(a)`.
* `tile_unipotent`: the commutator of two steps `1 + s E`, `1 + s F` in full.
* `tile_quantum_trace`: its trace weighted by `q, t` exceeds `q + t` by `2 ħ (q + t - 2)`
  when `s = ħ = 1 - t`.
* `crossing_tile`: the commutator of two crossings is `y⁻¹ x`.
* `full_twist_tile`: the commutator of two full twists is `(x y⁻¹)³`, the Borromean braid.
* `hecke_tile`: with `x² = h x + 1`, full twists fail to commute by `h²` times what crossings do.
* `central_tile`: if 24 equal central tiles close up to a product of commutators, their value has
  24th power one in every commutative quotient; `central_tile_nonneg`: so it is
  `1` if it is a nonnegative element of a linearly ordered ring.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.TileHolonomy

section Trace
variable {A S : Type*} [Ring A] [AddCommGroup S]

theorem twisted_trace_commutator (T : A →+ S) (σ : A → A)
    (hT : ∀ a b, T (a * b) = T (b * σ a)) (a b : A) :
    T (a * b - b * a) = T (b * (σ a - a)) := by
  rw [mul_sub, map_sub, map_sub, hT]

theorem twisted_trace_twisted_commutator (T : A →+ S) (σ : A → A)
    (hT : ∀ a b, T (a * b) = T (b * σ a)) (a b : A) :
    T (a * b - b * σ a) = 0 := by
  rw [map_sub, hT, sub_self]

/-- `s` commutes with `E` and `F`; `1 - s E` is the inverse of `1 + s E` when `E² = 0`. -/
theorem tile_unipotent (s : A) {E F : A} (hsE : s * E = E * s) (hsF : s * F = F * s)
    (hE : E * E = 0) (hF : F * F = 0) (hEF : E * F * E = E) (hFE : F * E * F = F) :
    (1 + s * E) * (1 + s * F) * (1 - s * E) * (1 - s * F) =
      1 + s ^ 2 * (E * F - F * E) + s ^ 3 * (F - E) + s ^ 4 * (E * F) := by
  have cE : ∀ x, E * (s * x) = s * (E * x) := fun x => by rw [← mul_assoc, ← hsE, mul_assoc]
  have cF : ∀ x, F * (s * x) = s * (F * x) := fun x => by rw [← mul_assoc, ← hsF, mul_assoc]
  have hEF' : E * (F * E) = E := by rw [← mul_assoc, hEF]
  have hFE' : F * (E * F) = F := by rw [← mul_assoc, hFE]
  simp only [mul_add, add_mul, mul_sub, sub_mul, one_mul, mul_one, mul_assoc, cE, cF, hE, hF,
    hEF', hFE', mul_zero, zero_mul, pow_succ, pow_zero]
  abel

end Trace

section Scalars
variable {R : Type*} [CommRing R]

/-- `E F` has weights `(1, 0)` and `F E` has `(0, 1)`; `E`, `F` have none on the diagonal. -/
theorem tile_quantum_trace {q t : R} (h : q * t = 1) :
    q * (1 + (1 - t) ^ 2 + (1 - t) ^ 4) + t * (1 - (1 - t) ^ 2) - (q + t) =
      2 * (1 - t) * (q + t - 2) := by
  linear_combination (t ^ 3 - 4 * t ^ 2 + 7 * t - 4) * h

end Scalars

section Braid
variable {G : Type*} [Group G]

theorem crossing_tile {x y : G} (h : x * y * x = y * x * y) :
    x * y * x⁻¹ * y⁻¹ = y⁻¹ * x := by
  have : y * (x * y) = x * y * x := by rw [h, mul_assoc]
  have h2 : x * y = y⁻¹ * (x * y * x) := by rw [← this, inv_mul_cancel_left]
  calc x * y * x⁻¹ * y⁻¹ = y⁻¹ * (x * y * x) * x⁻¹ * y⁻¹ := by rw [← h2]
    _ = y⁻¹ * x := by group

theorem full_twist_tile {x y : G} (h : x * y * x = y * x * y) :
    x ^ 2 * y ^ 2 * (x ^ 2)⁻¹ * (y ^ 2)⁻¹ = (x * y⁻¹) ^ 3 := by
  have hh : y⁻¹ * (x * y * x) = x * y := by rw [h, mul_assoc y x y, inv_mul_cancel_left]
  have key : (x * y⁻¹) ^ 3 * (y ^ 2 * x ^ 2) = x ^ 2 * y ^ 2 := by
    calc (x * y⁻¹) ^ 3 * (y ^ 2 * x ^ 2) = x * y⁻¹ * x * (y⁻¹ * (x * y * x)) * x := by
          simp only [pow_succ, pow_zero, one_mul, mul_assoc, inv_mul_cancel_left]
      _ = x * y⁻¹ * x * (x * y * x) := by rw [hh]; simp only [mul_assoc]
      _ = x * (y⁻¹ * (x * y * x)) * y := by rw [h]; simp only [← h, mul_assoc]
      _ = x ^ 2 * y ^ 2 := by rw [hh]; simp only [pow_succ, pow_zero, one_mul, mul_assoc]
  rw [mul_assoc, ← mul_inv_rev, ← key, mul_inv_cancel_right]

theorem central_tile {A : Type*} [CommGroup A] (f : G →* A) (c : G) (a b : Fin 4 → G)
    (h : c ^ 24 = (List.ofFn fun j => a j * b j * (a j)⁻¹ * (b j)⁻¹).prod) : f c ^ 24 = 1 := by
  rw [← map_pow, h, map_list_prod]
  refine List.prod_eq_one fun x hx => ?_
  simp only [List.map_ofFn, List.mem_ofFn, Function.comp] at hx
  obtain ⟨j, rfl⟩ := hx
  simp only [map_mul, map_inv]
  rw [mul_comm (f (a j)), mul_inv_cancel_right, mul_inv_cancel]

theorem central_tile_nonneg {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {c : R} (hc : 0 ≤ c) (h : c ^ 24 = 1) : c = 1 :=
  (pow_eq_one_iff_of_nonneg hc (by norm_num)).1 h

end Braid

theorem hecke_tile {A : Type*} [Ring A] {h x y : A} (hhx : h * x = x * h) (hhy : h * y = y * h)
    (hx : x * x = h * x + 1) (hy : y * y = h * y + 1) :
    x * x * (y * y) - y * y * (x * x) = h ^ 2 * (x * y - y * x) := by
  have e1 : x * (h * y) = h * (x * y) := by rw [← mul_assoc, ← hhx, mul_assoc]
  have e2 : y * (h * x) = h * (y * x) := by rw [← mul_assoc, ← hhy, mul_assoc]
  rw [hx, hy]
  simp only [mul_add, add_mul, mul_sub, mul_one, one_mul, mul_assoc, e1, e2, pow_two]
  abel

end QOU.BringsSurface.TileHolonomy
