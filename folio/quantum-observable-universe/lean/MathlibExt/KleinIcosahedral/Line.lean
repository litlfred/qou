/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.

# Möbius maps on the projective line

The projective line over a field `K` is Mathlib's `ℙ K (K × K)`. `mob a b c d h` is the
permutation `[x : y] ↦ [ax + by : cx + dy]` for `ad - bc ≠ 0`.
-/
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

namespace KleinIcosahedral

open LinearAlgebra.Projectivization

variable {K : Type*} [Field K]

/-- The projective line. -/
abbrev Line (K : Type*) [Field K] := ℙ K (K × K)

/-- The point `[x : y]`. -/
def pt (x y : K) (h : (x, y) ≠ (0 : K × K)) : Line K := Projectivization.mk K (x, y) h

theorem Line.ind {P : Line K → Prop} (h : ∀ x y hv, P (pt x y hv)) (p : Line K) : P p :=
  Projectivization.ind (fun v hv => h v.1 v.2 hv) p

/-- `[x : y] = [X : Y]` exactly when `xY = yX`. -/
theorem pt_eq_iff {x y X Y : K} (h : (x, y) ≠ (0 : K × K)) (H : (X, Y) ≠ (0 : K × K)) :
    pt x y h = pt X Y H ↔ x * Y = y * X := by
  unfold pt
  rw [Projectivization.mk_eq_mk_iff']
  constructor
  · rintro ⟨a, ha⟩
    simp only [Prod.smul_mk, smul_eq_mul, Prod.mk.injEq] at ha
    rw [← ha.1, ← ha.2]; ring
  · intro e
    by_cases hX : X = 0
    · have hY : Y ≠ 0 := by rintro rfl; exact H (by simp [hX])
      have hx : x = 0 := by
        have : x * Y = 0 := by rw [e, hX, mul_zero]
        exact (mul_eq_zero.mp this).resolve_right hY
      exact ⟨y / Y, by simp [hX, hx, hY]⟩
    · refine ⟨x / X, ?_⟩
      simp only [Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
      exact ⟨by field_simp, by rw [div_mul_eq_mul_div, e, mul_div_assoc, div_self hX, mul_one]⟩

/-- The linear map with rows `(a, b)` and `(c, d)`. -/
def lin (a b c d : K) : K × K →ₗ[K] K × K where
  toFun v := (a * v.1 + b * v.2, c * v.1 + d * v.2)
  map_add' v w := by ext <;> simp <;> ring
  map_smul' r v := by ext <;> simp <;> ring

theorem lin_injective {a b c d : K} (h : a * d - b * c ≠ 0) :
    Function.Injective (lin a b c d) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  rintro ⟨x, y⟩ e
  simp only [lin, LinearMap.coe_mk, AddHom.coe_mk, Prod.mk_eq_zero] at e
  have hx : (a * d - b * c) * x = 0 := by linear_combination d * e.1 - b * e.2
  have hy : (a * d - b * c) * y = 0 := by linear_combination a * e.2 - c * e.1
  exact Prod.ext ((mul_eq_zero.mp hx).resolve_left h) ((mul_eq_zero.mp hy).resolve_left h)

theorem lin_ne {a b c d : K} (h : a * d - b * c ≠ 0) {x y : K} (hv : (x, y) ≠ (0 : K × K)) :
    (a * x + b * y, c * x + d * y) ≠ (0 : K × K) := fun e =>
  hv (lin_injective h (by rw [map_zero]; exact e))

/-- The map `[x : y] ↦ [ax + by : cx + dy]`. -/
def mobFun (a b c d : K) (h : a * d - b * c ≠ 0) : Line K → Line K :=
  Projectivization.map (lin a b c d) (lin_injective h)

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
def mobius (K : Type*) [Field K] : Subgroup (Equiv.Perm (Line K)) where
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
