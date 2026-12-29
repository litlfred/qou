import QOU.MathlibExt.HasseWeil.CoprimeForms
import Mathlib.Tactic.FieldSimp

/-!
# The degree recurrence along `P₀ - n Q`

Over a field `L` containing `F[t]`, with `Q = (t, y)` the generic point of a Weierstrass curve
over `F`, every point `P₀ - n Q` has an `x`-coordinate given by a coprime pair of polynomials,
provided `P₀` and `P₀ - Q` do. The degrees `d n` of these pairs satisfy
`d (n + 1) + d (n - 1) = 2 * d n + 2` (`exists_degree`). This is the main step of Manin's proof of
Hasse's bound.

## References

* [Yu. I. Manin, *On cubic congruences to a prime modulus*, Izv. Akad. Nauk SSSR 20 (1956)]
* [J. S. Chahal and B. Osserman, *The Riemann hypothesis for elliptic curves*, Amer. Math. Monthly
  115 (2008)]
* [J. H. Silverman, *The Arithmetic of Elliptic Curves*, V.1]
-/

set_option autoImplicit false

open Polynomial WeierstrassCurve WeierstrassCurve.Affine

namespace WeierstrassCurve.Manin

section field
variable {L : Type*} [Field L] [DecidableEq L] {V : Affine L}

def psi (V : Affine L) (x₁ x₂ : L) : L :=
  2 * x₁ * x₂ * (x₁ + x₂) + V.b₂ * x₁ * x₂ + V.b₄ * (x₁ + x₂) + V.b₆
def phi (V : Affine L) (x₁ x₂ : L) : L :=
  x₁ ^ 2 * x₂ ^ 2 - V.b₄ * x₁ * x₂ - V.b₆ * (x₁ + x₂) - V.b₈

omit [DecidableEq L] in
theorem numer_add (V : Affine L) {x₁ x₂ y₁ y₂ : L} (h₁ : V.Equation x₁ y₁) (h₂ : V.Equation x₂ y₂) :
    ((y₁ - y₂) ^ 2 + V.a₁ * (x₁ - x₂) * (y₁ - y₂) - (V.a₂ + x₁ + x₂) * (x₁ - x₂) ^ 2)
      + ((y₁ - V.negY x₂ y₂) ^ 2 + V.a₁ * (x₁ - x₂) * (y₁ - V.negY x₂ y₂)
          - (V.a₂ + x₁ + x₂) * (x₁ - x₂) ^ 2) = psi V x₁ x₂ := by
  rw [equation_iff'] at h₁ h₂
  simp only [psi, negY, b₂, b₄, b₆]
  linear_combination 2 * h₁ + 2 * h₂

omit [DecidableEq L] in
theorem numer_mul (V : Affine L) {x₁ x₂ y₁ y₂ : L} (h₁ : V.Equation x₁ y₁) (h₂ : V.Equation x₂ y₂) :
    ((y₁ - y₂) ^ 2 + V.a₁ * (x₁ - x₂) * (y₁ - y₂) - (V.a₂ + x₁ + x₂) * (x₁ - x₂) ^ 2)
      * ((y₁ - V.negY x₂ y₂) ^ 2 + V.a₁ * (x₁ - x₂) * (y₁ - V.negY x₂ y₂)
          - (V.a₂ + x₁ + x₂) * (x₁ - x₂) ^ 2) = (x₁ - x₂) ^ 2 * phi V x₁ x₂ := by
  rw [equation_iff'] at h₁ h₂
  obtain ⟨a₁, a₂, a₃, a₄, a₆⟩ := V
  simp only [phi, negY, b₄, b₆, b₈] at *
  linear_combination (a₁^2*x₁*x₂ - a₁^2*x₂^2 + a₁*a₃*x₁ - a₁*a₃*x₂ + a₁*x₁*y₁ - 2*a₁*x₂*y₂ - a₂*x₁^2 + 4*a₂*x₁*x₂ - 2*a₂*x₂^2 + a₃*y₁ - 2*a₃*y₂ + a₄*x₁ + a₆ - x₁^3 + 2*x₁^2*x₂ + 2*x₁*x₂^2 - 2*x₂^3 + y₁^2 - 2*y₂^2) * h₁ + (-a₁^2*x₁^2 + a₁^2*x₁*x₂ - a₁*a₃*x₁ + a₁*a₃*x₂ + a₁*x₂*y₂ - 4*a₂*x₁^2 + 4*a₂*x₁*x₂ - a₂*x₂^2 + a₃*y₂ - 2*a₄*x₁ + a₄*x₂ - a₆ - 4*x₁^3 + 2*x₁^2*x₂ + 2*x₁*x₂^2 - x₂^3 + y₂^2) * h₂

theorem addX_mul {x₁ x₂ y₁ y₂ : L} (hx : x₁ ≠ x₂) :
    V.addX x₁ x₂ (V.slope x₁ x₂ y₁ y₂) * (x₁ - x₂) ^ 2
      = (y₁ - y₂) ^ 2 + V.a₁ * (x₁ - x₂) * (y₁ - y₂) - (V.a₂ + x₁ + x₂) * (x₁ - x₂) ^ 2 := by
  have : x₁ - x₂ ≠ 0 := sub_ne_zero.2 hx
  rw [slope_of_X_ne hx, addX]
  simp only [div_eq_mul_inv]
  linear_combination ((y₁ - y₂) ^ 2 * ((x₁ - x₂) * (x₁ - x₂)⁻¹ + 1) + V.a₁ * (y₁ - y₂) * (x₁ - x₂)) *
    mul_inv_cancel₀ this

/-- `(X : Z)` are projective coordinates of `x(P)`. -/
def XRel : V.Point → L → L → Prop
  | .zero, _, Z => Z = 0
  | .some x _ _, X, Z => X = x * Z

omit [DecidableEq L] in
theorem XRel.neg {P : V.Point} {X Z : L} (h : XRel P X Z) : XRel (-P) X Z := by
  cases P with
  | zero => exact h
  | some _ _ hP => rw [Point.neg_some]; exact h

omit [DecidableEq L] in
theorem XRel.cross {P : V.Point} {X Z X' Z' : L} (h : XRel P X Z) (h' : XRel P X' Z') :
    X * Z' = X' * Z := by
  cases P with
  | zero => simp only [XRel] at h h'; simp [h, h']
  | some _ _ hP => simp only [XRel] at h h'; rw [h, h']; ring

theorem minors_double {t y X Z X₁ Z₁ X₂ Z₂ : L} (hQ : V.Nonsingular t y)
    (h : X = t * Z) (h₁ : XRel (Point.some _ _ hQ + Point.some _ _ hQ) X₁ Z₁) (h₂ : Z₂ = 0) :
    (2 * X * t * (X + t * Z) + V.b₂ * X * Z * t + V.b₄ * Z * (X + t * Z) + V.b₆ * Z ^ 2)
        * (X₁ * X₂)
      = (X₁ * Z₂ + X₂ * Z₁)
        * (X ^ 2 * t ^ 2 - V.b₄ * X * Z * t - V.b₆ * Z * (X + t * Z) - V.b₈ * Z ^ 2) := by
  have hE := (equation_iff' ..).1 hQ.1
  subst h; subst h₂
  by_cases hy : y = V.negY t y
  · rw [Point.add_self_of_Y_eq hy] at h₁
    have h₁ : Z₁ = 0 := h₁
    subst h₁
    have h0 : 2 * y + V.a₁ * t + V.a₃ = 0 := by rw [negY] at hy; linear_combination hy
    simp only [b₂, b₄, b₆]
    linear_combination (Z ^ 2 * X₁ * X₂) * ((2 * y + V.a₁ * t + V.a₃) * h0 - 4 * hE)
  · rw [Point.add_self_of_Y_ne hy] at h₁
    have h₁ : X₁ = V.addX t t (V.slope t t y y) * Z₁ := h₁
    have h0 : y - V.negY t y ≠ 0 := sub_ne_zero.2 hy
    have key : V.addX t t (V.slope t t y y) * (y - V.negY t y) ^ 2
        = t ^ 4 - V.b₄ * t ^ 2 - 2 * V.b₆ * t - V.b₈ := by
      rw [slope_of_Y_ne rfl hy, addX]
      field_simp
      obtain ⟨a₁, a₂, a₃, a₄, a₆⟩ := V
      simp only [negY, b₄, b₆, b₈] at *
      linear_combination (-(a₁ ^ 2 + 4 * a₂ + 8 * t)) * hE
    rw [h₁]
    have h2 : (y - V.negY t y) ^ 2 = 4 * t ^ 3 + V.b₂ * t ^ 2 + 2 * V.b₄ * t + V.b₆ := by
      simp only [negY, b₂, b₄, b₆]; linear_combination 4 * hE
    rw [h2] at key
    linear_combination (Z ^ 2 * Z₁ * X₂) * key

theorem minors {t y : L} (hQ : V.Nonsingular t y) {P : V.Point} {X Z X₁ Z₁ X₂ Z₂ : L}
    (h : XRel P X Z) (h₁ : XRel (P + Point.some _ _ hQ) X₁ Z₁) (h₂ : XRel (P - Point.some _ _ hQ) X₂ Z₂) :
    let A := (X - t * Z) ^ 2
    let B := 2 * X * t * (X + t * Z) + V.b₂ * X * Z * t + V.b₄ * Z * (X + t * Z) + V.b₆ * Z ^ 2
    let C := X ^ 2 * t ^ 2 - V.b₄ * X * Z * t - V.b₆ * Z * (X + t * Z) - V.b₈ * Z ^ 2
    A * (X₁ * Z₂ + X₂ * Z₁) = Z₁ * Z₂ * B ∧ A * (X₁ * X₂) = Z₁ * Z₂ * C ∧
      B * (X₁ * X₂) = (X₁ * Z₂ + X₂ * Z₁) * C := by
  intro A B C
  cases P with
  | zero =>
    change XRel (0 + Point.some _ _ hQ) _ _ at h₁
    change XRel (0 - Point.some _ _ hQ) _ _ at h₂
    rw [zero_add] at h₁
    rw [zero_sub, Point.neg_some] at h₂
    simp only [XRel] at h h₁ h₂
    subst h; subst h₁; subst h₂
    refine ⟨?_, ?_, ?_⟩ <;> simp only [A, B, C] <;> ring
  | @some x₁ y₁ hP =>
    by_cases hx : x₁ = t
    · subst hx
      have h : X = x₁ * Z := h
      have hA : A = 0 := by simp only [A, h]; ring
      have hcase : (y₁ = y) ∨ (y₁ = V.negY x₁ y) := Y_eq_of_X_eq hP.1 hQ.1 rfl
      rcases hcase with rfl | rfl
      · rw [sub_self] at h₂
        have h₂ : Z₂ = 0 := h₂
        refine ⟨by rw [hA, h₂]; ring, by rw [hA, h₂]; ring, ?_⟩
        exact minors_double hQ h h₁ h₂
      · have hn : Point.some _ _ hP = -Point.some _ _ hQ := by rw [Point.neg_some]
        rw [hn, neg_add_cancel] at h₁
        have h₁ : Z₁ = 0 := h₁
        rw [hn] at h₂
        have h₂ := h₂.neg
        rw [neg_sub, sub_neg_eq_add] at h₂
        refine ⟨by rw [hA, h₁]; ring, by rw [hA, h₁]; ring, ?_⟩
        have := minors_double (X₂ := X₁) hQ h h₂ h₁
        simp only [B, C]
        linear_combination this
    · have h : X = x₁ * Z := h
      rw [Point.add_of_X_ne hx] at h₁
      rw [sub_eq_add_neg, Point.neg_some, Point.add_of_X_ne hx] at h₂
      have h₁ : X₁ = _ * Z₁ := h₁
      have h₂ : X₂ = _ * Z₂ := h₂
      have e₁ := addX_mul (V := V) (y₁ := y₁) (y₂ := y) hx
      have e₂ := addX_mul (V := V) (y₁ := y₁) (y₂ := V.negY t y) hx
      set u := V.addX x₁ t (V.slope x₁ t y₁ y)
      set v := V.addX x₁ t (V.slope x₁ t y₁ (V.negY t y))
      have hD : (x₁ - t) ^ 2 ≠ 0 := pow_ne_zero 2 (sub_ne_zero.2 hx)
      have hs : (u + v) * (x₁ - t) ^ 2 = psi V x₁ t := by
        rw [add_mul, e₁, e₂]; exact numer_add V hP.1 hQ.1
      have hp : (u * v) * (x₁ - t) ^ 2 = phi V x₁ t := by
        apply mul_left_cancel₀ hD
        rw [← numer_mul V hP.1 hQ.1, ← e₁, ← e₂]; ring
      have hsp : psi V x₁ t * (u * v) = (u + v) * phi V x₁ t := by rw [← hs, ← hp]; ring
      rw [h₁, h₂]
      simp only [A, B, C, h]
      simp only [psi, phi] at hs hp hsp
      refine ⟨?_, ?_, ?_⟩
      · linear_combination (Z ^ 2 * Z₁ * Z₂) * hs
      · linear_combination (Z ^ 2 * Z₁ * Z₂) * hp
      · linear_combination (Z ^ 2 * Z₁ * Z₂) * hsp
end field

section seq
variable {F : Type*} [Field F] [DecidableEq F] {L : Type*} [Field L] [DecidableEq L] (W : WeierstrassCurve F)
  (φ : F[X] →+* L)

/-- A coprime pair of polynomials representing `x(P)`. -/
def Rep (P : (W.map (φ.comp C)).toAffine.Point) (X Z : F[X]) : Prop :=
  IsCoprime X Z ∧ XRel P (φ X) (φ Z)

variable {W φ}

omit [DecidableEq F] [DecidableEq L] in
theorem Rep.neg {P : (W.map (φ.comp C)).toAffine.Point} {X Z : F[X]} (h : Rep W φ P X Z) :
    Rep W φ (-P) X Z := ⟨h.1, h.2.neg⟩

omit [DecidableEq F] in
theorem rep_minors (hφ : Function.Injective φ) {y : L}
    (hQ : (W.map (φ.comp C)).toAffine.Nonsingular (φ Polynomial.X) y)
    {P : (W.map (φ.comp C)).toAffine.Point} {X Z X₁ Z₁ X₂ Z₂ : F[X]}
    (h : XRel P (φ X) (φ Z)) (h₁ : XRel (P + Point.some _ _ hQ) (φ X₁) (φ Z₁))
    (h₂ : XRel (P - Point.some _ _ hQ) (φ X₂) (φ Z₂)) :
    formA X Z * (X₁ * Z₂ + X₂ * Z₁) = Z₁ * Z₂ * formB W X Z ∧
    formA X Z * (X₁ * X₂) = Z₁ * Z₂ * formC W X Z ∧
    formB W X Z * (X₁ * X₂) = (X₁ * Z₂ + X₂ * Z₁) * formC W X Z := by
  obtain ⟨e1, e2, e3⟩ := minors hQ h h₁ h₂
  simp only [map_b₂, map_b₄, map_b₆, map_b₈, RingHom.comp_apply] at e1 e2 e3
  refine ⟨hφ ?_, hφ ?_, hφ ?_⟩ <;>
    simp only [formA, formB, formC, map_mul, map_add, map_sub, map_pow, map_ofNat] <;> assumption

omit [DecidableEq L] in
theorem rep_of_frac (hφ : Function.Injective φ) {P : (W.map (φ.comp C)).toAffine.Point}
    {p r : F[X]} (hr : r ≠ 0) (h : XRel P (φ p) (φ r)) : ∃ X Z, Rep W φ P X Z := by
  have hg : EuclideanDomain.gcd p r ≠ 0 := fun h0 => hr (EuclideanDomain.gcd_eq_zero_iff.1 h0).2
  obtain ⟨p', hp'⟩ := EuclideanDomain.gcd_dvd_left p r
  obtain ⟨r', hr'⟩ := EuclideanDomain.gcd_dvd_right p r
  have hb := EuclideanDomain.gcd_eq_gcd_ab p r
  set g := EuclideanDomain.gcd p r
  have hg' : φ g ≠ 0 := (map_ne_zero_iff φ hφ).2 hg
  refine ⟨p', r', ⟨EuclideanDomain.gcdA p r, EuclideanDomain.gcdB p r, ?_⟩, ?_⟩
  · apply mul_left_cancel₀ hg
    linear_combination -hb - EuclideanDomain.gcdA p r * hp' - EuclideanDomain.gcdB p r * hr'
  · rw [hp', hr', map_mul, map_mul] at h
    cases P with
    | zero => exact (mul_eq_zero.1 h).resolve_left hg'
    | some _ _ hP =>
      simp only [XRel] at h ⊢
      apply mul_left_cancel₀ hg'
      rw [h]; ring

theorem rep_add (hW : W.Δ ≠ 0) (hφ : Function.Injective φ) {y : L}
    (hQ : (W.map (φ.comp C)).toAffine.Nonsingular (φ Polynomial.X) y)
    {P : (W.map (φ.comp C)).toAffine.Point} (h : ∃ X Z, Rep W φ P X Z)
    (h₂ : ∃ X Z, Rep W φ (P - Point.some _ _ hQ) X Z) :
    ∃ X Z, Rep W φ (P + Point.some _ _ hQ) X Z := by
  obtain ⟨X, Z, hc, h⟩ := h
  obtain ⟨X₂, Z₂, hc₂, h₂⟩ := h₂
  rcases hS : P + Point.some _ _ hQ with _ | ⟨x₃, y₃, h₃⟩
  · exact ⟨1, 0, isCoprime_one_left, by simp [XRel]⟩
  have h₁ : XRel (P + Point.some _ _ hQ) x₃ 1 := by rw [hS]; simp [XRel]
  obtain ⟨e1, e2, e3⟩ := minors hQ h h₁ h₂
  simp only [map_b₂, map_b₄, map_b₆, map_b₈, RingHom.comp_apply] at e1 e2 e3
  have hA : (φ X - φ Polynomial.X * φ Z) ^ 2 = φ (formA X Z) := by simp [formA]
  have hB : 2 * φ X * φ Polynomial.X * (φ X + φ Polynomial.X * φ Z) + φ (C W.b₂) * φ X * φ Z *
      φ Polynomial.X + φ (C W.b₄) * φ Z * (φ X + φ Polynomial.X * φ Z) + φ (C W.b₆) * φ Z ^ 2
      = φ (formB W X Z) := by
    simp only [formB, map_mul, map_add, map_pow, map_ofNat]
  have hC : φ X ^ 2 * φ Polynomial.X ^ 2 - φ (C W.b₄) * φ X * φ Z * φ Polynomial.X -
      φ (C W.b₆) * φ Z * (φ X + φ Polynomial.X * φ Z) - φ (C W.b₈) * φ Z ^ 2
      = φ (formC W X Z) := by
    simp only [formC, map_mul, map_add, map_sub, map_pow]
  rw [hA, hB] at e1
  rw [hA, hC] at e2
  rw [hB, hC] at e3
  obtain ⟨a, b, c, habc⟩ := span_forms W hW hc
  have hne : ¬ (formA X Z = 0 ∧ formB W X Z = 0 ∧ formC W X Z = 0) := by
    rintro ⟨r1, r2, r3⟩; rw [r1, r2, r3] at habc; simp at habc
  have h0 : ∀ {p : F[X]}, φ p = 0 → p = 0 := fun h => (map_eq_zero_iff φ hφ).1 h
  by_cases hA0 : formA X Z = 0
  · rw [hA0, map_zero] at e1 e2
    by_cases hZ₂ : Z₂ = 0
    · subst hZ₂
      have hX₂ : X₂ ≠ 0 := by rintro rfl; exact not_isCoprime_zero_zero hc₂
      have hX₂' : φ X₂ ≠ 0 := fun h => hX₂ (h0 h)
      simp only [map_zero, mul_zero, zero_add, mul_one] at e3
      have e3' : φ (formC W X Z) = x₃ * φ (formB W X Z) := by
        apply mul_left_cancel₀ hX₂'; linear_combination -e3
      by_cases hB0 : formB W X Z = 0
      · rw [hB0, map_zero, mul_zero] at e3'
        exact absurd ⟨hA0, hB0, h0 e3'⟩ hne
      · exact rep_of_frac hφ hB0 (p := formC W X Z) (by simpa [XRel] using e3')
    · have hZ₂' : φ Z₂ ≠ 0 := fun h => hZ₂ (h0 h)
      simp only [zero_mul, one_mul, zero_eq_mul, hZ₂', false_or] at e1 e2
      exact absurd ⟨hA0, h0 e1, h0 e2⟩ hne
  · by_cases hZ₂ : Z₂ = 0
    · subst hZ₂
      have hX₂ : X₂ ≠ 0 := by rintro rfl; exact not_isCoprime_zero_zero hc₂
      simp only [map_zero, mul_zero, zero_add, mul_one, zero_mul, mul_eq_zero] at e1
      rcases e1 with e1 | e1
      · exact absurd (h0 e1) hA0
      · exact absurd (h0 e1) hX₂
    · refine rep_of_frac hφ (mul_ne_zero hA0 hZ₂) (p := Z₂ * formB W X Z - formA X Z * X₂) ?_
      simp only [XRel, map_sub, map_mul]
      linear_combination -e1

/-- Along the progression `P₀ - n Q` the degree of `x` satisfies the parallelogram recurrence. -/
theorem exists_degree (hW : W.Δ ≠ 0) (hφ : Function.Injective φ) {y : L}
    (hQ : (W.map (φ.comp C)).toAffine.Nonsingular (φ Polynomial.X) y)
    (P₀ : (W.map (φ.comp C)).toAffine.Point) (h₀ : ∃ X Z, Rep W φ P₀ X Z)
    (h₁ : ∃ X Z, Rep W φ (P₀ - Point.some _ _ hQ) X Z) :
    ∃ d : ℤ → ℕ, (∀ n, ∃ X Z, Rep W φ (P₀ - n • Point.some _ _ hQ) X Z ∧ IsDeg X Z (d n)) ∧
      ∀ n, d (n + 1) + d (n - 1) = 2 * d n + 2 := by
  set Q := Point.some _ _ hQ with hQdef
  have em : ∀ n : ℤ, P₀ - (n - 1) • Q = (P₀ - n • Q) + Q := fun n => by rw [sub_smul]; simp; abel
  have ep : ∀ n : ℤ, P₀ - (n + 1) • Q = (P₀ - n • Q) - Q := fun n => by rw [add_smul]; simp; abel
  have down : ∀ n : ℤ, (∃ X Z, Rep W φ (P₀ - n • Q) X Z) →
      (∃ X Z, Rep W φ (P₀ - (n + 1) • Q) X Z) → ∃ X Z, Rep W φ (P₀ - (n - 1) • Q) X Z := by
    intro n a b
    rw [em]; rw [ep] at b
    exact rep_add hW hφ hQ a b
  have up : ∀ n : ℤ, (∃ X Z, Rep W φ (P₀ - n • Q) X Z) →
      (∃ X Z, Rep W φ (P₀ - (n - 1) • Q) X Z) → ∃ X Z, Rep W φ (P₀ - (n + 1) • Q) X Z := by
    rintro n ⟨X, Z, a⟩ ⟨X', Z', b⟩
    rw [ep]; rw [em] at b
    obtain ⟨X₃, Z₃, c⟩ := rep_add hW hφ hQ (P := -(P₀ - n • Q)) ⟨X, Z, a.neg⟩
      ⟨X', Z', by have := b.neg; rwa [neg_add, ← sub_eq_add_neg] at this⟩
    refine ⟨X₃, Z₃, ?_⟩
    have := c.neg
    rwa [neg_add, neg_neg, ← sub_eq_add_neg] at this
  have hnat : ∀ n : ℕ, (∃ X Z, Rep W φ (P₀ - (n : ℤ) • Q) X Z) ∧
      ∃ X Z, Rep W φ (P₀ - ((n : ℤ) + 1) • Q) X Z := by
    intro n
    induction n with
    | zero => exact ⟨by simpa using h₀, by simpa using h₁⟩
    | succ k ih => push_cast; exact ⟨ih.2, up _ ih.2 (by simpa using ih.1)⟩
  have hneg : ∀ n : ℕ, (∃ X Z, Rep W φ (P₀ - (-(n : ℤ)) • Q) X Z) ∧
      ∃ X Z, Rep W φ (P₀ - (-(n : ℤ) + 1) • Q) X Z := by
    intro n
    induction n with
    | zero => exact ⟨by simpa using h₀, by simpa using h₁⟩
    | succ k ih =>
      have e : (-((k + 1 : ℕ) : ℤ)) = -k - 1 := by push_cast; ring
      rw [e, sub_add_cancel]
      exact ⟨down _ ih.1 ih.2, ih.1⟩
  have hall : ∀ n : ℤ, ∃ X Z d, Rep W φ (P₀ - n • Q) X Z ∧ IsDeg X Z d := by
    intro n
    have : ∃ X Z, Rep W φ (P₀ - n • Q) X Z := by
      rcases Int.eq_nat_or_neg n with ⟨k, rfl | rfl⟩
      · exact (hnat k).1
      · exact (hneg k).1
    obtain ⟨X, Z, h⟩ := this
    obtain ⟨d, hd⟩ := exists_isDeg h.1
    exact ⟨X, Z, d, h, hd⟩
  choose X Z d hR hd using hall
  refine ⟨d, fun n => ⟨X n, Z n, hR n, hd n⟩, fun n => ?_⟩
  have h1 := (hR (n + 1)).2
  have h2 := (hR (n - 1)).2
  rw [ep] at h1; rw [em] at h2
  obtain ⟨e1, e2, e3⟩ := rep_minors hφ hQ (hR n).2 h2 h1
  rw [add_comm]
  exact parallelogram W hW (hR n).1 (hR (n - 1)).1 (hR (n + 1)).1 (hd n) (hd _) (hd _) e1 e2 e3
end seq

end WeierstrassCurve.Manin
