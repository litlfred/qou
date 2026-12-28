import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.Algebra.MvPolynomial.Derivation

set_option autoImplicit false

/-!
# The differentials of Bring's curve on an affine chart

Bring's curve is `e₁ = e₂ = e₃ = 0` in the projective space with coordinates `x₀, …, x₄`. Where one
coordinate is `1`, the other four satisfy three equations (`IsPoint`), and their universal solution
is the ring `Chart k`.

The `3 × 3` minors of the Jacobian matrix are Vandermonde products. They are the values of a
derivation (`minorDer`), by Lagrange's identities, and they generate the factor `50`
(`IsPoint.smooth`). So if `10` is invertible the differentials of the chart are free on one
generator `gen`, with `d x_i = m_i · gen` (`d_cx`, `gen_bijective`).
-/

namespace QOU.BringCanonicalRing

open MvPolynomial

/-! ### The identities behind the generator -/

section Identities
variable {B : Type*} [CommRing B] (x0 x1 x2 u : B)

/-- The first three elementary symmetric functions of `x0, x1, x2, u, 1` vanish. -/
structure IsPoint : Prop where
  one : x0 + x1 + x2 + u + 1 = 0
  two : x0 * x1 + x0 * x2 + x0 * u + x0 * 1 + x1 * x2 + x1 * u + x1 * 1 + x2 * u + x2 * 1 +
    u * 1 = 0
  three : x0 * x1 * x2 + x0 * x1 * u + x0 * x1 * 1 + x0 * x2 * u + x0 * x2 * 1 + x0 * u * 1 +
    x1 * x2 * u + x1 * x2 * 1 + x1 * u * 1 + x2 * u * 1 = 0

/-- The three minors of the Jacobian matrix: the Vandermonde products. -/
def vdm (a b c : B) : B := (a - b) * (a - c) * (b - c)

def m0 : B := vdm x1 x2 u
def m1 : B := -vdm x0 x2 u
def m2 : B := vdm x0 x1 u
def m3 : B := -vdm x0 x1 x2

/-- The four coefficients that write `50` with the minors. -/
def c0 : B := 25 * x1 * x0 * u ^ 2 + x1 * u ^ 3 - 17 * x1 * u ^ 2 - 13 * x1 * u - 4 * x1 + 5 *
  x0 ^ 2 * u - x0 ^ 2 - 3 * x0 * u - 2 * x0 - 9 * u ^ 2 + u + 4
def c1 : B := x1 * x0 ^ 2 * u - 4 * x1 * x0 - x1 * u ^ 2 + x1 * u - x0 ^ 2 * u ^ 2 - 7 * x0 ^ 2
  * u - 2 * x0 ^ 2 + 7 * x0 * u ^ 2 + 3 * x0 + u ^ 3 - u ^ 2
def c2 : B := -2 * x1 * x0 ^ 2 * u - x1 * x0 ^ 2 + x1 * x0 * u ^ 2 - 2 * x1 * x0 * u - 3 * x1 *
  x0 - x1 + x0 ^ 2 * u ^ 2 + 5 * x0 ^ 2 * u - 4 * x0 * u ^ 2 + 3 * u ^ 3
def c3 : B := -23 * x1 * x0 ^ 2 * u + 18 * x1 * x0 ^ 2 - 2 * x1 * x0 * u ^ 2 - 2 * x1 * x0 * u +
  10 * x1 * x0 - x1 * u ^ 3 - 3 * x1 * u + 5 * x1 + 6 * x0 ^ 2 - 4 * x0 * u ^ 3 - 6 * x0 * u ^ 2
  + x0 * u - x0 + 4 * u - 5

variable {x0 x1 x2 u}

theorem IsPoint.quad (h : IsPoint x0 x1 x2 u) :
    x1 ^ 2 + (x0 + (u + 1)) * x1 + (x0 ^ 2 + (u + 1) * x0 + (u ^ 2 + u + 1)) = 0 := by
  obtain ⟨h1, h2, -⟩ := h
  linear_combination (x0 + x1 + u + 1) * h1 - h2

theorem IsPoint.cub (h : IsPoint x0 x1 x2 u) :
    x0 ^ 3 + (u + 1) * x0 ^ 2 + (u ^ 2 + u + 1) * x0 + (u ^ 3 + u ^ 2 + u + 1) = 0 := by
  have hq := h.quad
  obtain ⟨h1, h2, h3⟩ := h
  obtain rfl : x2 = -(1 + x0 + x1 + u) := by linear_combination h1
  linear_combination h3 + (x0 + u + 1) * hq

/-- **The curve is smooth when `10` is invertible**: the minors generate a factor of `50`. -/
theorem IsPoint.smooth (h : IsPoint x0 x1 x2 u) :
    c0 x0 x1 u * m0 x1 x2 u + c1 x0 x1 u * m1 x0 x2 u + c2 x0 x1 u * m2 x0 x1 u +
      c3 x0 x1 u * m3 x0 x1 x2 = 50 := by
  have hq := h.quad
  have hc := h.cub
  obtain rfl : x2 = -(1 + x0 + x1 + u) := by linear_combination h.one
  unfold c0 c1 c2 c3 m0 m1 m2 m3 vdm
  linear_combination
    (-46 * x1 ^ 2 * x0 ^ 2 * u + 36 * x1 ^ 2 * x0 ^ 2 - 54 * x1 ^ 2 * x0 * u ^ 2 - 4 * x1 ^ 2 *
    x0 * u + 20 * x1 ^ 2 * x0 - 4 * x1 ^ 2 * u ^ 3 + 34 * x1 ^ 2 * u ^ 2 + 20 * x1 ^ 2 * u + 18
    * x1 ^ 2 - 20 * x1 * x0 ^ 3 * u + 19 * x1 * x0 ^ 3 - 54 * x1 * x0 ^ 2 * u ^ 2 - 16 * x1 *
    x0 ^ 2 * u + 41 * x1 * x0 ^ 2 - 36 * x1 * x0 * u ^ 3 - 27 * x1 * x0 * u ^ 2 + 28 * x1 * x0
    * u + 22 * x1 * x0 - 2 * x1 * u ^ 4 + 16 * x1 * u ^ 3 + 44 * x1 * u ^ 2 + 24 * x1 * u - 9 *
    x1 + 136 * x0 ^ 4 * u - 110 * x0 ^ 4 + 154 * x0 ^ 3 * u ^ 2 + 10 * x0 ^ 3 * u - 142 * x0 ^
    3 + 162 * x0 ^ 2 * u ^ 3 + 56 * x0 ^ 2 * u ^ 2 - 21 * x0 ^ 2 * u - 112 * x0 ^ 2 + 156 * x0
    * u ^ 4 + 26 * x0 * u ^ 3 - 15 * x0 * u ^ 2 - 53 * x0 * u - 57 * x0 + 8 * u ^ 5 - 92 * u ^
    4 - 127 * u ^ 3 - 101 * u ^ 2 - 51 * u - 27) * hq +
    (-68 * x1 * x0 ^ 2 * u + 55 * x1 * x0 ^ 2 - 72 * x1 * x0 * u ^ 2 - 4 * x1 * x0 * u + 32 * x1
    * x0 - 4 * x1 * u ^ 3 + 39 * x1 * u ^ 2 + 25 * x1 * u + 27 * x1 - 136 * x0 ^ 3 * u + 110 *
    x0 ^ 3 - 156 * x0 ^ 2 * u ^ 2 - 24 * x0 ^ 2 * u + 126 * x0 ^ 2 - 156 * x0 * u ^ 3 - 38 * x0
    * u ^ 2 + 3 * x0 * u + 112 * x0 - 8 * u ^ 4 + 90 * u ^ 3 + 110 * u ^ 2 + 105 * u - 23) * hc

theorem lagrange_zero : m0 x1 x2 u + m1 x0 x2 u + m2 x0 x1 u + m3 x0 x1 x2 = 0 := by
  unfold m0 m1 m2 m3 vdm; ring
theorem lagrange_one : x0 * m0 x1 x2 u + x1 * m1 x0 x2 u + x2 * m2 x0 x1 u +
    u * m3 x0 x1 x2 = 0 := by
  unfold m0 m1 m2 m3 vdm; ring
theorem lagrange_two : x0 ^ 2 * m0 x1 x2 u + x1 ^ 2 * m1 x0 x2 u + x2 ^ 2 * m2 x0 x1 u +
    u ^ 2 * m3 x0 x1 x2 = 0 := by
  unfold m0 m1 m2 m3 vdm; ring

/-- The minors on the other chart. -/
theorem IsPoint.swap0 (h : IsPoint x0 x1 x2 u) :
    u * m0 x1 x2 u - x0 * m3 x0 x1 x2 = -vdm x1 x2 1 := by
  have hq := h.quad
  have hc := h.cub
  obtain rfl : x2 = -(1 + x0 + x1 + u) := by linear_combination h.one
  unfold m0 m3 vdm
  linear_combination (-2*x1*x0 - 2*x1*u - 2*x1 - x0^2 - 2*x0*u - 2*x0 - u^2 - 2*u - 1) * hq +
    (6*x1 + 3*x0 + 3*u + 3) * hc
theorem IsPoint.swap1 (h : IsPoint x0 x1 x2 u) :
    u * m1 x0 x2 u - x1 * m3 x0 x1 x2 = vdm x0 x2 1 := by
  have hq := h.quad
  have hc := h.cub
  obtain rfl : x2 = -(1 + x0 + x1 + u) := by linear_combination h.one
  unfold m1 m3 vdm
  linear_combination (-2*x1^2 - x1*x0 - x1*u - x1 + 6*x0^2 + 5*x0*u + 5*x0 + u^2 + 2*u + 1) * hq +
    (-3*x1 - 6*x0 - 3*u - 3) * hc
theorem IsPoint.swap2 (h : IsPoint x0 x1 x2 u) :
    u * m2 x0 x1 u - x2 * m3 x0 x1 x2 = -vdm x0 x1 1 := by
  have hq := h.quad
  have hc := h.cub
  obtain rfl : x2 = -(1 + x0 + x1 + u) := by linear_combination h.one
  unfold m2 m3 vdm
  linear_combination (2*x1^2 + 3*x1*x0 + 3*x1*u + 3*x1 - 5*x0^2 - 3*x0*u - 3*x0) * hq +
    (-3*x1 + 3*x0) * hc

end Identities

/-! ### The charts -/

variable (k : Type*) [CommRing k]

/-- The equations of the curve on the chart where the last coordinate is `1`. -/
noncomputable def chartRel : Ideal (MvPolynomial (Fin 4) k) :=
  Ideal.span {X 0 + X 1 + X 2 + X 3 + 1,
    X 0 * X 1 + X 0 * X 2 + X 0 * X 3 + X 0 * 1 + X 1 * X 2 + X 1 * X 3 + X 1 * 1 + X 2 * X 3 +
      X 2 * 1 + X 3 * 1,
    X 0 * X 1 * X 2 + X 0 * X 1 * X 3 + X 0 * X 1 * 1 + X 0 * X 2 * X 3 + X 0 * X 2 * 1 +
      X 0 * X 3 * 1 + X 1 * X 2 * X 3 + X 1 * X 2 * 1 + X 1 * X 3 * 1 + X 2 * X 3 * 1}

/-- The coordinate ring of the chart of Bring's curve on which one coordinate is `1`. By the
symmetry of the equations it is the same ring for every coordinate. -/
abbrev Chart : Type _ := MvPolynomial (Fin 4) k ⧸ chartRel k

/-- The four remaining coordinates. -/
noncomputable def cx (i : Fin 4) : Chart k := Ideal.Quotient.mk _ (X i)

theorem isPoint_cx : IsPoint (cx k 0) (cx k 1) (cx k 2) (cx k 3) where
  one := (Ideal.Quotient.eq_zero_iff_mem).2 (Ideal.subset_span (Or.inl rfl))
  two := (Ideal.Quotient.eq_zero_iff_mem).2 (Ideal.subset_span (Or.inr (Or.inl rfl)))
  three := (Ideal.Quotient.eq_zero_iff_mem).2 (Ideal.subset_span (Or.inr (Or.inr rfl)))

/-- The minor that belongs to a coordinate. -/
noncomputable def minor : Fin 4 → Chart k :=
  ![m0 (cx k 1) (cx k 2) (cx k 3), m1 (cx k 0) (cx k 2) (cx k 3), m2 (cx k 0) (cx k 1) (cx k 3),
    m3 (cx k 0) (cx k 1) (cx k 2)]

/-- The coefficients of the generator. -/
noncomputable def coef : Fin 4 → Chart k :=
  ![c0 (cx k 0) (cx k 1) (cx k 3), c1 (cx k 0) (cx k 1) (cx k 3), c2 (cx k 0) (cx k 1) (cx k 3),
    c3 (cx k 0) (cx k 1) (cx k 3)]

theorem sum_coef : ∑ i, coef k i * minor k i = 50 := by
  rw [Fin.sum_univ_four]; exact (isPoint_cx k).smooth

variable {k}

/-- Maps out of a chart: the points of the curve with last coordinate `1`. -/
noncomputable def chartLift {B : Type*} [CommRing B] [Algebra k B] (x : Fin 4 → B)
    (h : IsPoint (x 0) (x 1) (x 2) (x 3)) : Chart k →ₐ[k] B :=
  Ideal.Quotient.liftₐ _ (aeval x) (by
    have : chartRel k ≤ RingHom.ker (aeval x : MvPolynomial (Fin 4) k →ₐ[k] B) := by
      rw [chartRel, Ideal.span_le]
      rintro p (rfl | rfl | rfl)
      · change aeval x _ = 0
        simpa using h.one
      · change aeval x _ = 0
        simpa using h.two
      · change aeval x _ = 0
        simpa using h.three
    exact fun a ha => this ha)

@[simp] theorem chartLift_cx {B : Type*} [CommRing B] [Algebra k B] (x : Fin 4 → B)
    (h : IsPoint (x 0) (x 1) (x 2) (x 3)) (i : Fin 4) : chartLift (k := k) x h (cx k i) = x i := by
  change aeval x (X i) = x i
  exact aeval_X x i

theorem chart_hom_ext {B : Type*} [CommRing B] [Algebra k B] {f g : Chart k →ₐ[k] B}
    (h : ∀ i, f (cx k i) = g (cx k i)) : f = g :=
  Ideal.Quotient.algHom_ext k (MvPolynomial.algHom_ext h)

/-! ### The generator of the differentials -/

/-- A derivation of a chart into a module gives three relations between the values on the
coordinates. -/
theorem derivation_rel {M : Type*} [AddCommGroup M] [Module (Chart k) M] [Module k M]
    (D : Derivation k (Chart k) M) (e : ℕ) (he : e < 3) :
    ∑ i, cx k i ^ e • D (cx k i) = 0 := by
  have h1 := congrArg D (isPoint_cx k).one
  have h2 := congrArg D (isPoint_cx k).two
  have h3 := congrArg D (isPoint_cx k).three
  simp only [map_add, map_zero, Derivation.leibniz, Derivation.map_one_eq_zero, smul_zero,
    add_zero] at h1 h2 h3
  rw [Fin.sum_univ_four]
  set a := cx k 0
  set b := cx k 1
  set c := cx k 2
  set d := cx k 3
  interval_cases e
  · linear_combination (norm := module) h1
  · linear_combination (norm := module) (a + b + c + d + 1) • h1 - h2
  · linear_combination (norm := module) h3 - (a + b + c + d + 1) • h2 +
      ((a + b + c + d + 1) ^ 2 - (a * b + a * c + a * d + a + b * c + b * d + b + c * d + c + d)) •
        h1

/-- The minors as polynomials. -/
noncomputable def minorPoly (k : Type*) [CommRing k] : Fin 4 → MvPolynomial (Fin 4) k :=
  ![m0 (X 1) (X 2) (X 3), m1 (X 0) (X 2) (X 3), m2 (X 0) (X 1) (X 3), m3 (X 0) (X 1) (X 2)]

theorem mk_minorPoly (i : Fin 4) :
    Ideal.Quotient.mk (chartRel k) (minorPoly k i) = minor k i := by
  fin_cases i <;> simp [minorPoly, minor, m0, m1, m2, m3, vdm, cx]

/-- The derivation of the polynomial ring with values the minors kills the three equations. -/
theorem mkDerivation_mem {p : MvPolynomial (Fin 4) k} (hp : p ∈ chartRel k) :
    mkDerivation k (minorPoly k) p ∈ chartRel k := by
  have z := lagrange_zero (x0 := (X 0 : MvPolynomial (Fin 4) k)) (x1 := X 1) (x2 := X 2) (u := X 3)
  have o := lagrange_one (x0 := (X 0 : MvPolynomial (Fin 4) k)) (x1 := X 1) (x2 := X 2) (u := X 3)
  have w := lagrange_two (x0 := (X 0 : MvPolynomial (Fin 4) k)) (x1 := X 1) (x2 := X 2) (u := X 3)
  have d0 : mkDerivation k (minorPoly k) (X 0) = m0 (X 1) (X 2) (X 3) := mkDerivation_X _ _ _
  have d1 : mkDerivation k (minorPoly k) (X 1) = m1 (X 0) (X 2) (X 3) := mkDerivation_X _ _ _
  have d2 : mkDerivation k (minorPoly k) (X 2) = m2 (X 0) (X 1) (X 3) := mkDerivation_X _ _ _
  have d3 : mkDerivation k (minorPoly k) (X 3) = m3 (X 0) (X 1) (X 2) := mkDerivation_X _ _ _
  rw [chartRel] at hp
  induction hp using Submodule.span_induction with
  | mem p hp =>
    have : mkDerivation k (minorPoly k) p = 0 := by
      rcases hp with rfl | rfl | rfl <;>
        simp only [map_add, Derivation.leibniz, Derivation.map_one_eq_zero, add_zero,
          d0, d1, d2, d3, smul_eq_mul]
      · exact z
      · linear_combination (X 0 + X 1 + X 2 + X 3 + 1) * z - o
      · linear_combination w - (X 0 + X 1 + X 2 + X 3 + 1) * o +
          (X 0 * X 1 + X 0 * X 2 + X 0 * X 3 + X 0 + X 1 * X 2 + X 1 * X 3 + X 1 + X 2 * X 3 +
            X 2 + X 3) * z
    rw [this]; exact zero_mem _
  | zero => rw [map_zero]; exact zero_mem _
  | add p q _ _ hp hq => rw [map_add]; exact add_mem hp hq
  | smul a p hp h =>
    rw [smul_eq_mul, Derivation.leibniz, smul_eq_mul, smul_eq_mul]
    exact add_mem (Ideal.mul_mem_left _ _ h) (Ideal.mul_mem_right _ _ hp)

/-- The derivation of the chart with values the minors. -/
noncomputable def minorDer (k : Type*) [CommRing k] : Derivation k (Chart k) (Chart k) :=
  Derivation.liftOfSurjective (f := Ideal.Quotient.mkₐ k (chartRel k))
    (Ideal.Quotient.mkₐ_surjective k _) (d := mkDerivation k (minorPoly k))
    fun _ hx => Ideal.Quotient.eq_zero_iff_mem.2
      (mkDerivation_mem (Ideal.Quotient.eq_zero_iff_mem.1 hx))

theorem minorDer_cx (i : Fin 4) : minorDer k (cx k i) = minor k i := by
  have := Derivation.liftOfSurjective_apply (f := Ideal.Quotient.mkₐ k (chartRel k))
    (Ideal.Quotient.mkₐ_surjective k _) (d := mkDerivation k (minorPoly k))
    (fun _ hx => Ideal.Quotient.eq_zero_iff_mem.2
      (mkDerivation_mem (Ideal.Quotient.eq_zero_iff_mem.1 hx))) (X i)
  rw [mkDerivation_X] at this
  exact this.trans (mk_minorPoly i)

/-- Two of the minors against two of the differentials. -/
theorem minor_smul {M : Type*} [AddCommGroup M] [Module (Chart k) M] [Module k M]
    (D : Derivation k (Chart k) M) (i j : Fin 4) :
    minor k i • D (cx k j) = minor k j • D (cx k i) := by
  have z := derivation_rel D 0 (by omega)
  have o := derivation_rel D 1 (by omega)
  have w := derivation_rel D 2 (by omega)
  rw [Fin.sum_univ_four] at z o w
  have key : ∀ a b c d : Chart k, ∀ A B C E : M,
      (a ^ 0 • A + b ^ 0 • B + c ^ 0 • C + d ^ 0 • E = 0) →
      (a ^ 1 • A + b ^ 1 • B + c ^ 1 • C + d ^ 1 • E = 0) →
      (a ^ 2 • A + b ^ 2 • B + c ^ 2 • C + d ^ 2 • E = 0) →
      vdm b c d • B = - vdm a c d • A := by
    intro a b c d A B C E h0 h1 h2
    unfold vdm
    linear_combination (norm := module) (c - d) • h2 - ((c - d) * (c + d)) • h1 +
      ((c - d) * (c * d)) • h0
  -- the four coordinates in any order
  let v : Fin 4 → Chart k := cx k
  have perm : ∀ s : Chart k, ∀ i j p q : Fin 4, ({i, j, p, q} : Finset (Fin 4)) = Finset.univ →
      minor k i = s * vdm (v j) (v p) (v q) → minor k j = -(s * vdm (v i) (v p) (v q)) →
      minor k i • D (v j) = minor k j • D (v i) := by
    intro s i j p q h hi hj
    have sum : ∀ e, ∑ l, v l ^ e • D (v l) = v i ^ e • D (v i) + v j ^ e • D (v j) +
        v p ^ e • D (v p) + v q ^ e • D (v q) := by
      intro e
      have c : ({i, j, p, q} : Finset (Fin 4)).card = 4 := by rw [h]; rfl
      have h1 : i ∉ ({j, p, q} : Finset (Fin 4)) := fun m => by
        rw [Finset.insert_eq_of_mem m] at c
        exact absurd (Finset.card_le_three (a := j) (b := p) (c := q)) (by omega)
      have h2 : j ∉ ({p, q} : Finset (Fin 4)) := fun m => by
        rw [Finset.card_insert_of_notMem h1, Finset.insert_eq_of_mem m] at c
        exact absurd (Finset.card_le_two (a := p) (b := q)) (by omega)
      have h3 : p ≠ q := fun m => by
        rw [Finset.card_insert_of_notMem h1, Finset.card_insert_of_notMem h2, m] at c
        simp at c
      rw [← h, Finset.sum_insert h1, Finset.sum_insert h2, Finset.sum_pair h3]
      abel
    have K := key (v i) (v j) (v p) (v q) _ _ _ _
      ((sum 0).symm.trans (derivation_rel D 0 (by omega)))
      ((sum 1).symm.trans (derivation_rel D 1 (by omega)))
      ((sum 2).symm.trans (derivation_rel D 2 (by omega)))
    rw [hi, hj, mul_smul, K, neg_smul, neg_smul, mul_smul, smul_neg]
  fin_cases i <;> fin_cases j
  · rfl
  · exact perm 1 0 1 2 3 (by decide)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
  · exact perm (-1) 0 2 1 3 (by decide)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
  · exact perm 1 0 3 1 2 (by decide)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
  · exact perm (-1) 1 0 2 3 (by decide)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
  · rfl
  · exact perm 1 1 2 0 3 (by decide)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
  · exact perm (-1) 1 3 0 2 (by decide)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
  · exact perm 1 2 0 1 3 (by decide)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
  · exact perm (-1) 2 1 0 3 (by decide)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
  · rfl
  · exact perm 1 2 3 0 1 (by decide)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
  · exact perm (-1) 3 0 1 2 (by decide)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
  · exact perm 1 3 1 0 2 (by decide)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
  · exact perm (-1) 3 2 0 1 (by decide)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
      (by simp [minor, m0, m1, m2, m3, vdm, v]; try ring)
  · rfl

/-- **The generator of the differentials.** -/
noncomputable def gen (k : Type*) [CommRing k] (w : k) : Ω[Chart k⁄k] :=
  algebraMap k (Chart k) (w ^ 2 * 2) • ∑ i, coef k i • KaehlerDifferential.D k (Chart k) (cx k i)

theorem fifty {w : k} (hw : 10 * w = 1) : algebraMap k (Chart k) (w ^ 2 * 2) * 50 = 1 := by
  have h : (w ^ 2 * 2 * 50 : k) = 1 := by linear_combination (10 * w + 1) * hw
  have := congrArg (algebraMap k (Chart k)) h
  rw [map_mul, map_one] at this
  rw [← this]; congr 1

/-- If `mᵢ dⱼ = mⱼ dᵢ` for all `i` and `a ∑ cᵢ mᵢ = 1`, then `dⱼ = mⱼ (a ∑ cᵢ dᵢ)`. -/
theorem eq_smul_of_smul_comm {ι A N : Type*} [Fintype ι] [CommRing A] [AddCommGroup N] [Module A N]
    {m c : ι → A} {d : ι → N} {a b : A} {j : ι} (hm : ∀ i, m i • d j = m j • d i)
    (hc : ∑ i, c i * m i = b) (ha : a * b = 1) : d j = m j • a • ∑ i, c i • d i := by
  have h : m j • ∑ i, c i • d i = b • d j := by
    rw [← hc, Finset.smul_sum, Finset.sum_smul]
    exact Finset.sum_congr rfl fun i _ => by rw [smul_comm, ← hm, mul_smul]
  rw [smul_comm, h, ← mul_smul, ha, one_smul]

/-- The differential of a coordinate is its minor times the generator. -/
theorem d_cx {w : k} (hw : 10 * w = 1) (j : Fin 4) :
    KaehlerDifferential.D k (Chart k) (cx k j) = minor k j • gen k w := by
  exact eq_smul_of_smul_comm (m := minor k) (c := coef k)
    (d := fun i => KaehlerDifferential.D k (Chart k) (cx k i))
    (fun i => minor_smul (KaehlerDifferential.D k (Chart k)) i j) (sum_coef k) (fifty hw)

/-- The minors as a linear form on the differentials. -/
theorem form_gen {w : k} (hw : 10 * w = 1) :
    (minorDer k).liftKaehlerDifferential (gen k w) = 1 := by
  rw [gen, map_smul, map_sum]
  simp only [map_smul, Derivation.liftKaehlerDifferential_comp_D, minorDer_cx, smul_eq_mul]
  rw [sum_coef, fifty hw]

/-- **The differentials of a chart are free on the generator.** -/
theorem gen_bijective {w : k} (hw : 10 * w = 1) :
    Function.Bijective fun f : Chart k => f • gen k w := by
  constructor
  · intro f g h
    have := congrArg (minorDer k).liftKaehlerDifferential h
    simpa [form_gen hw] using this
  · intro ω
    have hs : (⊤ : Submodule (Chart k) (Ω[Chart k⁄k])) ≤ Submodule.span (Chart k) {gen k w} := by
      rw [← KaehlerDifferential.span_range_derivation, Submodule.span_le]
      rintro _ ⟨f, rfl⟩
      obtain ⟨p, rfl⟩ := Ideal.Quotient.mk_surjective f
      induction p using MvPolynomial.induction_on with
      | C a =>
        have : KaehlerDifferential.D k (Chart k) (algebraMap k (Chart k) a) = 0 :=
          Derivation.map_algebraMap _ a
        change KaehlerDifferential.D k (Chart k) (algebraMap k (Chart k) a) ∈ _
        rw [this]; exact zero_mem _
      | add p q hp hq => rw [map_add, map_add]; exact add_mem hp hq
      | mul_X p i hp =>
        rw [map_mul, Derivation.leibniz]
        refine add_mem (Submodule.smul_mem _ _ ?_) (Submodule.smul_mem _ _ hp)
        exact (d_cx hw i) ▸ Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)
    exact Submodule.mem_span_singleton.1 (hs (Submodule.mem_top (x := ω)))

end QOU.BringCanonicalRing
