import Mathlib.Algebra.Star.Basic
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.LinearAlgebra.Trace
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

Spaces of functions on the corners, with their ranks as traces:

* `vertexFns`: functions with one value at each vertex, up to the changes of coordinates;
* `sideFns`: functions on the oriented sides, of rank half the number of corners;
* `triangleFns`: functions on the triangles, of rank a third of the number of corners.

`vertex_count` gives the rank of `vertexFns` from weights on the corners. This count takes the
place of the Euler characteristic.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open Module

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

/-- The functions with one value at each vertex. -/
def vertexFns : Submodule R (D → R) where
  carrier := {f | ∀ e, f (F.around e) = F.c (F.rot e) * f e}
  add_mem' {f g} hf hg e := by
    simp only [Set.mem_setOf_eq] at hf hg
    simp only [Pi.add_apply, hf e, hg e, mul_add]
  zero_mem' e := by simp
  smul_mem' a f hf e := by
    simp only [Set.mem_setOf_eq] at hf
    simp only [Pi.smul_apply, smul_eq_mul, hf e]
    ring

/-- The functions on the oriented sides. -/
def sideFns : Submodule R (D → R) where
  carrier := {f | ∀ d, f (F.cross d) = -(F.c d * f d)}
  add_mem' {f g} hf hg e := by
    simp only [Set.mem_setOf_eq] at hf hg
    simp only [Pi.add_apply, hf e, hg e]
    ring
  zero_mem' e := by simp
  smul_mem' a f hf e := by
    simp only [Set.mem_setOf_eq] at hf
    simp only [Pi.smul_apply, smul_eq_mul, hf e]
    ring

/-- The functions on the triangles. -/
def triangleFns : Submodule R (D → R) where
  carrier := {f | ∀ d, f (F.rot d) = f d}
  add_mem' {f g} hf hg e := by
    simp only [Set.mem_setOf_eq] at hf hg
    simp only [Pi.add_apply, hf e, hg e]
  zero_mem' e := by simp
  smul_mem' a f hf e := by
    simp only [Set.mem_setOf_eq] at hf
    simp only [Pi.smul_apply, smul_eq_mul, hf e]

/-- The sum over the sides of a triangle. -/
def triangleSum : (D → R) →ₗ[R] (D → R) :=
  LinearMap.id + LinearMap.funLeft R R F.rot + LinearMap.funLeft R R (F.rot ∘ F.rot)

theorem triangleSum_apply (f : D → R) (d : D) :
    F.triangleSum f d = f d + f (F.rot d) + f (F.rot (F.rot d)) := rfl

/-- The differences along the sides of a triangle. -/
def sideDiff : (D → R) →ₗ[R] (D → R) :=
  LinearMap.funLeft R R (F.rot ∘ F.rot) - LinearMap.funLeft R R F.rot

theorem sideDiff_apply (f : D → R) (d : D) :
    F.sideDiff f d = f (F.rot (F.rot d)) - f (F.rot d) := rfl

/-- The jump of a function on the triangles across the sides. -/
def jump : (D → R) →ₗ[R] (D → R) :=
  LinearMap.id - LinearMap.pi fun d => ((F.c d)⁻¹ : Rˣ).1 • LinearMap.proj (F.cross d)

theorem jump_apply (g : D → R) (d : D) :
    F.jump g d = g d - ((F.c d)⁻¹ : Rˣ) * g (F.cross d) := rfl

theorem jump_mem (g : D → R) : F.jump g ∈ F.sideFns := fun d => by
  rw [jump_apply, jump_apply, F.cross_cross, F.c_cross, inv_inv]
  linear_combination -g (F.cross d) * (F.c d).mul_inv

theorem triangleSum_mem (f : D → R) : F.triangleSum f ∈ F.triangleFns := fun d => by
  simp only [triangleSum_apply, F.rot_rot_rot]
  ring

theorem sideDiff_mem {f : D → R} (hf : f ∈ F.vertexFns) : F.sideDiff f ∈ F.sideFns := fun d => by
  have hf : ∀ e, f (F.around e) = F.c (F.rot e) * f e := hf
  have a : ∀ d, f (F.rot (F.cross d)) = F.c d * f (F.rot (F.rot d)) := fun d => by
    have := hf (F.rot (F.rot d))
    rwa [Sides.around, F.rot_rot_rot] at this
  have b := a (F.cross d)
  rw [F.cross_cross, F.c_cross, Units.eq_inv_mul_iff_mul_eq] at b
  rw [sideDiff_apply, sideDiff_apply, a, ← b]
  ring

theorem triangleSum_sideDiff (f : D → R) : F.triangleSum (F.sideDiff f) = 0 := by
  ext d
  simp only [triangleSum_apply, sideDiff_apply, F.rot_rot_rot, Pi.zero_apply]
  ring

/-- A function with one value at each vertex and no differences along the sides is parallel. -/
theorem parallel_of_sideDiff {f : D → R} (hf : f ∈ F.vertexFns) (h : F.sideDiff f = 0) :
    F.Parallel f := by
  have h0 : ∀ d, f (F.rot (F.rot d)) = f (F.rot d) := fun d => sub_eq_zero.1 (congrFun h d)
  have h1 : ∀ d, f (F.rot d) = f d := fun d => by
    have := h0 (F.rot (F.rot d))
    rwa [F.rot_rot_rot, F.rot_rot_rot] at this
  refine ⟨h1, fun d => ?_⟩
  have hf : ∀ e, f (F.around e) = F.c (F.rot e) * f e := hf
  have := hf (F.rot (F.rot d))
  rwa [Sides.around, F.rot_rot_rot, h1, h1, h1] at this

/-- A function on the triangles is parallel if the sums of its jumps vanish. -/
theorem parallel_of_triangleSum_jump [Fintype D] [StarRing R] [IsDomain R] [CharZero R]
    (hpos : ∀ g : D → R, ∑ d, star (g d) * g d = 0 → g = 0)
    (hν : ∀ d, star (F.ν d : R) * F.ν d = 1) {g : D → R} (hg : ∀ d, g (F.rot d) = g d)
    (h : F.triangleSum (F.jump g) = 0) : F.Parallel g := by
  have hc : ∀ d, star (F.c d : R) * F.c d = 1 := fun d => by
    have e : (F.ν (F.cross d) : R) = -(F.c d * F.ν d) := by rw [F.ν_cross]; simp
    have := hν (F.cross d)
    rw [e, star_neg, star_mul] at this
    linear_combination this - star (F.c d : R) * F.c d * hν d
  have e0 : ∑ d, star (g d) * F.jump g d = 0 := by
    have e1 := F.rot_bijective.sum_comp fun d => star (g d) * F.jump g d
    have e2 := F.rot_bijective.sum_comp fun d => star (g (F.rot d)) * F.jump g (F.rot d)
    have e3 : ∑ d, star (g d) * F.triangleSum (F.jump g) d = 0 := by simp [h]
    simp only [triangleSum_apply, mul_add, Finset.sum_add_distrib] at e3
    simp only [hg] at e1 e2
    rw [e1] at e2
    rw [e1, e2] at e3
    have : (3 : R) * ∑ d, star (g d) * F.jump g d = 0 := by linear_combination e3
    exact (mul_eq_zero.1 this).resolve_left (by norm_num)
  have e4 : ∑ d, star (((F.c d)⁻¹ : Rˣ) * g (F.cross d)) * F.jump g d = 0 := by
    rw [← F.cross_bijective.sum_comp, ← neg_eq_zero, ← Finset.sum_neg_distrib, ← e0]
    refine Finset.sum_congr rfl fun d _ => ?_
    have : F.jump g (F.cross d) = -(F.c d * F.jump g d) := F.jump_mem g d
    rw [this, F.cross_cross, F.c_cross, inv_inv, star_mul]
    linear_combination star (g d) * F.jump g d * hc d
  have e5 := hpos (F.jump g) (by
    rw [← sub_zero (0 : R)]
    nth_rewrite 1 [← e0]
    rw [← e4, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun d _ => ?_
    nth_rewrite 1 [jump_apply]
    rw [star_sub, sub_mul])
  refine ⟨hg, fun d => ?_⟩
  have := congrFun e5 d
  rw [Pi.zero_apply, jump_apply, sub_eq_zero] at this
  rw [this, Units.mul_inv_cancel_left]

section Rank

variable [IsDomain R] [IsPrincipalIdealRing R] [Fintype D] [DecidableEq D]

/-- If `P` maps into `S` and is multiplication by `k` on `S`, then its trace is `k` times the rank
of `S`. -/
theorem mul_finrank_eq_sum (k : R) (P : (D → R) →ₗ[R] (D → R)) (S : Submodule R (D → R))
    (h1 : ∀ f, P f ∈ S) (h2 : ∀ f ∈ S, P f = k • f) :
    k * finrank R S = ∑ e, P (Pi.single e 1) e := by
  have h := LinearMap.trace_comp_comm' (P.codRestrict S h1) S.subtype
  have e : P.codRestrict S h1 ∘ₗ S.subtype = k • (LinearMap.id : S →ₗ[R] S) := by
    ext f : 1
    exact Subtype.ext (h2 f f.2)
  rw [e, map_smul, LinearMap.trace_id, smul_eq_mul, LinearMap.subtype_comp_codRestrict] at h
  rw [← h, LinearMap.trace_eq_matrix_trace R (Pi.basisFun R D)]
  change ∑ e, LinearMap.toMatrix (Pi.basisFun R D) (Pi.basisFun R D) P e e = _
  simp only [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr]

theorem finrank_triangleFns [CharZero R] : 3 * finrank R F.triangleFns = Fintype.card D := by
  have h := mul_finrank_eq_sum 3 F.triangleSum F.triangleFns F.triangleSum_mem fun f hf => by
    ext d
    have hf : ∀ d, f (F.rot d) = f d := hf
    simp only [triangleSum_apply, hf, Pi.smul_apply, smul_eq_mul]
    ring
  simp [triangleSum_apply, F.rot_ne, F.rot_rot_ne] at h
  exact_mod_cast h

theorem finrank_sideFns [CharZero R] : 2 * finrank R F.sideFns = Fintype.card D := by
  have h := mul_finrank_eq_sum 2 F.jump F.sideFns F.jump_mem fun f hf => by
    ext d
    have hf : ∀ d, f (F.cross d) = -(F.c d * f d) := hf
    simp only [jump_apply, hf, Pi.smul_apply, smul_eq_mul]
    linear_combination f d * (F.c d).inv_mul
  simp [jump_apply, F.cross_ne] at h
  exact_mod_cast h

end Rank

/-- Transport to the next corner at the vertex. -/
def transport : (D → R) →ₗ[R] (D → R) :=
  LinearMap.pi fun e => ((F.c (F.rot e))⁻¹ : Rˣ).1 • LinearMap.proj (F.around e)

theorem transport_apply (f : D → R) (e : D) :
    F.transport f e = ((F.c (F.rot e))⁻¹ : Rˣ) * f (F.around e) := rfl

theorem transport_iterate (f : D → R) (e : D) (j : ℕ) : (F.transport^[j] f) e =
    ((F.ν (F.rot (F.rot e)) * (∏ i ∈ Finset.range j, F.E (F.around^[i] e)) *
      (F.ν (F.rot (F.rot (F.around^[j] e))))⁻¹ : Rˣ) : R) * f (F.around^[j] e) := by
  induction j generalizing e with
  | zero => simp
  | succ j ih =>
    rw [Function.iterate_succ_apply', transport_apply, ih, F.ν_around, Finset.prod_range_succ',
      Function.iterate_succ_apply, ← mul_assoc, ← Units.val_mul]
    simp only [Function.iterate_succ_apply, Function.iterate_zero, id]
    congr 2
    rw [← mul_assoc, ← mul_assoc, ← mul_assoc, inv_mul_cancel, one_mul,
      mul_right_comm (F.ν (F.rot (F.rot e))), ← mul_assoc]

theorem transport_period (f : D → R) (e : D) :
    (F.transport^[Function.minimalPeriod F.around e] f) e = f e := by
  rw [transport_iterate, F.vertex, Function.iterate_minimalPeriod, mul_one, mul_inv_cancel,
    Units.val_one, one_mul]

/-- The sum around the vertex with the weights `p`. -/
noncomputable def average (p : D → R) : (D → R) →ₗ[R] (D → R) :=
  LinearMap.pi fun e => ∑ j ∈ Finset.range (Function.minimalPeriod F.around e),
    p (F.around^[j] e) • LinearMap.proj e ∘ₗ F.transport ^ j

theorem average_apply (p f : D → R) (e : D) : F.average p f e =
    ∑ j ∈ Finset.range (Function.minimalPeriod F.around e),
      p (F.around^[j] e) * (F.transport^[j] f) e := by
  simp [average, LinearMap.sum_apply, Module.End.pow_apply]

/-- **The rank of the functions on the vertices**, for weights on the corners that add up to `w` at
every vertex. -/
theorem vertex_count [IsDomain R] [IsPrincipalIdealRing R] [Fintype D] [DecidableEq D]
    {p : D → R} {w : R} (hp : ∀ e, ∑ j ∈ Finset.range (Function.minimalPeriod F.around e),
      p (F.around^[j] e) = w) : w * finrank R F.vertexFns = ∑ e, p e := by
  have hpos : ∀ e, 0 < Function.minimalPeriod F.around e := fun e =>
    Function.minimalPeriod_pos_of_mem_periodicPts (F.around_injective.mem_periodicPts e)
  rw [mul_finrank_eq_sum w (F.average p) F.vertexFns (fun f e => ?_) fun f hf => ?_]
  · refine Finset.sum_congr rfl fun e _ => ?_
    rw [average_apply, Finset.sum_eq_single 0]
    · simp
    · intro j hj h0
      have : F.around^[j] e ≠ e := fun h' =>
        Function.not_isPeriodicPt_of_pos_of_lt_minimalPeriod h0 (Finset.mem_range.1 hj) h'
      rw [transport_iterate, Pi.single_eq_of_ne this, mul_zero, mul_zero]
    · intro h'
      exact absurd (Finset.mem_range.2 (hpos e)) h'
  · have hN : Function.minimalPeriod F.around (F.around e) = Function.minimalPeriod F.around e :=
      Function.minimalPeriod_apply (F.around_injective.mem_periodicPts e)
    rw [← Units.inv_mul_eq_iff_eq_mul, average_apply, average_apply, hN, Finset.mul_sum]
    have s := Finset.sum_range_succ' (fun j => p (F.around^[j] e) *
      (F.transport^[j] f) e) (Function.minimalPeriod F.around e)
    rw [Finset.sum_range_succ, transport_period, Function.iterate_minimalPeriod] at s
    simp only [Function.iterate_zero, id] at s
    rw [add_right_cancel s]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Function.iterate_succ_apply' F.transport, transport_apply,
      Function.iterate_succ_apply F.around]
    ring
  · have hf : ∀ e, f (F.around e) = F.c (F.rot e) * f e := hf
    have t : F.transport f = f := by
      ext e
      rw [transport_apply, hf, Units.inv_mul_cancel_left]
    ext e
    simp only [average_apply, Function.iterate_fixed t]
    rw [← Finset.sum_mul, hp, Pi.smul_apply, smul_eq_mul]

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
theorem rotation_trivial [IsDomain R] {g : D → R} (hg : F.Parallel g) {d : D} (hd : g d ≠ 0)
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
