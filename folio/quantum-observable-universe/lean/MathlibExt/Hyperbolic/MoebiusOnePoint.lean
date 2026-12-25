/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Topology.Compactification.OnePoint.Basic
import MathlibExt.Hyperbolic.Bracket

/-!
# Möbius maps on the projective line `OnePoint K`: cross-ratio and 3-transitivity

`OnePoint K = K ∪ {∞}` is the projective line `ℙ¹(K)`.
The group `GL(2, K)`, taken basis-free as the units of `Module.End K (K × K)`, acts on it by
Möbius maps via representing vectors `rep x` and projection `toOnePoint`. The action is
connected here to the ring-level brackets of `MathlibExt.Hyperbolic.Bracket`, over a field `K`.

The field is needed only to pass between points of `OnePoint K` and representing vectors: over
`ℤ`, the point `(2 : 3)` of `ℙ¹` is neither `(t, 1)` nor `(1, 0)` up to a unit.

Each point gets a representing vector `rep x`: `(t, 1)` for `t : K` and `(1, 0)` for `∞`.

## Main definitions

* `Hyperbolic.rep`: the representing vector of a point of `OnePoint K`.
* `Hyperbolic.toOnePoint`: projection from nonzero vectors `K × K` to `OnePoint K`.
* `Hyperbolic.crossRatio x y u v = [xv][yu] / ([xu][yv])`: the shape parameter of the ideal
  tetrahedron with vertices `x, y, u, v` at the edge `xy`.

## Main results

* `crossRatio_zero_infty_one`: `crossRatio 0 ∞ 1 t = t`.
* `crossRatio_eq_shapeOf`: for distinct points, the cross-ratio is the `z` of `shapeOf`.
* `crossRatio_smul`: **the cross-ratio is invariant under `GL(2, K)`**.
* `exists_smul_frame`: **3-transitivity**: three distinct points are the image of `0, ∞, 1`.
* `eq_smul_one_of_smul_fixes_frame`: **simple transitivity**: an element fixing `0, ∞, 1` is
  scalar, so `PGL(2, K)` acts simply transitively on ordered triples of distinct points.

## References

* [ratcliffe2019] J. G. Ratcliffe, *Foundations of Hyperbolic Manifolds*, §4.3.
* [thurston1978] W. P. Thurston, *The geometry and topology of 3-manifolds*, §4.1.
-/

set_option autoImplicit false

noncomputable section

namespace Hyperbolic

open OnePoint

variable {K : Type*} [Field K]

/-- The representing vector of a point of `OnePoint K`: `(t, 1)` for `t`, `(1, 0)` for `∞`. -/
def rep (x : OnePoint K) : K × K := x.elim inf pt

@[simp] theorem rep_infty : rep (∞ : OnePoint K) = inf := rfl

@[simp] theorem rep_coe (t : K) : rep (t : OnePoint K) = pt t := rfl

theorem rep_ne_zero (x : OnePoint K) : rep x ≠ 0 := by
  cases x with
  | infty => simp [inf]
  | coe t => simp [pt]

variable [DecidableEq K]

/-- Projection from vectors in `K × K` to `OnePoint K`: `(x, 0) ↦ ∞` and `(x, y) ↦ y⁻¹ * x`. -/
def toOnePoint (v : K × K) : OnePoint K :=
  if v.2 = 0 then ∞ else ((v.2⁻¹ * v.1 : K) : OnePoint K)

theorem toOnePoint_smul (t : Kˣ) (v : K × K) : toOnePoint ((t : K) • v) = toOnePoint v := by
  unfold toOnePoint
  by_cases h : v.2 = 0
  · simp [h]
  · have ht : (t : K) ≠ 0 := t.ne_zero
    have h2 : (t : K) * v.2 ≠ 0 := mul_ne_zero ht h
    simp only [Prod.smul_snd, Prod.smul_fst, smul_eq_mul, h2, h, ↓reduceIte]
    congr 1
    rw [mul_inv, mul_mul_mul_comm, inv_mul_cancel₀ ht, one_mul]

@[simp] theorem toOnePoint_rep (x : OnePoint K) : toOnePoint (rep x) = x := by
  cases x with
  | infty => simp [toOnePoint, inf]
  | coe t => simp [toOnePoint, pt]

theorem rep_toOnePoint {v : K × K} (hv : v ≠ 0) :
    ∃ t : Kˣ, rep (toOnePoint v) = (t : K) • v := by
  unfold toOnePoint
  by_cases h : v.2 = 0
  · have hv1 : v.1 ≠ 0 := fun h1 => hv (Prod.ext h1 h)
    refine ⟨Units.mk0 v.1⁻¹ (inv_ne_zero hv1), ?_⟩
    simp only [h, ↓reduceIte, rep_infty, inf, Units.val_mk0]
    ext
    · simp [inv_mul_cancel₀ hv1]
    · simp [h]
  · refine ⟨Units.mk0 v.2⁻¹ (inv_ne_zero h), ?_⟩
    simp only [h, ↓reduceIte, rep_coe, pt, Units.val_mk0]
    ext
    · simp
    · simp [inv_mul_cancel₀ h]

omit [DecidableEq K] in
private theorem unit_end_apply_ne_zero (g : (Module.End K (K × K))ˣ) {v : K × K} (hv : v ≠ 0) :
    (g : Module.End K (K × K)) v ≠ 0 := by
  intro h0
  apply hv
  have := congrArg (fun u => ((g⁻¹ : (Module.End K (K × K))ˣ) : Module.End K (K × K)) u) h0
  simpa [← LinearMap.comp_apply, ← Module.End.mul_eq_comp] using this

/-- The basis-free general linear group of `K × K` acts on `OnePoint K` by Möbius maps. -/
instance instEndUnitsAction : MulAction (Module.End K (K × K))ˣ (OnePoint K) where
  smul g x := toOnePoint ((g : Module.End K (K × K)) (rep x))
  one_smul x := by
    change toOnePoint ((1 : Module.End K (K × K)) (rep x)) = x
    simp
  mul_smul g h x := by
    change toOnePoint (((g * h : (Module.End K (K × K))ˣ) : Module.End K (K × K)) (rep x)) =
      toOnePoint ((g : Module.End K (K × K)) (rep (toOnePoint ((h : Module.End K (K × K)) (rep x)))))
    obtain ⟨t, ht⟩ := rep_toOnePoint (unit_end_apply_ne_zero h (rep_ne_zero x))
    rw [ht, map_smul, toOnePoint_smul]
    rfl

/-- Two vectors represent the same point exactly when one is a unit multiple of the other. -/
theorem eq_of_rep {x y : OnePoint K} (t : Kˣ) (h : rep x = (t : K) • rep y) : x = y := by
  rw [← toOnePoint_rep x, h, toOnePoint_smul, toOnePoint_rep]

/-- The Möbius action, read on representing vectors: `rep (g • x)` is a unit multiple of
`g (rep x)`. -/
theorem rep_smul (g : (Module.End K (K × K))ˣ) (x : OnePoint K) :
    ∃ t : Kˣ, rep (g • x) = (t : K) • (g : Module.End K (K × K)) (rep x) :=
  rep_toOnePoint (unit_end_apply_ne_zero g (rep_ne_zero x))

omit [DecidableEq K] in
/-- Distinct points have a unit bracket. -/
theorem isUnit_bracket_rep {x y : OnePoint K} (h : x ≠ y) : IsUnit (bracket (rep x) (rep y)) := by
  rw [isUnit_iff_ne_zero]
  cases x with
  | infty =>
    cases y with
    | infty => exact absurd rfl h
    | coe s => simp [bracket, inf, pt]
  | coe t =>
    cases y with
    | infty => simp [bracket, inf, pt]
    | coe s =>
      simp only [rep_coe, bracket, pt, mul_one, one_mul]
      exact sub_ne_zero.mpr fun hts => h (by rw [hts])

omit [DecidableEq K] in
/-- Four pairwise distinct points have representing vectors in general position. -/
theorem generalPosition_rep {x y u v : OnePoint K} (hxy : x ≠ y) (hxu : x ≠ u) (hxv : x ≠ v)
    (hyu : y ≠ u) (hyv : y ≠ v) (huv : u ≠ v) :
    GeneralPosition (rep x) (rep y) (rep u) (rep v) :=
  ⟨isUnit_bracket_rep hxy, isUnit_bracket_rep hxu, isUnit_bracket_rep hxv,
    isUnit_bracket_rep hyu, isUnit_bracket_rep hyv, isUnit_bracket_rep huv⟩

/-! ### The cross-ratio -/

/-- The cross-ratio `[xv][yu] / ([xu][yv])`: the shape parameter, at the edge `xy`, of the
ideal tetrahedron with vertices `x, y, u, v`. -/
def crossRatio (x y u v : OnePoint K) : K :=
  bracket (rep x) (rep v) * bracket (rep y) (rep u) /
    (bracket (rep x) (rep u) * bracket (rep y) (rep v))

omit [DecidableEq K] in
/-- **Normalisation**: the tetrahedron `0, ∞, 1, t` has shape `t`. -/
@[simp] theorem crossRatio_zero_infty_one (t : K) :
    crossRatio ((0 : K) : OnePoint K) ∞ ((1 : K) : OnePoint K) (t : OnePoint K) = t := by
  simp [crossRatio, bracket, inf, pt]

omit [DecidableEq K] in
/-- For distinct points the cross-ratio is the shape parameter of `shapeOf`. -/
theorem crossRatio_eq_shapeOf {x y u v : OnePoint K}
    (h : GeneralPosition (rep x) (rep y) (rep u) (rep v)) :
    crossRatio x y u v = ((shapeOf h).z : K) := by
  have e := shapeOf_z_mul h
  have hD : bracket (rep x) (rep u) * bracket (rep y) (rep v) ≠ 0 :=
    (h.ac.mul h.bd).ne_zero
  rw [crossRatio, div_eq_iff hD, e]

omit [DecidableEq K] in
theorem shapeOf_congr {a b c d a' b' c' d' : K × K} (h : GeneralPosition a b c d)
    (ha : a' = a) (hb : b' = b) (hc : c' = c) (hd : d' = d) (h' : GeneralPosition a' b' c' d') :
    shapeOf h' = shapeOf h := by
  subst ha hb hc hd; rfl

/-- **The cross-ratio is a Möbius invariant.** -/
theorem crossRatio_smul (g : (Module.End K (K × K))ˣ) {x y u v : OnePoint K}
    (h : GeneralPosition (rep x) (rep y) (rep u) (rep v)) :
    crossRatio (g • x) (g • y) (g • u) (g • v) = crossRatio x y u v := by
  set f : Module.End K (K × K) := (g : Module.End K (K × K)) with hfdef
  have hf : IsUnit (det2 f) := isUnit_det2 g
  obtain ⟨α, hα⟩ := rep_smul g x
  obtain ⟨β, hβ⟩ := rep_smul g y
  obtain ⟨γ, hγ⟩ := rep_smul g u
  obtain ⟨δ, hδ⟩ := rep_smul g v
  have h1 := (h.map f hf).scale α β γ δ
  have h2 : GeneralPosition (rep (g • x)) (rep (g • y)) (rep (g • u)) (rep (g • v)) := by
    rw [hα, hβ, hγ, hδ]; exact h1
  rw [crossRatio_eq_shapeOf h2, crossRatio_eq_shapeOf h,
    shapeOf_congr h1 hα hβ hγ hδ h2, shapeOf_scale (h.map f hf), shapeOf_map f hf]

/-! ### 3-transitivity -/

/-- If `g` sends the vector of `x` to a unit multiple of the vector of `y`, then `g • x = y`. -/
theorem smul_eq_of_rep (g : (Module.End K (K × K))ˣ) {x y : OnePoint K} (t : Kˣ)
    (h : (g : Module.End K (K × K)) (rep x) = (t : K) • rep y) : g • x = y := by
  obtain ⟨s, hs⟩ := rep_smul g x
  refine eq_of_rep (s * t) ?_
  rw [hs, h, smul_smul, Units.val_mul]

/-- **3-transitivity of the Möbius action**: any three distinct points of `OnePoint K` are the
image of `0, ∞, 1` under some element of `GL(2, K)`. -/
theorem exists_smul_frame {x y u : OnePoint K} (hxy : x ≠ y) (hxu : x ≠ u) (hyu : y ≠ u) :
    ∃ g : (Module.End K (K × K))ˣ, g • ((0 : K) : OnePoint K) = x ∧ g • (∞ : OnePoint K) = y ∧
      g • ((1 : K) : OnePoint K) = u := by
  obtain ⟨g, α, β, γ, h0, hi, h1⟩ :=
    exists_unit_frame (isUnit_bracket_rep hxy) (isUnit_bracket_rep hxu) (isUnit_bracket_rep hyu)
  exact ⟨g, smul_eq_of_rep g α h0, smul_eq_of_rep g β hi, smul_eq_of_rep g γ h1⟩

/-- **Simple transitivity**: an element of `GL(2, K)` fixing `0`, `∞` and `1` is a scalar,
i.e. the identity of `PGL(2, K)`. -/
theorem eq_smul_one_of_smul_fixes_frame (g : (Module.End K (K × K))ˣ)
    (h0 : g • ((0 : K) : OnePoint K) = ((0 : K) : OnePoint K)) (hi : g • (∞ : OnePoint K) = ∞)
    (h1 : g • ((1 : K) : OnePoint K) = ((1 : K) : OnePoint K)) :
    ∃ α : K, (g : Module.End K (K × K)) = α • 1 := by
  have fix : ∀ x : OnePoint K, g • x = x →
      ∃ t : K, (g : Module.End K (K × K)) (rep x) = t • rep x := by
    intro x hx
    obtain ⟨s, hs⟩ := rep_smul g x
    rw [hx] at hs
    refine ⟨((s⁻¹ : Kˣ) : K), ?_⟩
    conv_rhs => rw [hs]
    rw [smul_smul, Units.inv_mul, one_smul]
  obtain ⟨α, hα⟩ := fix _ h0
  obtain ⟨β, hβ⟩ := fix _ hi
  obtain ⟨γ, hγ⟩ := fix _ h1
  exact ⟨α, eq_smul_one_of_fixes_frame _ α β γ hα hβ hγ⟩

end Hyperbolic

end
