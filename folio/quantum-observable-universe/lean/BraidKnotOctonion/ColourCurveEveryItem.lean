import QOU.MassTheory.ColourCubicProjectiveIso
import QOU.BringsSurface.ColorEllipticStatement
import BraidKnotOctonion.ColourCurveGenus
import Mathlib.Algebra.CubicDiscriminant

/-!
# The two elliptic curves of the colour cubic, every item

On Bring's curve each colour coordinate `x_i`, `i = 2, 3, 4`, satisfies `h₃(x_i, x₀, x₁) = 0`.

* `three_roots`: in the chart `x₁ = 1` the cubic `F(X, x₀)` is `(X - x₂)(X - x₃)(X - x₄)`.
* `singular_iff`: the plane cubic `h₃ = 0` is smooth over every ring in which `10` is a unit: at a point of the cubic,
  the partial derivatives generate the same ideal as the coordinates, up to radical.
* `disc_hom`: if the cubic `h₃(X, z, w)` has the roots `r₁, r₂, r₃`, then `-D(z, w)` is the product of the squares of
  the differences of the roots. So two of the three points of a fibre coincide exactly at the zeros of `D`.
* `fibre`: the curve `y² = F(X, z)` has `c₄ = -16 (2z² + z + 2)` and discriminant `-16 D(z, 1)`. So it is elliptic
  exactly when `2` and `D(z, 1)` are units, with `j · D(z, 1) = 256 (2z² + z + 2)³`, and `j` is not constant.
* `color_elliptic_every_item`: all of it, with the genus of the colour curve from `ColourCurveGenus.colour_field`.
-/

set_option autoImplicit false

open Polynomial

namespace QOU.BraidKnotOctonion.ColourCurve

open QOU.Brings.ColorEllipticStatement

variable {R : Type*} [CommRing R]

theorem h3_colour (h6 : IsUnit (6 : R)) {x : Fin 5 → R} (p1 : pSum 1 x = 0) (p2 : pSum 2 x = 0) (p3 : pSum 3 x = 0) :
    h3 (x 2) (x 0) (x 1) = 0 ∧ h3 (x 3) (x 0) (x 1) = 0 ∧ h3 (x 4) (x 0) (x 1) = 0 := by
  simp only [pSum, Fin.sum_univ_five] at p1 p2 p3
  have key : ∀ a b c u v : R, u + v + a + b + c = 0 → u ^ 2 + v ^ 2 + a ^ 2 + b ^ 2 + c ^ 2 = 0 →
      u ^ 3 + v ^ 3 + a ^ 3 + b ^ 3 + c ^ 3 = 0 → h3 a u v = 0 := fun a b c u v e1 e2 e3 => by
    have := h3_mem_ideal ![u, v, a, b, c]
    simp only [pSum, Fin.sum_univ_five] at this
    refine h6.mul_right_eq_zero.1 (this.trans ?_)
    show _ * (u ^ 1 + v ^ 1 + a ^ 1 + b ^ 1 + c ^ 1) + _ * (u ^ 2 + v ^ 2 + a ^ 2 + b ^ 2 + c ^ 2) +
      2 * (u ^ 3 + v ^ 3 + a ^ 3 + b ^ 3 + c ^ 3) = 0
    simp only [pow_one]
    rw [e1, e2, e3]; ring
  exact ⟨key _ (x 3) (x 4) _ _ (by linear_combination p1) p2 p3,
    key _ (x 2) (x 4) _ _ (by linear_combination p1) (by linear_combination p2) (by linear_combination p3),
    key _ (x 2) (x 3) _ _ (by linear_combination p1) (by linear_combination p2) (by linear_combination p3)⟩

theorem three_roots (h6 : IsUnit (6 : R)) {x : Fin 5 → R} (p1 : pSum 1 x = 0) (p2 : pSum 2 x = 0) (p3 : pSum 3 x = 0)
    (h1 : x 1 = 1) (X : R) : F X (x 0) = (X - x 2) * (X - x 3) * (X - x 4) := by
  simp only [pSum, Fin.sum_univ_five, h1] at p1 p2 p3
  refine sub_eq_zero.1 (h6.mul_right_eq_zero.1 ?_)
  obtain ⟨u, hu⟩ : ∃ u, u = x 0 := ⟨_, rfl⟩
  have e4 : x 4 = -(1 + u + x 2 + x 3) := by rw [hu]; linear_combination p1
  rw [← hu] at p1 p2 p3 ⊢
  rw [e4] at p2 p3 ⊢
  unfold F
  linear_combination 2 * p3 + 3 * (X + u + 1) * p2

/-- The partial derivative of `h₃` in its first argument; `h₃` is symmetric. -/
def hd (a b c : R) : R := 3 * a ^ 2 + 2 * a * b + 2 * a * c + b ^ 2 + c ^ 2 + b * c

theorem hd_spec (a b c t : R) :
    h3 (a + t) b c = h3 a b c + t * hd a b c + t ^ 2 * (3 * a + b + c + t) ∧ h3 a b c = h3 b a c ∧
      h3 a b c = h3 c a b := by
  unfold h3 hd; refine ⟨by ring, by ring, by ring⟩

theorem pow_four_mem (h10 : IsUnit (10 : R)) (a b c : R) (I : Ideal R) (h0 : h3 a b c ∈ I) (ha : hd a b c ∈ I)
    (hb : hd b a c ∈ I) : a ^ 4 ∈ I := by
  have h20 : IsUnit (20 : R) := by
    have h2 : IsUnit (2 : R) := isUnit_of_dvd_unit ⟨5, by norm_num⟩ h10
    have := h2.mul h10; norm_num at this; exact this
  have e : 20 * a ^ 4 = (5 * a ^ 2 - 4 * a * b - 5 * a * c + 4 * b * c) * hd a b c + (b ^ 2 - b * c) * hd b a c +
      (5 * a - 3 * b) * h3 a b c := by unfold h3 hd; ring
  refine (Ideal.unit_mul_mem_iff_mem I h20).1 (e ▸ ?_)
  exact I.add_mem (I.add_mem (I.mul_mem_left _ ha) (I.mul_mem_left _ hb)) (I.mul_mem_left _ h0)

/-- **The colour curve is smooth**: at a point of the projective plane, the cubic and its partial derivatives have no
common zero. -/
theorem smooth (h10 : IsUnit (10 : R)) {a b c : R} (hP : Ideal.span {a, b, c} = ⊤) :
    Ideal.span {h3 a b c, hd a b c, hd b a c, hd c a b} = ⊤ := by
  by_contra hne
  obtain ⟨m, hm, hle⟩ := Ideal.exists_le_maximal _ hne
  have mem : ∀ y ∈ ({h3 a b c, hd a b c, hd b a c, hd c a b} : Set R), y ∈ m := fun y hy => hle (Ideal.subset_span hy)
  have m0 := mem _ (Or.inl rfl)
  have ma := mem _ (Or.inr (Or.inl rfl))
  have mb := mem _ (Or.inr (Or.inr (Or.inl rfl)))
  have mc := mem _ (Or.inr (Or.inr (Or.inr rfl)))
  have hd_symm : ∀ x y z : R, hd x y z = hd x z y := fun x y z => by unfold hd; ring
  refine hm.ne_top (top_le_iff.1 (hP ▸ Ideal.span_le.2 ?_))
  rintro _ (rfl | rfl | rfl)
  · exact hm.isPrime.mem_of_pow_mem 4 (pow_four_mem h10 _ _ _ m m0 ma mb)
  · exact hm.isPrime.mem_of_pow_mem 4 (pow_four_mem h10 _ _ _ m ((hd_spec a _ c 0).2.1 ▸ m0) mb ma)
  · exact hm.isPrime.mem_of_pow_mem 4 (pow_four_mem h10 _ _ _ m ((hd_spec a b _ 0).2.2 ▸ m0) mc (hd_symm a b _ ▸ ma))

/-- If the cubic in `X` splits, its sextic is minus the product of the squared differences of the roots. -/
theorem disc_hom {z w r₁ r₂ r₃ : R}
    (h : h3 (X : R[X]) (C z) (C w) = (X - C r₁) * (X - C r₂) * (X - C r₃)) :
    -D z w = ((r₁ - r₂) * (r₁ - r₃) * (r₂ - r₃)) ^ 2 := by
  have e : (⟨1, z + w, z ^ 2 + z * w + w ^ 2, z ^ 3 + z ^ 2 * w + z * w ^ 2 + w ^ 3⟩ : Cubic R) =
      ⟨1, -(r₁ + r₂ + r₃), r₁ * r₂ + r₁ * r₃ + r₂ * r₃, -(r₁ * r₂ * r₃)⟩ := by
    refine (Cubic.toPoly_injective _ _).1 ?_
    have l : h3 (X : R[X]) (C z) (C w) = Cubic.toPoly ⟨1, z + w, z ^ 2 + z * w + w ^ 2,
        z ^ 3 + z ^ 2 * w + z * w ^ 2 + w ^ 3⟩ := by
      simp only [Cubic.toPoly, h3, map_add, map_mul, map_pow, map_one]; ring
    rw [← l, h]
    simp only [Cubic.toPoly, map_add, map_mul, map_neg, map_one]; ring
  injection e with _ e1 e2 e3
  have hD : -D z w = (z + w) ^ 2 * (z ^ 2 + z * w + w ^ 2) ^ 2 - 4 * (z ^ 2 + z * w + w ^ 2) ^ 3 -
      4 * (z + w) ^ 3 * (z ^ 3 + z ^ 2 * w + z * w ^ 2 + w ^ 3) - 27 * (z ^ 3 + z ^ 2 * w + z * w ^ 2 + w ^ 3) ^ 2 +
      18 * (z + w) * (z ^ 2 + z * w + w ^ 2) * (z ^ 3 + z ^ 2 * w + z * w ^ 2 + w ^ 3) := by unfold D; ring
  rw [hD, e1, e2, e3]; ring

/-- The fibrewise curve `y² = F(X, z)`. -/
def fibreCurve (z : R) : WeierstrassCurve R := ⟨0, z + 1, 0, z ^ 2 + z + 1, z ^ 3 + z ^ 2 + z + 1⟩

theorem fibre_equation (z x y : R) : (fibreCurve z).toAffine.Equation x y ↔ y ^ 2 = F x z := by
  rw [WeierstrassCurve.Affine.equation_iff]
  simp only [fibreCurve, F]
  constructor <;> intro h <;> linear_combination h

theorem fibre_invariants (z : R) : (fibreCurve z).c₄ = -16 * (2 * z ^ 2 + z + 2) ∧ (fibreCurve z).Δ = -16 * D z 1 := by
  simp only [fibreCurve, WeierstrassCurve.c₄, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
    WeierstrassCurve.b₆, WeierstrassCurve.b₈, D]
  constructor <;> ring

theorem fibre_isElliptic (z : R) : (fibreCurve z).IsElliptic ↔ IsUnit (2 : R) ∧ IsUnit (D z 1) := by
  rw [WeierstrassCurve.isElliptic_iff, (fibre_invariants z).2, IsUnit.mul_iff,
    show (-16 : R) = -(2 ^ 4) by norm_num, IsUnit.neg_iff, isUnit_pow_iff four_ne_zero]

theorem fibre_j (z : R) [(fibreCurve z).IsElliptic] : (fibreCurve z).j * D z 1 = 256 * (2 * z ^ 2 + z + 2) ^ 3 := by
  obtain ⟨h2, -⟩ := (fibre_isElliptic z).1 inferInstance
  have h : (((fibreCurve z).Δ'⁻¹ : Rˣ) : R) * (-16 * D z 1) = 1 := by
    rw [← (fibre_invariants z).2, ← WeierstrassCurve.coe_Δ', Units.inv_mul]
  have h16 : IsUnit (16 : R) := by have := h2.pow 4; norm_num at this; exact this
  refine sub_eq_zero.1 (h16.mul_right_eq_zero.1 ?_)
  rw [WeierstrassCurve.j, (fibre_invariants z).1]
  linear_combination 4096 * (2 * z ^ 2 + z + 2) ^ 3 * h

/-- The `j`-invariant is not constant: the values at `z = 0` and `z = 1` differ. -/
theorem j_not_constant [Nontrivial R] (h10 : IsUnit (10 : R)) :
    ¬ ∃ c : R, ∀ z : R, c * D z 1 = 256 * (2 * z ^ 2 + z + 2) ^ 3 := by
  rintro ⟨c, hc⟩
  have h0 := hc 0
  have h1 := hc 1
  unfold D at h0 h1
  have h2 : IsUnit (2 : R) := isUnit_of_dvd_unit ⟨5, by norm_num⟩ h10
  have h100 : (10 ^ 2 * 2 ^ 7 : R) = 0 := by linear_combination 25 * h0 - 2 * h1
  exact ((h10.pow 2).mul (h2.pow 7)).ne_zero h100

/-- Where two roots collide the fibrewise curve has a singular point. -/
theorem fibre_singular {z r s : R} (h : h3 (X : R[X]) (C z) (C 1) = (X - C r) * (X - C r) * (X - C s)) :
    D z 1 = 0 ∧ (fibreCurve z).toAffine.Equation r 0 ∧ ¬ (fibreCurve z).toAffine.Nonsingular r 0 := by
  have h0 := disc_hom h
  rw [sub_self, zero_mul, zero_mul, zero_pow two_ne_zero, neg_eq_zero] at h0
  have hF : F r z = 0 := by
    have := congrArg (eval r) h
    simp only [h3, eval_add, eval_mul, eval_pow, eval_X, eval_C, eval_sub, sub_self, zero_mul] at this
    rw [← this]; unfold F; ring
  have hF' : 3 * r ^ 2 + 2 * (z + 1) * r + (z ^ 2 + z + 1) = 0 := by
    have := congrArg (fun p => eval r (derivative p)) h
    simp only [h3, derivative_mul, derivative_add, derivative_sub, derivative_X, derivative_C, eval_add,
      eval_mul, eval_pow, eval_X, eval_C, eval_sub, sub_self, zero_mul, mul_zero, add_zero, eval_zero, eval_one,
      derivative_pow] at this
    linear_combination this
  refine ⟨h0, (fibre_equation z r 0).2 (by rw [hF]; ring), fun hn => ?_⟩
  rw [WeierstrassCurve.Affine.nonsingular_iff] at hn
  simp only [fibreCurve] at hn
  rcases hn.2 with h1 | h1
  · exact h1 (by linear_combination -hF')
  · exact h1 (by ring)

section all

open QOU.Mass.ColourCubicProjectiveIso ColourCurveGenus RiemannRoch IntermediateField WeierstrassCurve.Projective

universe u v

/-- **The two elliptic curves of the colour cubic, every item.**

(0) On Bring's equations each colour satisfies `h₃(x_i, x₀, x₁) = 0`, and in the chart `x₁ = 1` the cubic `F(X, x₀)`
has the three roots `x₂, x₃, x₄`.
(1) The colour curve `h₃ = 0` is a smooth plane cubic when `10` is a unit, carried by an automorphism of the projective
plane to the elliptic curve 50a1, with `c₄ = 25`, `Δ = -1250` and `2 j = -25`. Its function field is the field of
invariants of the exchange of the two other colours on Bring's curve, and has genus one. The projection to `z : w` has
three points in each fibre, and two of them coincide exactly at the zeros of `D`; `D(1, 0) = 16`.
(2) The curve `y² = F(X, z)` is elliptic exactly when `2` and `D(z, 1)` are units, with
`j · D(z, 1) = 256 (2z² + z + 2)³`; the `j`-invariant is not constant, and where two roots coincide the curve has a
singular point. -/
theorem color_elliptic_every_item :
    (∀ {R : Type u} [CommRing R], IsUnit (6 : R) → ∀ x : Fin 5 → R, pSum 1 x = 0 → pSum 2 x = 0 → pSum 3 x = 0 →
      (h3 (x 2) (x 0) (x 1) = 0 ∧ h3 (x 3) (x 0) (x 1) = 0 ∧ h3 (x 4) (x 0) (x 1) = 0) ∧
      (x 1 = 1 → ∀ X, F X (x 0) = (X - x 2) * (X - x 3) * (X - x 4))) ∧
    (∀ {R : Type u} [CommRing R] (X z : R), F X z = h3 X z 1) ∧
    (∀ {R : Type u} [CommRing R],
      (∀ a b c t : R, h3 (a + t) b c = h3 a b c + t * hd a b c + t ^ 2 * (3 * a + b + c + t) ∧
        h3 a b c = h3 b a c ∧ h3 a b c = h3 c a b) ∧
      (IsUnit (10 : R) → ∀ a b c : R, Ideal.span {a, b, c} = ⊤ →
        Ideal.span {h3 a b c, hd a b c, hd b a c, hd c a b} = ⊤) ∧
      (∀ h5 : IsUnit (5 : R), (∀ v, planeEquiv h5 ⟦v⟧ = ⟦toE v⟧ ∧ (planeEquiv h5).symm ⟦v⟧ = ⟦toC v⟧) ∧
        ∀ v, (W50a1 R).toProjective.Equation (toE v) ↔ h3 (v 0) (v 1) (v 2) = 0) ∧
      (W50a1 R).c₄ = 25 ∧ (W50a1 R).Δ = -1250 ∧
      (IsUnit (2 : R) → IsUnit (5 : R) → ∃ h : (W50a1 R).IsElliptic,
        2 * @WeierstrassCurve.j R _ (W50a1 R) h = -25)) ∧
    (∀ {k : Type u} [CommRing k] [CharZero k] (hk : IsField k) (_ : ∀ p : k[X], p.degree ≠ 0 → ∃ x, p.IsRoot x)
      {E : Type v} [CommRing E] (hE : IsField E) [Algebra k E],
      letI := hk.toField
      letI := hE.toField
      ∀ {z : Fin 5 → E}, IsBring k z → ∀ a b c : Fin 5, ({a, b, c} : Finset (Fin 5)) = {2, 3, 4} →
        ∃ σ : E ≃ₐ[k] E, (∀ i j, σ (z i / z j) = z (Equiv.swap b c i) / z (Equiv.swap b c j)) ∧ orderOf σ = 2 ∧
          (∀ f, f ∈ adjoin k {z 0 / z 1, z a / z 1} ↔ σ f = f) ∧
          HasGenus hk (adjoin k {z 0 / z 1, z a / z 1}) (Field.toIsField _) 1) ∧
    (∀ {R : Type u} [CommRing R] (z w r₁ r₂ r₃ : R),
      h3 (X : R[X]) (C z) (C w) = (X - C r₁) * (X - C r₂) * (X - C r₃) →
        -D z w = ((r₁ - r₂) * (r₁ - r₃) * (r₂ - r₃)) ^ 2) ∧
    (∀ {R : Type u} [CommRing R], D (1 : R) 0 = 16 ∧
      ∀ z : R, disc3 (z + 1) (z ^ 2 + z + 1) (z ^ 3 + z ^ 2 + z + 1) = -D z 1) ∧
    (∀ {R : Type u} [CommRing R], (∀ z x y : R, (fibreCurve z).toAffine.Equation x y ↔ y ^ 2 = F x z) ∧
      (∀ z : R, (fibreCurve z).IsElliptic ↔ IsUnit (2 : R) ∧ IsUnit (D z 1)) ∧
      (∀ (z : R) [(fibreCurve z).IsElliptic], (fibreCurve z).j * D z 1 = 256 * (2 * z ^ 2 + z + 2) ^ 3) ∧
      (Nontrivial R → IsUnit (10 : R) → ¬ ∃ c : R, ∀ z : R, c * D z 1 = 256 * (2 * z ^ 2 + z + 2) ^ 3) ∧
      ∀ z r s : R, h3 (X : R[X]) (C z) (C 1) = (X - C r) * (X - C r) * (X - C s) →
        D z 1 = 0 ∧ (fibreCurve z).toAffine.Equation r 0 ∧ ¬ (fibreCurve z).toAffine.Nonsingular r 0) := by
  refine ⟨fun h6 x p1 p2 p3 => ⟨h3_colour h6 p1 p2 p3, fun h1 X => three_roots h6 p1 p2 p3 h1 X⟩, F_eq_h3,
    fun {R} _ => ⟨hd_spec, fun h a b c hP => smooth h hP, fun h5 => ⟨fun v => ⟨rfl, rfl⟩, fun v => ?_⟩, W50a1_c₄, W50a1_Δ,
      fun h2 h5 => ⟨isElliptic h2 h5, two_mul_j h2 h5⟩⟩, fun hk hroot => colour_field hk hroot,
    fun z w r₁ r₂ r₃ h => disc_hom h, fun {R} _ => ⟨(disc_F 0).2, fun z => (disc_F z).1⟩,
    fun {R} _ => ⟨fibre_equation, fibre_isElliptic, fun z => fibre_j z, fun _ h => j_not_constant h,
      fun z r s h => fibre_singular h⟩⟩
  rw [equation_toE_iff h5]
  refine iff_of_eq (congrArg (· = 0) ?_)
  unfold colourAt ColourCubicHomogeneous.colourCubicHom h3; ring

end all

end QOU.BraidKnotOctonion.ColourCurve
