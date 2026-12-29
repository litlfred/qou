/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Prod
import MathlibExt.Hyperbolic.IdealShape
import Mathlib.Tactic.Ring

/-!
# Brackets, cross-ratios and the fourth vertex, over a commutative ring

A point of the projective line `ℙ¹` is a line in `R × R`. For two vectors
`u v : R × R` the *bracket* `[u, v] = u₁ v₂ − u₂ v₁` is the area form of `R × R`. It is the
ring-level tool for everything Möbius-invariant:

* an endomorphism `f` of `R × R` multiplies every bracket by `δ f = [f(1,0), f(0,1)]`, its
  determinant, so ratios of brackets of equal degree in each point are invariant under the
  units of `Module.End R (R × R)` (that is `GL(2, R)`, written without a basis), and
  brackets themselves when `δ f = 1`;
* the three-term Plücker relation `[ab][cd] − [ac][bd] + [ad][bc] = 0` is the identity
  `z + (1 − z) = 1` between a shape and its complement.

The shape of the ideal tetrahedron with ordered vertices `a, b, c, d`, at the edge `ab`, is
the cross-ratio

  `z(a, b, c, d) = [ad][bc] / ([ac][bd])`,

normalised so that `z(0, ∞, 1, x) = x`, where `0 = (0, 1)`, `∞ = (1, 0)` and
`x = (x, 1)` as in `OnePoint.equivProjectivization` [thurston1978, §4.1]. Its complement is
`1 − z = [ab][cd] / ([ac][bd])` by Plücker.

Everything is over a commutative ring, with "pairwise distinct" read as "the six brackets
are units" (`GeneralPosition`). Nothing is divided: ratios are products with the inverse of
a unit.

## Main definitions

* `Hyperbolic.bracket u v`.
* `Hyperbolic.GeneralPosition a b c d`: the six brackets are units.
* `Hyperbolic.shapeOf`: the `IdealShape` of four points in general position.
* `Hyperbolic.fourthVertex a b c z = [bc]·a − z[ac]·b`: the vertex that completes `a, b, c`
  to a tetrahedron of shape `z`.
* `Hyperbolic.det2 f`: the determinant `[f(1,0), f(0,1)]` of an endomorphism of `R × R`.
* `Hyperbolic.frameEnd a b c`: an endomorphism sending the standard frame `0, ∞, 1` to
  multiples of `a, b, c`.

## Main results

* `bracket_map`: `[f u, f v] = δ f · [u, v]`; `det2_mul`: `δ` is multiplicative.
* `isUnit_of_isUnit_det2`: an endomorphism with unit determinant is invertible (Cramer).
* `plucker`: the three-term Plücker relation.
* `shapeOf_map`: the shape is invariant under every endomorphism with unit determinant.
* `shapeOf_badc`, `shapeOf_adbc`, `shapeOf_abdc`: the relabellings — the Klein four-group
  fixes the shape, a 3-cycle rotates it, a transposition mirrors it.
* `shapeOf_fourthVertex` and `eq_smul_fourthVertex`: the fourth vertex exists and is
  unique up to a unit, given three vertices and a shape (the developing step).
* `exists_unit_frame`: the units of `Module.End R (R × R)` act transitively on triples of
  points in general position (3-transitivity on `ℙ¹`), and `eq_smul_one_of_fixes_frame`:
  only scalars fix the standard frame (simple transitivity).
* `fourthVertex_zero_inf_pt`, `develop_eq`, `develop_closes_iff`: developing tetrahedra
  around an edge `0∞` multiplies by their shapes, and the development closes up exactly
  when the product of the shapes is `1` — the edge equation.

## References

* [thurston1978] W. P. Thurston, *The geometry and topology of 3-manifolds*, §4.1–4.2.
* [purcell2020] J. S. Purcell, *Hyperbolic Knot Theory*, Ch. 4.
* [ratcliffe2019] J. G. Ratcliffe, *Foundations of Hyperbolic Manifolds*, §4.3.

Everything is basis-free in the sense of the matrix-to-End strangler: maps are elements of
`Module.End R (R × R)`; no `Matrix` appears.

TODO upstream: `Mathlib.LinearAlgebra.Projectivization` (brackets, cross-ratio; Mathlib has
no cross-ratio at the pinned revision) and `Mathlib.Geometry.Hyperbolic` (shapes).
-/

set_option autoImplicit false

noncomputable section

namespace Hyperbolic

variable {R : Type*} [CommRing R]

/-! ### Brackets -/

/-- The bracket `[u, v] = u₁ v₂ − u₂ v₁`, the determinant of the matrix with columns `u, v`. -/
def bracket (u v : R × R) : R := u.1 * v.2 - u.2 * v.1

theorem bracket_swap (u v : R × R) : bracket v u = -bracket u v := by
  simp only [bracket]; ring

@[simp] theorem bracket_self (u : R × R) : bracket u u = 0 := by
  simp only [bracket]; ring

theorem bracket_smul_left (t : R) (u v : R × R) : bracket (t • u) v = t * bracket u v := by
  simp only [bracket, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

theorem bracket_smul_right (t : R) (u v : R × R) : bracket u (t • v) = t * bracket u v := by
  simp only [bracket, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

theorem bracket_sub_left (u u' v : R × R) : bracket (u - u') v = bracket u v - bracket u' v := by
  simp only [bracket, Prod.fst_sub, Prod.snd_sub]; ring

theorem bracket_add_left (u u' v : R × R) : bracket (u + u') v = bracket u v + bracket u' v := by
  simp only [bracket, Prod.fst_add, Prod.snd_add]; ring

theorem bracket_add_right (u v v' : R × R) : bracket u (v + v') = bracket u v + bracket u v' := by
  simp only [bracket, Prod.fst_add, Prod.snd_add]; ring

/-- The determinant of an endomorphism of `R × R`: the bracket of the images of the standard
basis vectors. -/
def det2 (f : Module.End R (R × R)) : R := bracket (f (1, 0)) (f (0, 1))

/-- An endomorphism of `R × R` is determined by the images of `(1, 0)` and `(0, 1)`. -/
theorem map_eq (f : Module.End R (R × R)) (u : R × R) : f u = u.1 • f (1, 0) + u.2 • f (0, 1) := by
  conv_lhs => rw [show u = u.1 • ((1, 0) : R × R) + u.2 • ((0, 1) : R × R) by ext <;> simp]
  rw [map_add, map_smul, map_smul]

/-- **An endomorphism multiplies every bracket by its determinant.** -/
theorem bracket_map (f : Module.End R (R × R)) (u v : R × R) :
    bracket (f u) (f v) = det2 f * bracket u v := by
  rw [map_eq f u, map_eq f v, det2]
  simp only [bracket_add_left, bracket_add_right, bracket_smul_left, bracket_smul_right,
    bracket_self]
  rw [bracket_swap (f (1, 0)) (f (0, 1))]
  simp only [bracket]; ring

/-- The determinant is multiplicative. -/
theorem det2_mul (f g : Module.End R (R × R)) : det2 (f * g) = det2 f * det2 g := by
  show bracket (f (g (1, 0))) (f (g (0, 1))) = _
  rw [bracket_map]; rfl

@[simp] theorem det2_one : det2 (1 : Module.End R (R × R)) = 1 := by
  simp [det2, bracket]

/-- The determinant of a unit of `Module.End R (R × R)` is a unit. -/
theorem isUnit_det2 (f : (Module.End R (R × R))ˣ) : IsUnit (det2 (f : Module.End R (R × R))) :=
  IsUnit.of_mul_eq_one (a := _) (det2 ((f⁻¹ : (Module.End R (R × R))ˣ) : Module.End R (R × R))) (by
    rw [← det2_mul, Units.mul_inv, det2_one])

/-- The bracket with a fixed vector on the right, as a linear form. -/
def bracketRight (w : R × R) : (R × R) →ₗ[R] R where
  toFun u := bracket u w
  map_add' u u' := bracket_add_left u u' w
  map_smul' t u := by simp [bracket_smul_left]

/-- The bracket with a fixed vector on the left, as a linear form. -/
def bracketLeft (w : R × R) : (R × R) →ₗ[R] R where
  toFun u := bracket w u
  map_add' u u' := bracket_add_right w u u'
  map_smul' t u := by simp [bracket_smul_right]

/-- **Cramer's rule**: an endomorphism with unit determinant is invertible, with inverse
`v ↦ δ⁻¹ · ([v, f(0,1)], [f(1,0), v])`. -/
theorem isUnit_of_isUnit_det2 (f : Module.End R (R × R)) (hf : IsUnit (det2 f)) : IsUnit f := by
  obtain ⟨δ, hδ⟩ := hf
  set p := f (1, 0)
  set q := f (0, 1)
  let g : Module.End R (R × R) :=
    ((δ⁻¹ : Rˣ) : R) • LinearMap.prod (bracketRight q) (bracketLeft p)
  have hd : ((δ⁻¹ : Rˣ) : R) * bracket p q = 1 := by
    rw [show bracket p q = det2 f from rfl, ← hδ, Units.inv_mul]
  simp only [bracket] at hd
  have hfg : f * g = 1 := by
    apply LinearMap.ext; intro v
    rw [Module.End.mul_apply, Module.End.one_apply, map_eq f (g v)]
    simp only [g, LinearMap.smul_apply, LinearMap.prod_apply, Pi.prod, Function.prod, bracketRight,
      bracketLeft, LinearMap.coe_mk, AddHom.coe_mk, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
      bracket]
    ext
    · simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]; linear_combination v.1 * hd
    · simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]; linear_combination v.2 * hd
  have hgf : g * f = 1 := by
    apply LinearMap.ext; intro v
    rw [Module.End.mul_apply, Module.End.one_apply, map_eq f v]
    simp only [g, LinearMap.smul_apply, LinearMap.prod_apply, Pi.prod, Function.prod, bracketRight,
      bracketLeft, LinearMap.coe_mk, AddHom.coe_mk, bracket, Prod.fst_add, Prod.snd_add,
      Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    ext
    · simp only [Prod.smul_fst, smul_eq_mul]; linear_combination v.1 * hd
    · simp only [Prod.smul_snd, smul_eq_mul]; linear_combination v.2 * hd
  exact ⟨⟨f, g, hfg, hgf⟩, rfl⟩

/-- **The three-term Plücker relation.** -/
theorem plucker (a b c d : R × R) :
    bracket a b * bracket c d - bracket a c * bracket b d + bracket a d * bracket b c = 0 := by
  simp only [bracket]; ring

/-- **The vector identity behind uniqueness**: in rank two, any three vectors satisfy
`[a,u]·d = [a,d]·u − [u,d]·a`. -/
theorem bracket_smul_eq (a u d : R × R) :
    bracket a u • d = bracket a d • u - bracket u d • a := by
  ext <;> simp only [bracket, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub, Prod.snd_sub,
    smul_eq_mul] <;> ring

/-! ### Four points in general position and their shape -/

/-- Four points of `R × R` are in general position when their six brackets are units
(over a field: the four points of `ℙ¹` are pairwise distinct). -/
structure GeneralPosition (a b c d : R × R) : Prop where
  ab : IsUnit (bracket a b)
  ac : IsUnit (bracket a c)
  ad : IsUnit (bracket a d)
  bc : IsUnit (bracket b c)
  bd : IsUnit (bracket b d)
  cd : IsUnit (bracket c d)

variable {a b c d : R × R}

/-- The common denominator `[ac][bd]`, as a unit. -/
def GeneralPosition.denom (h : GeneralPosition a b c d) : Rˣ := h.ac.unit * h.bd.unit

theorem GeneralPosition.coe_denom (h : GeneralPosition a b c d) :
    (h.denom : R) = bracket a c * bracket b d := by
  simp [GeneralPosition.denom]

/-- **The shape of four points in general position**: `z = [ad][bc]/([ac][bd])`, with
complement `1 − z = [ab][cd]/([ac][bd])` (Plücker). -/
def shapeOf (h : GeneralPosition a b c d) : IdealShape R where
  z := h.ad.unit * h.bc.unit * h.denom⁻¹
  w := h.ab.unit * h.cd.unit * h.denom⁻¹
  w_eq := by
    have hD : (h.denom : R) * ((h.denom⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
    rw [h.coe_denom] at hD
    simp only [Units.val_mul, IsUnit.unit_spec]
    linear_combination hD + ((h.denom⁻¹ : Rˣ) : R) * plucker a b c d

/-- The defining equation of the shape: `z · [ac][bd] = [ad][bc]`. -/
theorem shapeOf_z_mul (h : GeneralPosition a b c d) :
    ((shapeOf h).z : R) * (bracket a c * bracket b d) = bracket a d * bracket b c := by
  have hD : ((h.denom⁻¹ : Rˣ) : R) * (h.denom : R) = 1 := Units.inv_mul _
  rw [h.coe_denom] at hD
  simp only [shapeOf, Units.val_mul, IsUnit.unit_spec]
  linear_combination (bracket a d * bracket b c) * hD

/-- The complement equation: `(1 − z) · [ac][bd] = [ab][cd]`. -/
theorem shapeOf_w_mul (h : GeneralPosition a b c d) :
    ((shapeOf h).w : R) * (bracket a c * bracket b d) = bracket a b * bracket c d := by
  have hD : ((h.denom⁻¹ : Rˣ) : R) * (h.denom : R) = 1 := Units.inv_mul _
  rw [h.coe_denom] at hD
  simp only [shapeOf, Units.val_mul, IsUnit.unit_spec]
  linear_combination (bracket a b * bracket c d) * hD

/-- Two shapes with the same `z` are equal. -/
theorem IdealShape.ext_z {s t : IdealShape R} (h : s.z = t.z) : s = t := by
  have hw : s.w = t.w := Units.ext (by rw [s.w_eq, t.w_eq, h])
  exact IdealShape.ext h hw

/-- A shape is pinned down by `z · D = N` for one unit `D`. -/
theorem IdealShape.ext_of_mul {s t : IdealShape R} (D : Rˣ)
    (h : (s.z : R) * D = (t.z : R) * D) : s = t :=
  IdealShape.ext_z (Units.ext (by simpa using congrArg (· * ((D⁻¹ : Rˣ) : R)) h))

/-! ### Invariance under `GL(2, R)` -/

/-- General position is preserved by an endomorphism with unit determinant. -/
theorem GeneralPosition.map (f : Module.End R (R × R)) (hf : IsUnit (det2 f))
    (h : GeneralPosition a b c d) : GeneralPosition (f a) (f b) (f c) (f d) := by
  have key : ∀ u v : R × R, IsUnit (bracket u v) → IsUnit (bracket (f u) (f v)) :=
    fun u v huv => by rw [bracket_map]; exact hf.mul huv
  exact ⟨key _ _ h.ab, key _ _ h.ac, key _ _ h.ad, key _ _ h.bc, key _ _ h.bd, key _ _ h.cd⟩

/-- **The shape is a `GL(2, R)` invariant**: Möbius maps carry ideal tetrahedra to
ideal tetrahedra of the same shape. -/
theorem shapeOf_map (f : Module.End R (R × R)) (hf : IsUnit (det2 f))
    (h : GeneralPosition a b c d) : shapeOf (h.map f hf) = shapeOf h := by
  refine IdealShape.ext_of_mul (hf.unit * hf.unit * h.denom) ?_
  have e1 := shapeOf_z_mul (h.map f hf)
  have e2 := shapeOf_z_mul h
  rw [bracket_map, bracket_map, bracket_map, bracket_map] at e1
  simp only [Units.val_mul, IsUnit.unit_spec, h.coe_denom]
  linear_combination e1 - det2 f * det2 f * e2

/-- Scaling the four points by units keeps them in general position. -/
theorem GeneralPosition.scale (h : GeneralPosition a b c d) (α β γ δ : Rˣ) :
    GeneralPosition ((α : R) • a) ((β : R) • b) ((γ : R) • c) ((δ : R) • d) := by
  have key : ∀ (s t : Rˣ) (u v : R × R), IsUnit (bracket u v) →
      IsUnit (bracket ((s : R) • u) ((t : R) • v)) := fun s t u v huv => by
    rw [bracket_smul_left, bracket_smul_right]; exact s.isUnit.mul (t.isUnit.mul huv)
  exact ⟨key _ _ _ _ h.ab, key _ _ _ _ h.ac, key _ _ _ _ h.ad, key _ _ _ _ h.bc,
    key _ _ _ _ h.bd, key _ _ _ _ h.cd⟩

/-- **The shape depends only on the four points of `ℙ¹`**: rescaling the representing vectors
by units does not change it. -/
theorem shapeOf_scale (h : GeneralPosition a b c d) (α β γ δ : Rˣ) :
    shapeOf (h.scale α β γ δ) = shapeOf h := by
  refine IdealShape.ext_of_mul (α * β * γ * δ * h.denom) ?_
  have e1 := shapeOf_z_mul (h.scale α β γ δ)
  have e2 := shapeOf_z_mul h
  simp only [bracket_smul_left, bracket_smul_right] at e1
  simp only [Units.val_mul, h.coe_denom]
  linear_combination e1 - (α : R) * β * γ * δ * e2

/-! ### Relabelling the vertices -/

/-- The Klein four-group permutation `(ab)(cd)`. -/
theorem GeneralPosition.badc (h : GeneralPosition a b c d) : GeneralPosition b a d c := by
  refine ⟨?_, h.bd, h.bc, h.ad, h.ac, ?_⟩
  · rw [bracket_swap]; exact h.ab.neg
  · rw [bracket_swap]; exact h.cd.neg

/-- **The Klein four-group fixes the shape.** -/
theorem shapeOf_badc (h : GeneralPosition a b c d) : shapeOf h.badc = shapeOf h := by
  refine IdealShape.ext_of_mul h.denom ?_
  have e1 := shapeOf_z_mul h.badc
  have e2 := shapeOf_z_mul h
  rw [h.coe_denom]
  linear_combination e1 - e2

/-- The 3-cycle `b ↦ d ↦ c ↦ b` fixing `a`. -/
theorem GeneralPosition.adbc (h : GeneralPosition a b c d) : GeneralPosition a d b c := by
  refine ⟨h.ad, h.ab, h.ac, ?_, ?_, h.bc⟩
  · rw [bracket_swap]; exact h.bd.neg
  · rw [bracket_swap]; exact h.cd.neg

/-- **A 3-cycle of the vertices rotates the shape**: `z(a, d, b, c) = z′`. -/
theorem shapeOf_adbc (h : GeneralPosition a b c d) : shapeOf h.adbc = (shapeOf h).rotate := by
  refine IdealShape.ext_of_mul (h.ab.unit * h.cd.unit) ?_
  have e1 := shapeOf_z_mul h.adbc
  have ew := shapeOf_w_mul h
  have hw : (((shapeOf h).w⁻¹ : Rˣ) : R) * ((shapeOf h).w : R) = 1 := Units.inv_mul _
  simp only [IdealShape.rotate_z, IdealShape.z', Units.val_mul, IsUnit.unit_spec]
  rw [bracket_swap c d, bracket_swap b d] at e1
  linear_combination -e1 - (bracket a c * bracket b d) * hw + (((shapeOf h).w⁻¹ : Rˣ) : R) * ew

/-- The transposition `(cd)`. -/
theorem GeneralPosition.abdc (h : GeneralPosition a b c d) : GeneralPosition a b d c := by
  refine ⟨h.ab, h.ad, h.ac, h.bd, h.bc, ?_⟩
  rw [bracket_swap]; exact h.cd.neg

/-- **A transposition mirrors the shape**: `z(a, b, d, c) = z⁻¹`. -/
theorem shapeOf_abdc (h : GeneralPosition a b c d) : shapeOf h.abdc = (shapeOf h).flip := by
  refine IdealShape.ext_of_mul (h.ad.unit * h.bc.unit) ?_
  have e1 := shapeOf_z_mul h.abdc
  have e2 := shapeOf_z_mul h
  have hz : (((shapeOf h).z⁻¹ : Rˣ) : R) * ((shapeOf h).z : R) = 1 := Units.inv_mul _
  simp only [IdealShape.flip_z, Units.val_mul, IsUnit.unit_spec]
  linear_combination e1 - (bracket a c * bracket b d) * hz + (((shapeOf h).z⁻¹ : Rˣ) : R) * e2

/-! ### The fourth vertex -/

/-- The vertex completing `a, b, c` to an ideal tetrahedron of shape `z`:
`[bc]·a − z[ac]·b`. -/
def fourthVertex (a b c : R × R) (z : R) : R × R := bracket b c • a - (z * bracket a c) • b

theorem bracket_fourthVertex_a (z : R) :
    bracket a (fourthVertex a b c z) = -(z * bracket a c * bracket a b) := by
  simp only [fourthVertex, bracket, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul]; ring

theorem bracket_fourthVertex_b (z : R) :
    bracket b (fourthVertex a b c z) = -(bracket b c * bracket a b) := by
  simp only [fourthVertex, bracket, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul]; ring

theorem bracket_fourthVertex_c (s : IdealShape R) :
    bracket c (fourthVertex a b c s.z) = -(s.w * bracket a c * bracket b c) := by
  simp only [fourthVertex, bracket, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul, s.w_eq]; ring

/-- Three points in general position and a shape give four points in general position. -/
theorem generalPosition_fourthVertex (hab : IsUnit (bracket a b)) (hac : IsUnit (bracket a c))
    (hbc : IsUnit (bracket b c)) (s : IdealShape R) :
    GeneralPosition a b c (fourthVertex a b c s.z) := by
  refine ⟨hab, hac, ?_, hbc, ?_, ?_⟩
  · rw [bracket_fourthVertex_a]; exact ((s.z.isUnit.mul hac).mul hab).neg
  · rw [bracket_fourthVertex_b]; exact (hbc.mul hab).neg
  · rw [bracket_fourthVertex_c]; exact ((s.w.isUnit.mul hac).mul hbc).neg

/-- **Existence of the fourth vertex**: the completed tetrahedron has the prescribed shape. -/
theorem shapeOf_fourthVertex (hab : IsUnit (bracket a b)) (hac : IsUnit (bracket a c))
    (hbc : IsUnit (bracket b c)) (s : IdealShape R) :
    shapeOf (generalPosition_fourthVertex hab hac hbc s) = s := by
  set h := generalPosition_fourthVertex hab hac hbc s
  refine IdealShape.ext_of_mul (hac.unit * hbc.unit * hab.unit) ?_
  have e := shapeOf_z_mul h
  rw [bracket_fourthVertex_a, bracket_fourthVertex_b] at e
  simp only [Units.val_mul, IsUnit.unit_spec]
  have hb : IsUnit (bracket b c * bracket a b) := hbc.mul hab
  obtain ⟨u, hu⟩ := hb
  -- cancel the unit `[bc][ab]` from `e`
  have e' : ((shapeOf h).z : R) * bracket a c * (bracket b c * bracket a b) =
      (s.z : R) * bracket a c * (bracket b c * bracket a b) := by linear_combination -e
  rw [← hu] at e'
  have := congrArg (· * ((u⁻¹ : Rˣ) : R)) e'
  simp only [mul_assoc, Units.mul_inv, mul_one] at this
  linear_combination (bracket b c * bracket a b) * this

/-- **Uniqueness of the fourth vertex, up to a unit**: if `a, b, c, d` are in general position
with shape `s`, then `d` is a unit multiple of `fourthVertex a b c s.z`. Over a field this says
that a tetrahedron is determined by three vertices and its shape. -/
theorem eq_smul_fourthVertex (h : GeneralPosition a b c d) :
    ∃ t : Rˣ, d = (t : R) • fourthVertex a b c (shapeOf h).z := by
  set u := fourthVertex a b c (shapeOf h).z
  have hud : bracket u d = 0 := by
    have e := shapeOf_z_mul h
    simp only [u, fourthVertex, bracket, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst,
      Prod.smul_snd, smul_eq_mul] at e ⊢
    linear_combination -e
  have hau : IsUnit (bracket a u) := by
    rw [bracket_fourthVertex_a]; exact (((shapeOf h).z.isUnit.mul h.ac).mul h.ab).neg
  have key := bracket_smul_eq a u d
  rw [hud, zero_smul, sub_zero] at key
  obtain ⟨v, hv⟩ := hau
  refine ⟨v⁻¹ * h.ad.unit, ?_⟩
  rw [← hv] at key
  calc d = ((v⁻¹ : Rˣ) : R) • ((v : R) • d) := by rw [smul_smul, Units.inv_mul, one_smul]
    _ = _ := by rw [key, smul_smul, Units.val_mul, IsUnit.unit_spec]

/-! ### The standard frame and 3-transitivity -/

/-- The point `0 = (0, 1)`. -/
def zero : R × R := (0, 1)
/-- The point `∞ = (1, 0)`. -/
def inf : R × R := (1, 0)
/-- The finite point `x = (x, 1)`. -/
def pt (x : R) : R × R := (x, 1)

/-- An endomorphism sending the standard frame `0, ∞, 1` to multiples of `a, b, c`:
`(x, y) ↦ x·[ac]·b + y·[cb]·a`. -/
def frameEnd (a b c : R × R) : Module.End R (R × R) :=
  (LinearMap.fst R R R).smulRight (bracket a c • b) +
    (LinearMap.snd R R R).smulRight (bracket c b • a)

@[simp] theorem frameEnd_apply (a b c v : R × R) :
    frameEnd a b c v = v.1 • (bracket a c • b) + v.2 • (bracket c b • a) := rfl

theorem frameEnd_zero (a b c : R × R) : frameEnd a b c zero = bracket c b • a := by
  simp [zero]

theorem frameEnd_inf (a b c : R × R) : frameEnd a b c inf = bracket a c • b := by
  simp [inf]

theorem frameEnd_one (a b c : R × R) : frameEnd a b c (pt 1) = bracket a b • c := by
  ext <;> simp [pt, bracket] <;> ring

theorem det2_frameEnd (a b c : R × R) :
    det2 (frameEnd a b c) = bracket a c * bracket c b * bracket b a := by
  simp only [det2, frameEnd_apply]
  simp [bracket]; ring

/-- **3-transitivity**: for three points in general position there is a unit of
`Module.End R (R × R)` sending `0, ∞, 1` to unit multiples of them. -/
theorem exists_unit_frame (hab : IsUnit (bracket a b)) (hac : IsUnit (bracket a c))
    (hbc : IsUnit (bracket b c)) :
    ∃ g : (Module.End R (R × R))ˣ, ∃ α β γ : Rˣ,
      (g : Module.End R (R × R)) zero = (α : R) • a ∧
        (g : Module.End R (R × R)) inf = (β : R) • b ∧
          (g : Module.End R (R × R)) (pt 1) = (γ : R) • c := by
  have hcb : IsUnit (bracket c b) := by rw [bracket_swap]; exact hbc.neg
  have hba : IsUnit (bracket b a) := by rw [bracket_swap]; exact hab.neg
  have hdet : IsUnit (det2 (frameEnd a b c)) := by
    rw [det2_frameEnd]; exact (hac.mul hcb).mul hba
  obtain ⟨g, hg⟩ := isUnit_of_isUnit_det2 _ hdet
  refine ⟨g, hcb.unit, hac.unit, hab.unit, ?_, ?_, ?_⟩ <;> rw [hg, IsUnit.unit_spec]
  · exact frameEnd_zero a b c
  · exact frameEnd_inf a b c
  · exact frameEnd_one a b c

/-- **Simple transitivity**: an endomorphism that fixes `0`, `∞` and `1` up to scalars is a
scalar. -/
theorem eq_smul_one_of_fixes_frame (f : Module.End R (R × R)) (α β γ : R)
    (h0 : f zero = α • zero) (hi : f inf = β • inf) (h1 : f (pt 1) = γ • pt 1) :
    f = α • 1 := by
  have h1' : f (pt 1) = f inf + f zero := by
    rw [← map_add]; congr 1; ext <;> simp [pt, inf, zero]
  rw [h0, hi] at h1'
  simp only [inf, zero, pt, Prod.smul_mk, smul_eq_mul, mul_one, mul_zero] at h0 hi h1 h1'
  rw [h1] at h1'
  simp only [Prod.mk_add_mk, add_zero, zero_add, Prod.mk.injEq] at h1'
  apply LinearMap.ext; intro v
  rw [map_eq f v]
  have e10 : f (1, 0) = (β, 0) := hi
  have e01 : f (0, 1) = (0, α) := h0
  rw [e10, e01]
  ext <;> simp <;> grind

/-! ### Developing around an edge: the edge equation -/

/-- In the frame where the edge is `0∞`, the tetrahedron of shape `z` on the face `0∞x` has
fourth vertex `z x`: developing across a tetrahedron multiplies by its shape. -/
theorem fourthVertex_zero_inf_pt (x z : R) : fourthVertex zero inf (pt x) z = pt (z * x) := by
  ext <;> simp [fourthVertex, zero, inf, pt, bracket]

/-- The vertex reached after developing the tetrahedra with shapes `zs` (listed in order)
around the edge `0∞`, starting from the face `0∞x`. -/
def develop (x : R) : List R → R × R
  | [] => pt x
  | z :: zs => fourthVertex zero inf (develop x zs) z

/-- **Developing around an edge multiplies by the product of the shapes.** -/
theorem develop_eq (x : R) (zs : List R) : develop x zs = pt (zs.prod * x) := by
  induction zs with
  | nil => simp [develop]
  | cons z zs ih => simp [develop, ih, fourthVertex_zero_inf_pt, mul_assoc]

/-- **The edge equation**: the tetrahedra around an edge close up (the last fourth vertex is
the starting vertex `x`, with `x` a unit, i.e. away from `0` and `∞`) exactly when the
product of their shape parameters at that edge is `1`. -/
theorem develop_closes_iff (x : Rˣ) (zs : List R) : develop (x : R) zs = pt (x : R) ↔ zs.prod = 1 := by
  rw [develop_eq]
  simp only [pt, Prod.mk.injEq, and_true]
  constructor
  · intro h
    have := congrArg (· * ((x⁻¹ : Rˣ) : R)) h
    simpa [mul_assoc] using this
  · intro h; rw [h, one_mul]

end Hyperbolic

end
