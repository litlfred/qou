import Mathlib.Algebra.Star.Basic
import Mathlib.Tactic.LinearCombination
import QOU.Core.AngledGluingPotential

/-!
# Framed triangulated surfaces

A closed surface made of triangles, with a direction on each side, over a commutative ring `R`.

* `Sides D`: the set `D` of sides of the triangles. `rot d` is the next side of the triangle of
  `d`, and `cross d` the same side in the triangle across it. The name `d` also stands for the
  corner opposite the side `d`, and `around e` is the next corner at the vertex of the corner `e`.
* `LinkFrame D R`: units `ν d` (the direction of the side `d`, in coordinates of its triangle) and
  `E d` (the turn at the corner `d`). The turns at each vertex multiply to `1`.
* `c d` is the change of coordinates from the triangle of `d` to that of `cross d`.
* `Parallel g`: the vector field `g` is constant in each triangle and is preserved by the changes
  of coordinates.

The functions on the corners with one value at each vertex, on the oriented sides and on the
triangles are the twisted invariants of `around`, `cross` and `rot`. Here are the maps between them;
`Submodule.mul_finrank_twistedInvariants` counts their ranks.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

/-- The sides of the triangles of a closed triangulated surface. -/
structure Sides (D : Type*) where
  /-- The next side. -/
  rot : D → D
  /-- The side from the other side. -/
  cross : D → D
  rot_rot_rot : ∀ d, rot (rot (rot d)) = d
  rot_ne : ∀ d, rot d ≠ d
  cross_cross : ∀ d, cross (cross d) = d
  cross_ne : ∀ d, cross d ≠ d

namespace Sides

variable {D : Type*} (S : Sides D)

/-- The next corner at the same vertex. -/
def around (e : D) : D := S.rot (S.cross (S.rot e))

/-- The side of exit of a normal curve that enters through `d` and turns by `b`. -/
def exit (b : Bool) (d : D) : D := if b then S.rot d else S.rot (S.rot d)

/-- The next side of entry. -/
def move (b : Bool) (d : D) : D := S.cross (S.exit b d)

theorem rot_bijective : Function.Bijective S.rot :=
  ⟨fun a b h => by rw [← S.rot_rot_rot a, h, S.rot_rot_rot], fun d => ⟨_, S.rot_rot_rot d⟩⟩

theorem cross_bijective : Function.Bijective S.cross :=
  ⟨fun a b h => by rw [← S.cross_cross a, h, S.cross_cross], fun d => ⟨_, S.cross_cross d⟩⟩

theorem around_injective : Function.Injective S.around :=
  S.rot_bijective.1.comp (S.cross_bijective.1.comp S.rot_bijective.1)

theorem move_injective (b : Bool) : Function.Injective (S.move b) := by
  cases b
  · exact S.cross_bijective.1.comp (S.rot_bijective.1.comp S.rot_bijective.1)
  · exact S.cross_bijective.1.comp S.rot_bijective.1

theorem rot_rot_ne (d : D) : S.rot (S.rot d) ≠ d := fun e =>
  S.rot_ne d ((congrArg S.rot e).symm.trans (S.rot_rot_rot d))

/-- Let `ω` change sign from one copy of a side to the other, and let `z` give the ratios of the
values of `ω` in a triangle. Then the values of `z` along a curve multiply to a ratio of `ω`. -/
theorem prod_turn {R : Type*} [CommRing R] {ω z : D → Rˣ} (h1 : ∀ d, ω (S.cross d) = -ω d)
    (h2 : ∀ d, z (S.rot (S.rot d)) * ω d = -ω (S.rot d)) (d : D) (b : ℕ → Bool) (N : ℕ) :
    (∏ j ∈ Finset.range N, z (S.exit (!b j) (walk S.move d b j)) ^ sgn (b j)) * ω d =
      ω (walk S.move d b N) := by
  have step : ∀ (b : Bool) (d : D), z (S.exit (!b) d) ^ sgn b * ω d = ω (S.move b d) := by
    intro b d
    rw [move, h1]
    cases b
    · have := h2 (S.rot (S.rot d))
      rw [S.rot_rot_rot] at this
      simp only [exit, sgn, Bool.not_false, if_true, Bool.false_eq_true, if_false]
      rw [zpow_neg_one, inv_mul_eq_iff_eq_mul, mul_neg, this, neg_neg, S.rot_rot_rot]
    · simp only [exit, sgn, Bool.not_true, if_true, Bool.false_eq_true, if_false]
      rw [zpow_one, h2]
  induction N with
  | zero => simp [walk]
  | succ N ih => rw [Finset.prod_range_succ, mul_right_comm, ih, walk, ← step, mul_comm]

/-- The part of the surface that is closed under the moves. -/
def restrict (P : D → Prop) (h1 : ∀ d, P d → P (S.rot d)) (h2 : ∀ d, P d → P (S.cross d)) :
    Sides {d // P d} where
  rot d := ⟨S.rot d, h1 _ d.2⟩
  cross d := ⟨S.cross d, h2 _ d.2⟩
  rot_rot_rot d := Subtype.ext (S.rot_rot_rot d)
  rot_ne d h := S.rot_ne d (congrArg Subtype.val h)
  cross_cross d := Subtype.ext (S.cross_cross d)
  cross_ne d h := S.cross_ne d (congrArg Subtype.val h)

theorem restrict_iterate {P : D → Prop} (h1 : ∀ d, P d → P (S.rot d))
    (h2 : ∀ d, P d → P (S.cross d)) (j : ℕ) (e : {d // P d}) :
    ((S.restrict P h1 h2).around^[j] e).1 = S.around^[j] e.1 :=
  (Function.Semiconj.iterate_right (f := Subtype.val) (ga := (S.restrict P h1 h2).around)
    (gb := S.around) (fun _ => rfl) j) e

theorem restrict_minimalPeriod {P : D → Prop} (h1 : ∀ d, P d → P (S.rot d))
    (h2 : ∀ d, P d → P (S.cross d)) (e : {d // P d}) :
    Function.minimalPeriod (S.restrict P h1 h2).around e = Function.minimalPeriod S.around e.1 :=
  minimalPeriod_eq_of_injective Subtype.val_injective (fun _ => rfl) e

end Sides

/-- A triangulated surface with directions `ν` of the sides and turns `E` at the corners. -/
structure LinkFrame (D : Type*) (R : Type*) [CommRing R] extends Sides D where
  /-- The direction of a side. -/
  ν : D → Rˣ
  /-- The turn at a corner. -/
  E : D → Rˣ
  ν_rot : ∀ d, ν (rot d) * E (rot (rot d)) = -ν d
  vertex : ∀ e, ∏ j ∈ Finset.range (Function.minimalPeriod toSides.around e),
    E (toSides.around^[j] e) = 1

namespace LinkFrame

variable {D : Type*} {R : Type*} [CommRing R] (F : LinkFrame D R)

/-- The change of coordinates across a side. -/
def c (d : D) : Rˣ := -(F.ν (F.cross d) * (F.ν d)⁻¹)

/-- **A parallel vector field.** -/
def Parallel (g : D → R) : Prop :=
  (∀ d, g (F.rot d) = g d) ∧ ∀ d, g (F.cross d) = F.c d * g d

theorem c_cross (d : D) : F.c (F.cross d) = (F.c d)⁻¹ := by
  rw [eq_inv_iff_mul_eq_one, c, c, F.cross_cross, neg_mul_neg]
  group

theorem ν_cross (d : D) : F.ν (F.cross d) = -(F.c d * F.ν d) := by
  rw [c, neg_mul, neg_neg, inv_mul_cancel_right]

/-- The direction of the side that starts at the corner `e`, seen in the next triangle. -/
theorem ν_around (e : D) : F.ν (F.rot (F.rot (F.around e))) =
    F.c (F.rot e) * (F.ν (F.rot (F.rot e)) * F.E e) := by
  have h := F.ν_rot (F.rot e)
  rw [F.rot_rot_rot] at h
  rw [Sides.around, F.rot_rot_rot, F.ν_cross, h, mul_neg]

/-- The jump of a function on the triangles across a side. -/
def jump (g : D → R) (d : D) : R := g d - ((F.c d)⁻¹ : Rˣ) * g (F.cross d)

theorem jump_cross (g : D → R) (d : D) : F.jump g (F.cross d) = -(F.c d * F.jump g d) := by
  rw [jump, jump, F.cross_cross, F.c_cross, inv_inv]
  linear_combination -g (F.cross d) * (F.c d).mul_inv

/-- The differences along the sides of a function on the vertices. -/
theorem sideDiff_cross {f : D → R} (hf : ∀ e, f (F.around e) = F.c (F.rot e) * f e) (d : D) :
    f (F.rot (F.rot (F.cross d))) - f (F.rot (F.cross d)) =
      -(F.c d * (f (F.rot (F.rot d)) - f (F.rot d))) := by
  have a : ∀ d, f (F.rot (F.cross d)) = F.c d * f (F.rot (F.rot d)) := fun d => by
    have := hf (F.rot (F.rot d))
    rwa [Sides.around, F.rot_rot_rot] at this
  have b := a (F.cross d)
  rw [F.cross_cross, F.c_cross, Units.eq_inv_mul_iff_mul_eq] at b
  rw [a, ← b]
  ring

/-- A function with one value at each vertex and no differences along the sides is parallel. -/
theorem parallel_of_sideDiff {f : D → R} (hf : ∀ e, f (F.around e) = F.c (F.rot e) * f e)
    (h0 : ∀ d, f (F.rot (F.rot d)) = f (F.rot d)) : F.Parallel f := by
  have h1 : ∀ d, f (F.rot d) = f d := fun d => by
    have := h0 (F.rot (F.rot d))
    rwa [F.rot_rot_rot, F.rot_rot_rot] at this
  refine ⟨h1, fun d => ?_⟩
  have := hf (F.rot (F.rot d))
  rwa [Sides.around, F.rot_rot_rot, h1, h1, h1] at this

/-- A function on the triangles is parallel if the sums of its jumps vanish. -/
theorem parallel_of_jump [Fintype D] [StarRing R] [NoZeroDivisors R] [CharZero R]
    (hpos : ∀ g : D → R, ∑ d, star (g d) * g d = 0 → g = 0)
    (hν : ∀ d, star (F.ν d : R) * F.ν d = 1) {g : D → R} (hg : ∀ d, g (F.rot d) = g d)
    (h : ∀ d, F.jump g d + F.jump g (F.rot d) + F.jump g (F.rot (F.rot d)) = 0) : F.Parallel g := by
  have hc : ∀ d, star (F.c d : R) * F.c d = 1 := fun d => by
    have e : (F.ν (F.cross d) : R) = -(F.c d * F.ν d) := by rw [F.ν_cross]; simp
    have := hν (F.cross d)
    rw [e, star_neg, star_mul] at this
    linear_combination this - star (F.c d : R) * F.c d * hν d
  have e0 : ∑ d, star (g d) * F.jump g d = 0 := by
    have e1 := F.rot_bijective.sum_comp fun d => star (g d) * F.jump g d
    have e2 := F.rot_bijective.sum_comp fun d => star (g (F.rot d)) * F.jump g (F.rot d)
    have e3 : ∑ d, star (g d) *
        (F.jump g d + F.jump g (F.rot d) + F.jump g (F.rot (F.rot d))) = 0 := by simp [h]
    simp only [mul_add, Finset.sum_add_distrib] at e3
    simp only [hg] at e1 e2
    rw [e1] at e2
    rw [e1, e2] at e3
    have : (3 : R) * ∑ d, star (g d) * F.jump g d = 0 := by linear_combination e3
    exact (mul_eq_zero.1 this).resolve_left (by norm_num)
  have e4 : ∑ d, star (((F.c d)⁻¹ : Rˣ) * g (F.cross d)) * F.jump g d = 0 := by
    rw [← F.cross_bijective.sum_comp, ← neg_eq_zero, ← Finset.sum_neg_distrib, ← e0]
    refine Finset.sum_congr rfl fun d _ => ?_
    rw [F.jump_cross, F.cross_cross, F.c_cross, inv_inv, star_mul]
    linear_combination star (g d) * F.jump g d * hc d
  have e5 := hpos (F.jump g) (by
    rw [← sub_zero (0 : R)]
    nth_rewrite 1 [← e0]
    rw [← e4, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun d _ => ?_
    nth_rewrite 1 [jump]
    rw [star_sub, sub_mul])
  refine ⟨hg, fun d => ?_⟩
  have := congrFun e5 d
  rw [Pi.zero_apply, jump, sub_eq_zero] at this
  rw [this, Units.mul_inv_cancel_left]

/-- The changes of coordinates around a vertex multiply to `1`. -/
theorem prod_c (e : D) :
    ∏ j ∈ Finset.range (Function.minimalPeriod F.around e), F.c (F.rot (F.around^[j] e)) = 1 := by
  have k : ∀ N, F.ν (F.rot (F.rot (F.around^[N] e))) =
      (∏ j ∈ Finset.range N, F.c (F.rot (F.around^[j] e))) *
        (F.ν (F.rot (F.rot e)) * ∏ j ∈ Finset.range N, F.E (F.around^[j] e)) := by
    intro N
    induction N with
    | zero => simp
    | succ N ih =>
      rw [Function.iterate_succ_apply', F.ν_around, ih, Finset.prod_range_succ,
        Finset.prod_range_succ]
      ac_rfl
  have := k (Function.minimalPeriod F.around e)
  rw [Function.iterate_minimalPeriod, F.vertex, mul_one] at this
  exact mul_eq_right.1 this.symm

theorem ν_move (b : Bool) (d : D) : F.ν (F.move b d) * F.E (F.exit (!b) d) ^ sgn b =
    F.c (F.exit b d) * F.ν d := by
  cases b
  · have h := F.ν_rot (F.rot (F.rot d))
    rw [F.rot_rot_rot] at h
    simp only [Sides.move, Sides.exit, sgn, F.ν_cross, Bool.not_false, if_true,
      Bool.false_eq_true, if_false]
    rw [← mul_neg, ← h, zpow_neg_one, ← mul_assoc, mul_inv_cancel_right]
  · have h := F.ν_rot d
    simp only [Sides.move, Sides.exit, sgn, F.ν_cross, Bool.not_true, if_true,
      Bool.false_eq_true, if_false]
    rw [zpow_one, neg_mul, mul_assoc, h, mul_neg, neg_neg]

variable {F}

theorem Parallel.move {g : D → R} (hg : F.Parallel g) (b : Bool) (d : D) :
    g (F.move b d) = F.c (F.exit b d) * g d := by
  rw [Sides.move, hg.2]
  cases b
  · simp only [Sides.exit, Bool.false_eq_true, if_false, hg.1]
  · simp only [Sides.exit, if_true, hg.1]

/-- The direction of the side of entry, compared with a parallel vector field. -/
theorem Parallel.along {g : D → R} (hg : F.Parallel g) (d : D) (b : ℕ → Bool) (N : ℕ) :
    ((F.ν (walk F.move d b N) * ∏ j ∈ Finset.range N,
      F.E (F.exit (!b j) (walk F.move d b j)) ^ sgn (b j) : Rˣ) : R) * g d =
      F.ν d * g (walk F.move d b N) := by
  induction N with
  | zero => simp [walk]
  | succ N ih =>
    rw [walk, hg.move, Finset.prod_range_succ, mul_left_comm, F.ν_move (b N), ← mul_assoc,
      ← mul_assoc]
    push_cast at ih ⊢
    linear_combination (F.c (F.exit (b N) (walk F.move d b N)) : R) * ih

/-- **The rotational holonomy of a closed normal curve is trivial**, if there is a parallel vector
field that is not `0` on the part of the surface that the curve can reach. -/
theorem rotation_trivial [NoZeroDivisors R] {g : D → R} (hg : F.Parallel g) {d : D} (hd : g d ≠ 0)
    {b : ℕ → Bool} {N : ℕ} (hc : walk F.move d b N = d) :
    ∏ j ∈ Finset.range N, F.E (F.exit (!b j) (walk F.move d b j)) ^ sgn (b j) = 1 := by
  have k := hg.along d b N
  rw [hc] at k
  have := Units.ext (mul_right_cancel₀ hd k)
  exact mul_eq_left.1 this

/-- Along the moves a parallel vector field changes by units. -/
theorem Parallel.eq_zero {g : D → R} (hg : F.Parallel g) {d e : D} {W : R}
    (h : Reach F.move (fun _ _ => (0 : R)) d e W) (hd : g d = 0) : g e = 0 := by
  induction h with
  | refl => exact hd
  | step b _ ih => rw [hg.move, ih, mul_zero]

variable (F)

/-- The part of the framed surface that is closed under the moves. -/
def restrict (P : D → Prop) (h1 : ∀ d, P d → P (F.rot d)) (h2 : ∀ d, P d → P (F.cross d)) :
    LinkFrame {d // P d} R where
  toSides := F.toSides.restrict P h1 h2
  ν d := F.ν d
  E d := F.E d
  ν_rot d := F.ν_rot d
  vertex e := by
    rw [F.toSides.restrict_minimalPeriod h1 h2, ← F.vertex e]
    exact Finset.prod_congr rfl fun j _ => congrArg F.E (F.toSides.restrict_iterate h1 h2 j e)

end LinkFrame

end QOU.Core.AngledGluing
