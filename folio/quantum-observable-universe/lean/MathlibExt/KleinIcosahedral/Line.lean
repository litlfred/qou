/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.

# Möbius maps on the projective line

Let `K` be an integral domain. A point of `Line K` is a class of pairs `(x, y) ≠ (0, 0)` in `K`,
where `(x, y)` and `(X, Y)` are the same point when `xY = yX`. Over a field this is the projective
line `ℙ¹(K)`; over a domain it is the projective line of the field of fractions, described without
fractions.

`mob a b c d h` is the permutation `[x : y] ↦ [ax + by : cx + dy]` for `ad - bc ≠ 0`.
-/
import Mathlib.Algebra.Ring.Prod
import Mathlib.Algebra.Group.Subgroup.Defs
import Mathlib.Algebra.Group.End
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace KleinIcosahedral

variable {K : Type*} [CommRing K] [IsDomain K]

theorem line_trans {x y X Y x' y' : K} (h : (X, Y) ≠ (0 : K × K)) (h₁ : x * Y = y * X)
    (h₂ : X * y' = Y * x') : x * y' = y * x' := by
  by_cases hX : X = 0
  · have hY : Y ≠ 0 := by rintro rfl; exact h (by rw [hX]; rfl)
    apply mul_left_cancel₀ hY
    linear_combination y' * h₁ + y * h₂
  · apply mul_left_cancel₀ hX
    linear_combination x' * h₁ + x * h₂

/-- Pairs other than `(0, 0)`, up to proportionality. -/
def lineSetoid (K : Type*) [CommRing K] [IsDomain K] : Setoid {v : K × K // v ≠ 0} where
  r v w := v.1.1 * w.1.2 = v.1.2 * w.1.1
  iseqv := ⟨fun _ => mul_comm _ _, fun {v w} h => by linear_combination -h,
    fun {_ w _} h₁ h₂ => line_trans w.2 h₁ h₂⟩

/-- The projective line. -/
def Line (K : Type*) [CommRing K] [IsDomain K] := Quotient (lineSetoid K)

/-- The point `[x : y]`. -/
def pt (x y : K) (h : (x, y) ≠ (0 : K × K)) : Line K := Quotient.mk (lineSetoid K) ⟨(x, y), h⟩

theorem Line.ind {P : Line K → Prop} (h : ∀ x y hv, P (pt x y hv)) (p : Line K) : P p :=
  Quotient.inductionOn p fun v => h v.1.1 v.1.2 v.2

/-- `[x : y] = [X : Y]` exactly when `xY = yX`. -/
theorem pt_eq_iff {x y X Y : K} (h : (x, y) ≠ (0 : K × K)) (H : (X, Y) ≠ (0 : K × K)) :
    pt x y h = pt X Y H ↔ x * Y = y * X :=
  Quotient.eq (r := lineSetoid K)

/-- Two points with proportional coordinates are equal. -/
theorem pt_congr {x y X Y : K} {h : (x, y) ≠ (0 : K × K)} {H : (X, Y) ≠ (0 : K × K)}
    (e : x * Y = y * X) : pt x y h = pt X Y H := (pt_eq_iff h H).mpr e

theorem lin_ne {a b c d : K} (h : a * d - b * c ≠ 0) {x y : K} (hv : (x, y) ≠ (0 : K × K)) :
    (a * x + b * y, c * x + d * y) ≠ (0 : K × K) := fun e => by
  simp only [Prod.mk_eq_zero] at e
  have hx : (a * d - b * c) * x = 0 := by linear_combination d * e.1 - b * e.2
  have hy : (a * d - b * c) * y = 0 := by linear_combination a * e.2 - c * e.1
  exact hv (Prod.ext ((mul_eq_zero.mp hx).resolve_left h) ((mul_eq_zero.mp hy).resolve_left h))

/-- The map `[x : y] ↦ [ax + by : cx + dy]`. -/
def mobFun (a b c d : K) (h : a * d - b * c ≠ 0) : Line K → Line K :=
  Quotient.lift (fun v => pt (a * v.1.1 + b * v.1.2) (c * v.1.1 + d * v.1.2) (lin_ne h v.2))
    fun v w (e : v.1.1 * w.1.2 = v.1.2 * w.1.1) =>
      pt_congr (by linear_combination (a * d - b * c) * e)

theorem mobFun_pt {a b c d : K} (h : a * d - b * c ≠ 0) (x y : K) (hv : (x, y) ≠ (0 : K × K)) :
    mobFun a b c d h (pt x y hv) = pt (a * x + b * y) (c * x + d * y) (lin_ne h hv) := rfl

/-- The Möbius permutation `[x : y] ↦ [ax + by : cx + dy]` of the projective line. -/
def mob (a b c d : K) (h : a * d - b * c ≠ 0) : Equiv.Perm (Line K) where
  toFun := mobFun a b c d h
  invFun := mobFun d (-b) (-c) a (by intro e; apply h; linear_combination e)
  left_inv := Line.ind fun x y hv => by
    rw [mobFun_pt, mobFun_pt, pt_eq_iff]; ring
  right_inv := Line.ind fun x y hv => by
    rw [mobFun_pt, mobFun_pt, pt_eq_iff]; ring

theorem mob_pt {a b c d : K} (h : a * d - b * c ≠ 0) (x y : K) (hv : (x, y) ≠ (0 : K × K)) :
    mob a b c d h (pt x y hv) = pt (a * x + b * y) (c * x + d * y) (lin_ne h hv) := rfl

/-- The permutations of the projective line that are Möbius maps form a subgroup. -/
def mobius (K : Type*) [CommRing K] [IsDomain K] : Subgroup (Equiv.Perm (Line K)) where
  carrier := {f | ∃ a b c d h, f = mob a b c d h}
  one_mem' := ⟨1, 0, 0, 1, by simp, Equiv.ext <| Line.ind fun x y hv => by
    rw [mob_pt, Equiv.Perm.one_apply, pt_eq_iff]; ring⟩
  mul_mem' := by
    rintro _ _ ⟨a, b, c, d, h, rfl⟩ ⟨a', b', c', d', h', rfl⟩
    refine ⟨a * a' + b * c', a * b' + b * d', c * a' + d * c', c * b' + d * d', ?_, ?_⟩
    · have := mul_ne_zero h h'
      intro e; apply this; linear_combination e
    · refine Equiv.ext <| Line.ind fun x y hv => ?_
      rw [Equiv.Perm.mul_apply, mob_pt, mob_pt, mob_pt, pt_eq_iff]; ring
  inv_mem' := by
    rintro _ ⟨a, b, c, d, h, rfl⟩
    exact ⟨d, -b, -c, a, by intro e; apply h; linear_combination e, Equiv.ext fun _ => rfl⟩

end KleinIcosahedral
