import QOU.MathlibExt.BringGenus.CanonicalMap
import MathlibExt.BringLinearAutomorphisms

/-! # The automorphisms of Bring's curve are the permutations of its coordinates

`IsBring.automorphism`: let `F` be the function field of Bring's curve `∑ zᵢ = ∑ zᵢ² = ∑ zᵢ³ = 0` in
`ℙ⁴` over a field `k` with `30 ≠ 0` and a primitive fifth root of unity. Every `k`-automorphism `σ`
of `F` permutes the coordinates: `σ(zᵢ / zⱼ) = z_{π i} / z_{π j}` for one permutation `π`.

`σ` preserves the canonical class, so it acts on the canonical coordinates by a linear map
(`aut_span`). The linear map carries the quadric and the cubic of the curve to multiples of
themselves (`quadric_form`, `cubic_form`), so it is a permutation up to a scalar
(`BringLinearAutomorphisms.eq_perm`). -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

open BringLinearAutomorphisms BringPlaneSextic

section forms

/-- The value at `l` of the linear map with matrix `A`. -/
def app {R : Type*} [CommRing R] (A : Fin 4 → Fin 4 → R) (l : Fin 4 → R) (i : Fin 4) : R :=
  ∑ j, A i j * l j

/-- The coefficients of the cubic of the curve after the linear map `A`, on the quadric. -/
def cubicCoeff {R : Type*} [CommRing R] (A : Fin 4 → Fin 4 → R) : Fin 4 → Fin 4 → R :=
  ![![0 - A 0 0 * A 0 0 * A 3 0 - A 0 0 * A 2 0 * A 2 0 + A 1 0 * A 1 0 * A 2 0 + A 1 0 * A 3 0
      * A 3 0, 0 - A 0 0 * A 0 0 * A 3 2 - 2 * A 0 0 * A 0 2 * A 3 0 - 2 * A 0 0 * A 2 0 * A 2 2
      - A 0 2 * A 2 0 * A 2 0 + A 1 0 * A 1 0 * A 2 2 + 2 * A 1 0 * A 1 2 * A 2 0 + 2 * A 1 0 * A
      3 0 * A 3 2 + A 1 2 * A 3 0 * A 3 0, 0 - 2 * A 0 0 * A 0 2 * A 3 2 - A 0 0 * A 2 2 * A 2 2
      - A 0 2 * A 0 2 * A 3 0 - 2 * A 0 2 * A 2 0 * A 2 2 + 2 * A 1 0 * A 1 2 * A 2 2 + A 1 0 * A
      3 2 * A 3 2 + A 1 2 * A 1 2 * A 2 0 + 2 * A 1 2 * A 3 0 * A 3 2, 0 - A 0 2 * A 0 2 * A 3 2
      - A 0 2 * A 2 2 * A 2 2 + A 1 2 * A 1 2 * A 2 2 + A 1 2 * A 3 2 * A 3 2],
    ![0 + A 0 0 * A 0 0 * A 3 3 + 2 * A 0 0 * A 0 3 * A 3 0 + 2 * A 0 0 * A 2 0 * A 2 3 + A 0 3 *
      A 2 0 * A 2 0 - A 1 0 * A 1 0 * A 2 3 - 2 * A 1 0 * A 1 3 * A 2 0 - 2 * A 1 0 * A 3 0 * A 3
      3 - A 1 3 * A 3 0 * A 3 0, 0 - A 0 0 * A 0 0 * A 3 1 - 2 * A 0 0 * A 0 1 * A 3 0 + 2 * A 0
      0 * A 0 2 * A 3 3 + 2 * A 0 0 * A 0 3 * A 3 2 - 2 * A 0 0 * A 2 0 * A 2 1 + 2 * A 0 0 * A 2
      2 * A 2 3 - A 0 1 * A 2 0 * A 2 0 + 2 * A 0 2 * A 0 3 * A 3 0 + 2 * A 0 2 * A 2 0 * A 2 3 +
      2 * A 0 3 * A 2 0 * A 2 2 + A 1 0 * A 1 0 * A 2 1 + 2 * A 1 0 * A 1 1 * A 2 0 - 2 * A 1 0 *
      A 1 2 * A 2 3 - 2 * A 1 0 * A 1 3 * A 2 2 + 2 * A 1 0 * A 3 0 * A 3 1 - 2 * A 1 0 * A 3 2 *
      A 3 3 + A 1 1 * A 3 0 * A 3 0 - 2 * A 1 2 * A 1 3 * A 2 0 - 2 * A 1 2 * A 3 0 * A 3 3 - 2 *
      A 1 3 * A 3 0 * A 3 2, 0 - 2 * A 0 0 * A 0 1 * A 3 2 - 2 * A 0 0 * A 0 2 * A 3 1 - 2 * A 0
      0 * A 2 1 * A 2 2 - 2 * A 0 1 * A 0 2 * A 3 0 - 2 * A 0 1 * A 2 0 * A 2 2 + A 0 2 * A 0 2 *
      A 3 3 + 2 * A 0 2 * A 0 3 * A 3 2 - 2 * A 0 2 * A 2 0 * A 2 1 + 2 * A 0 2 * A 2 2 * A 2 3 +
      A 0 3 * A 2 2 * A 2 2 + 2 * A 1 0 * A 1 1 * A 2 2 + 2 * A 1 0 * A 1 2 * A 2 1 + 2 * A 1 0 *
      A 3 1 * A 3 2 + 2 * A 1 1 * A 1 2 * A 2 0 + 2 * A 1 1 * A 3 0 * A 3 2 - A 1 2 * A 1 2 * A 2
      3 - 2 * A 1 2 * A 1 3 * A 2 2 + 2 * A 1 2 * A 3 0 * A 3 1 - 2 * A 1 2 * A 3 2 * A 3 3 - A 1
      3 * A 3 2 * A 3 2, 0 - 2 * A 0 1 * A 0 2 * A 3 2 - A 0 1 * A 2 2 * A 2 2 - A 0 2 * A 0 2 *
      A 3 1 - 2 * A 0 2 * A 2 1 * A 2 2 + 2 * A 1 1 * A 1 2 * A 2 2 + A 1 1 * A 3 2 * A 3 2 + A 1
      2 * A 1 2 * A 2 1 + 2 * A 1 2 * A 3 1 * A 3 2],
    ![0 - 2 * A 0 0 * A 0 3 * A 3 3 - A 0 0 * A 2 3 * A 2 3 - A 0 3 * A 0 3 * A 3 0 - 2 * A 0 3 *
      A 2 0 * A 2 3 + 2 * A 1 0 * A 1 3 * A 2 3 + A 1 0 * A 3 3 * A 3 3 + A 1 3 * A 1 3 * A 2 0 +
      2 * A 1 3 * A 3 0 * A 3 3, 0 + 2 * A 0 0 * A 0 1 * A 3 3 + 2 * A 0 0 * A 0 3 * A 3 1 + 2 *
      A 0 0 * A 2 1 * A 2 3 + 2 * A 0 1 * A 0 3 * A 3 0 + 2 * A 0 1 * A 2 0 * A 2 3 - 2 * A 0 2 *
      A 0 3 * A 3 3 - A 0 2 * A 2 3 * A 2 3 - A 0 3 * A 0 3 * A 3 2 + 2 * A 0 3 * A 2 0 * A 2 1 -
      2 * A 0 3 * A 2 2 * A 2 3 - 2 * A 1 0 * A 1 1 * A 2 3 - 2 * A 1 0 * A 1 3 * A 2 1 - 2 * A 1
      0 * A 3 1 * A 3 3 - 2 * A 1 1 * A 1 3 * A 2 0 - 2 * A 1 1 * A 3 0 * A 3 3 + 2 * A 1 2 * A 1
      3 * A 2 3 + A 1 2 * A 3 3 * A 3 3 + A 1 3 * A 1 3 * A 2 2 - 2 * A 1 3 * A 3 0 * A 3 1 + 2 *
      A 1 3 * A 3 2 * A 3 3, 0 - 2 * A 0 0 * A 0 1 * A 3 1 - A 0 0 * A 2 1 * A 2 1 - A 0 1 * A 0
      1 * A 3 0 + 2 * A 0 1 * A 0 2 * A 3 3 + 2 * A 0 1 * A 0 3 * A 3 2 - 2 * A 0 1 * A 2 0 * A 2
      1 + 2 * A 0 1 * A 2 2 * A 2 3 + 2 * A 0 2 * A 0 3 * A 3 1 + 2 * A 0 2 * A 2 1 * A 2 3 + 2 *
      A 0 3 * A 2 1 * A 2 2 + 2 * A 1 0 * A 1 1 * A 2 1 + A 1 0 * A 3 1 * A 3 1 + A 1 1 * A 1 1 *
      A 2 0 - 2 * A 1 1 * A 1 2 * A 2 3 - 2 * A 1 1 * A 1 3 * A 2 2 + 2 * A 1 1 * A 3 0 * A 3 1 -
      2 * A 1 1 * A 3 2 * A 3 3 - 2 * A 1 2 * A 1 3 * A 2 1 - 2 * A 1 2 * A 3 1 * A 3 3 - 2 * A 1
      3 * A 3 1 * A 3 2, 0 - A 0 1 * A 0 1 * A 3 2 - 2 * A 0 1 * A 0 2 * A 3 1 - 2 * A 0 1 * A 2
      1 * A 2 2 - A 0 2 * A 2 1 * A 2 1 + A 1 1 * A 1 1 * A 2 2 + 2 * A 1 1 * A 1 2 * A 2 1 + 2 *
      A 1 1 * A 3 1 * A 3 2 + A 1 2 * A 3 1 * A 3 1],
    ![0 + A 0 3 * A 0 3 * A 3 3 + A 0 3 * A 2 3 * A 2 3 - A 1 3 * A 1 3 * A 2 3 - A 1 3 * A 3 3 *
      A 3 3, 0 - 2 * A 0 1 * A 0 3 * A 3 3 - A 0 1 * A 2 3 * A 2 3 - A 0 3 * A 0 3 * A 3 1 - 2 *
      A 0 3 * A 2 1 * A 2 3 + 2 * A 1 1 * A 1 3 * A 2 3 + A 1 1 * A 3 3 * A 3 3 + A 1 3 * A 1 3 *
      A 2 1 + 2 * A 1 3 * A 3 1 * A 3 3, 0 + A 0 1 * A 0 1 * A 3 3 + 2 * A 0 1 * A 0 3 * A 3 1 +
      2 * A 0 1 * A 2 1 * A 2 3 + A 0 3 * A 2 1 * A 2 1 - A 1 1 * A 1 1 * A 2 3 - 2 * A 1 1 * A 1
      3 * A 2 1 - 2 * A 1 1 * A 3 1 * A 3 3 - A 1 3 * A 3 1 * A 3 1, 0 - A 0 1 * A 0 1 * A 3 1 -
      A 0 1 * A 2 1 * A 2 1 + A 1 1 * A 1 1 * A 2 1 + A 1 1 * A 3 1 * A 3 1]]

set_option maxHeartbeats 1000000 in
theorem cu_app_tens {R : Type*} [CommRing R] (A : Fin 4 → Fin 4 → R) (a b c d : R) :
    cu (app A (tens a b c d)) =
      ∑ i : Fin 4, ∑ j : Fin 4, cubicCoeff A i j *
        (a ^ (3 - (i : ℕ)) * b ^ (i : ℕ) * (c ^ (3 - (j : ℕ)) * d ^ (j : ℕ))) := by
  simp only [cu, app, tens, cubicCoeff, Fin.sum_univ_four, Matrix.cons_val_zero,
      Matrix.cons_val_one,
    Matrix.cons_val, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue,
    show ((3 : Fin 4) : ℕ) = 3 from rfl]
  ring

set_option maxHeartbeats 1000000 in
theorem cubicCoeff_map {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S)
    (A : Fin 4 → Fin 4 → R) (i j : Fin 4) :
    cubicCoeff (fun i j => φ (A i j)) i j = φ (cubicCoeff A i j) := by
  have h2 : φ 2 = 2 := map_ofNat φ 2
  fin_cases i <;> fin_cases j <;> simp [cubicCoeff, h2]

/-- The coefficients of the quadric after the linear map `A`. -/
def quadCoeff {R : Type*} [CommRing R] (A : Fin 4 → Fin 4 → R) (i j : Fin 4) : R :=
  A 0 i * A 1 j + A 0 j * A 1 i + A 2 i * A 3 j + A 2 j * A 3 i

theorem qd_app {R : Type*} [CommRing R] (A : Fin 4 → Fin 4 → R) (l : Fin 4 → R) :
    qd (app A l) = (A 0 0 * A 1 0 + A 2 0 * A 3 0) * l 0 ^ 2 +
      (A 0 1 * A 1 1 + A 2 1 * A 3 1) * l 1 ^ 2 + (A 0 2 * A 1 2 + A 2 2 * A 3 2) * l 2 ^ 2 +
      (A 0 3 * A 1 3 + A 2 3 * A 3 3) * l 3 ^ 2 + quadCoeff A 0 1 * (l 0 * l 1) +
      quadCoeff A 0 2 * (l 0 * l 2) + quadCoeff A 0 3 * (l 0 * l 3) +
      quadCoeff A 1 2 * (l 1 * l 2) + quadCoeff A 1 3 * (l 1 * l 3) +
      quadCoeff A 2 3 * (l 2 * l 3) := by
  simp only [qd, app, quadCoeff, Fin.sum_univ_four]
  ring

end forms

section curve

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F]

/-- The point of the curve in Fourier coordinates. -/
def fourierPt {F : Type*} [CommRing F] (x t : F) : Fin 4 → F := tens 1 (-(x * t ^ 2)) 1 t

theorem cu_fourierPt {x t : F} (hm : IsBringModel k x t) : cu (fourierPt x t) = 0 := by
  rw [fourierPt, cu_tens]
  linear_combination -t ^ 2 * hm.rel

omit [Algebra k[X] F] [Algebra (RatFunc k) F] in
theorem poly4 {a b c d e : k}
    (h : C a + C b * X + C c * X ^ 2 + C d * X ^ 3 + C e * X ^ 4 = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 ∧ e = 0 := by
  have H := fun n => congrArg (fun p : k[X] => p.coeff n) h
  have e0 := H 0
  have e1 := H 1
  have e2 := H 2
  have e3 := H 3
  have e4 := H 4
  simp only [coeff_add, coeff_C, coeff_C_mul, coeff_X, coeff_X_pow, coeff_zero] at e0 e1 e2 e3 e4
  norm_num at e0 e1 e2 e3 e4
  exact ⟨e0, e1, e2, e3, e4⟩

/-- A quadratic form over `k` that vanishes on the curve is a multiple of the quadric. -/
theorem quadric_form {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) (h2 : (2 : k) ≠ 0)
    (a b c d ab ac ad bc bd cd : k)
    (h : ∀ l, l = fourierPt (algebraMap k[X] F X) t →
      algebraMap k F a * l 0 ^ 2 + algebraMap k F b * l 1 ^ 2 + algebraMap k F c * l 2 ^ 2 +
        algebraMap k F d * l 3 ^ 2 + algebraMap k F ab * (l 0 * l 1) +
        algebraMap k F ac * (l 0 * l 2) + algebraMap k F ad * (l 0 * l 3) +
        algebraMap k F bc * (l 1 * l 2) + algebraMap k F bd * (l 1 * l 3) +
        algebraMap k F cd * (l 2 * l 3) = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 ∧ ac = 0 ∧ ad = 0 ∧ bc = 0 ∧ bd = 0 ∧ ab = cd := by
  have h0 := h _ rfl
  have hr := hm.rel
  have H := model_independent hm
    ![C a * (X - 1) + C bd * (X + 1), C ac * (X - 1) - C b * (X + 1),
      C c * (X - 1) + C ad * (X * (X - 1)), C (cd - ab) * (X * (X - 1)),
      C d * (X ^ 2 * (X - 1)) - C bc * (X * (X - 1))] (by
    simp [Fin.sum_univ_succ, fourierPt, tens, const_eq] at h0 ⊢
    generalize algebraMap k[X] F X = x at *
    linear_combination (x - 1) * h0 +
      (algebraMap k[X] F (C bd) - algebraMap k[X] F (C b) * t) * hr)
  have e0 := congrFun H 0
  have e1 := congrFun H 1
  have e2 := congrFun H 2
  have e3 := congrFun H 3
  have e4 := congrFun H 4
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Pi.zero_apply]
    at e0 e1 e2 e3 e4
  have two : ∀ {u v : k}, u - v = 0 → u + v = 0 → u = 0 ∧ v = 0 := fun {u v} p q =>
    ⟨(mul_eq_zero.1 (show 2 * u = 0 by linear_combination p + q)).resolve_left h2,
      (mul_eq_zero.1 (show 2 * v = 0 by linear_combination q - p)).resolve_left h2⟩
  obtain ⟨p1, p2, -⟩ := poly4 (a := bd - a) (b := a + bd) (c := 0) (d := 0) (e := 0) (by
    rw [← e0]; simp only [map_sub, map_add, map_zero]; ring)
  obtain ⟨q1, q2, -⟩ := poly4 (a := -ac - b) (b := ac - b) (c := 0) (d := 0) (e := 0) (by
    rw [← e1]; simp only [map_sub, map_neg, map_zero]; ring)
  obtain ⟨r1, -, r2, -⟩ := poly4 (a := -c) (b := c - ad) (c := ad) (d := 0) (e := 0) (by
    rw [← e2]; simp only [map_sub, map_neg, map_zero]; ring)
  obtain ⟨-, -, s1, -⟩ := poly4 (a := 0) (b := -(cd - ab)) (c := cd - ab) (d := 0) (e := 0) (by
    rw [← e3]; simp only [map_sub, map_neg, map_zero]; ring)
  obtain ⟨-, t1, -, t2, -⟩ := poly4 (a := 0) (b := bc) (c := -d - bc) (d := d) (e := 0) (by
    rw [← e4]; simp only [map_sub, map_neg, map_zero]; ring)
  obtain ⟨w1, w2⟩ := two (u := bd) (v := a) p1 (by linear_combination p2)
  obtain ⟨w3, w4⟩ := two (u := ac) (v := b) q2 (by linear_combination -q1)
  exact ⟨w2, w4, neg_eq_zero.1 r1, t2, w3, r2, t1, w1, (sub_eq_zero.1 s1).symm⟩

/-- A form of bidegree `(3, 3)` over `k` that vanishes on the curve is a multiple of the cubic. -/
theorem cubic_form {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) (h2 : (2 : k) ≠ 0)
    (G : Fin 4 → Fin 4 → k)
    (h : ∑ i : Fin 4, ∑ j : Fin 4, algebraMap k F (G i j) *
      (1 ^ (3 - (i : ℕ)) * (-(algebraMap k[X] F X * t ^ 2)) ^ (i : ℕ) *
        (1 ^ (3 - (j : ℕ)) * t ^ (j : ℕ))) = 0) :
    ∃ μ : k, ∀ a b c d : k, ∑ i : Fin 4, ∑ j : Fin 4, G i j *
      (a ^ (3 - (i : ℕ)) * b ^ (i : ℕ) * (c ^ (3 - (j : ℕ)) * d ^ (j : ℕ))) =
        μ * cu (tens a b c d) := by
  have hr := hm.rel
  have H := model_independent hm
    ![C (G 0 0) * (X * (X - 1)) + C (G 1 3) * (X + 1) - C (G 2 1) * (X * (X + 1)),
      C (G 0 1) * (X * (X - 1)) - C (G 2 2) * (X * (X + 1)) + C (G 3 0) * (X ^ 2 * (X + 1)),
      C (G 0 2) * (X * (X - 1)) - C (G 1 0) * (X ^ 2 * (X - 1)) - C (G 2 3) * (X * (X + 1)) +
        C (G 3 1) * (X ^ 2 * (X + 1)),
      C (G 0 3) * (X * (X - 1)) - C (G 1 1) * (X ^ 2 * (X - 1)) + C (G 3 2) * (X ^ 2 * (X + 1)),
      -(C (G 1 2) * (X ^ 2 * (X - 1))) + C (G 2 0) * (X ^ 3 * (X - 1)) +
        C (G 3 3) * (X ^ 2 * (X + 1))] (by
    simp only [Fin.sum_univ_four, Fin.val_zero, Fin.val_one, Fin.val_two,
      show ((3 : Fin 4) : ℕ) = 3 from rfl, const_eq] at h
    simp only [Fin.sum_univ_five, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
      Fin.val_zero, Fin.val_one, Fin.val_two, show ((3 : Fin 5) : ℕ) = 3 from rfl,
      show ((4 : Fin 5) : ℕ) = 4 from rfl, map_add, map_sub, map_neg, map_mul, map_pow, map_one]
    generalize algebraMap k[X] F X = x at *
    linear_combination x * (x - 1) * h - (-algebraMap k[X] F (C (G 1 3)) +
      algebraMap k[X] F (C (G 2 1)) * x + algebraMap k[X] F (C (G 2 2)) * x * t +
      algebraMap k[X] F (C (G 2 3)) * x * t ^ 2 - algebraMap k[X] F (C (G 3 0)) * x ^ 2 * t -
      algebraMap k[X] F (C (G 3 1)) * x ^ 2 * t ^ 2 - algebraMap k[X] F (C (G 3 2)) * x ^ 2 *
          t ^ 3 -
      algebraMap k[X] F (C (G 3 3)) * x ^ 2 * t ^ 4) * hr)
  have e0 := congrFun H 0
  have e1 := congrFun H 1
  have e2 := congrFun H 2
  have e3 := congrFun H 3
  have e4 := congrFun H 4
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Pi.zero_apply]
    at e0 e1 e2 e3 e4
  have two : ∀ {u v : k}, u - v = 0 → u + v = 0 → u = 0 ∧ v = 0 := fun {u v} p q =>
    ⟨(mul_eq_zero.1 (show 2 * u = 0 by linear_combination p + q)).resolve_left h2,
      (mul_eq_zero.1 (show 2 * v = 0 by linear_combination q - p)).resolve_left h2⟩
  obtain ⟨p0, p1, p2, -⟩ := poly4 (a := G 1 3) (b := -G 0 0 + G 1 3 - G 2 1) (c := G 0 0 - G 2 1)
    (d := 0) (e := 0) (by rw [← e0]; simp only [map_sub, map_add, map_neg, map_zero]; ring)
  obtain ⟨-, q1, q2, q3, -⟩ := poly4 (a := 0) (b := -G 0 1 - G 2 2) (c := G 0 1 - G 2 2 + G 3 0)
    (d := G 3 0) (e := 0) (by rw [← e1]; simp only [map_sub, map_add, map_neg, map_zero]; ring)
  obtain ⟨-, r1, r2, r3, -⟩ := poly4 (a := 0) (b := -G 0 2 - G 2 3)
    (c := G 0 2 + G 1 0 - G 2 3 + G 3 1) (d := -G 1 0 + G 3 1) (e := 0) (by
      rw [← e2]; simp only [map_sub, map_add, map_neg, map_zero]; ring)
  obtain ⟨-, s1, s2, s3, -⟩ := poly4 (a := 0) (b := -G 0 3) (c := G 0 3 + G 1 1 + G 3 2)
    (d := -G 1 1 + G 3 2) (e := 0) (by
      rw [← e3]; simp only [map_sub, map_add, map_neg, map_zero]; ring)
  obtain ⟨-, -, t2, t3, t4⟩ := poly4 (a := 0) (b := 0) (c := G 1 2 + G 3 3)
    (d := -G 1 2 - G 2 0 + G 3 3) (e := G 2 0) (by
      rw [← e4]; simp only [map_sub, map_add, map_neg, map_zero]; ring)
  obtain ⟨g00, g21⟩ := two (u := G 0 0) (v := G 2 1) p2 (by linear_combination p0 - p1)
  obtain ⟨g01, g22⟩ := two (u := G 0 1) (v := G 2 2) (by linear_combination q2 - q3)
    (by linear_combination -q1)
  have g03 : G 0 3 = 0 := neg_eq_zero.1 s1
  obtain ⟨g32, g11⟩ := two (u := G 3 2) (v := G 1 1) (by linear_combination s3)
    (by linear_combination s2 - g03)
  obtain ⟨g33, g12⟩ := two (u := G 3 3) (v := G 1 2) (by linear_combination t3 + t4)
    (by linear_combination t2)
  have g23 : G 2 3 = -G 0 2 := by linear_combination -r1
  have g31 : G 3 1 = G 1 0 := by linear_combination r3
  have g10 : G 1 0 = -G 0 2 := by
    refine mul_left_cancel₀ h2 ?_
    linear_combination r2 + g23 - g31
  refine ⟨-G 0 2, fun a b c d => ?_⟩
  simp only [Fin.sum_univ_four, Fin.val_zero, Fin.val_one, Fin.val_two,
    show ((3 : Fin 4) : ℕ) = 3 from rfl, cu_tens]
  rw [g00, g21, g01, g22, g03, g32, g11, g33, g12, g31, g23, g10, p0, q3, t4]
  ring

variable [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F]

/-- The linear map with matrix `A`. -/
def appL (A : Fin 4 → Fin 4 → k) : (Fin 4 → k) →ₗ[k] Fin 4 → k where
  toFun := app A
  map_add' l l' := by funext i; simp [app, mul_add, Finset.sum_add_distrib]
  map_smul' c l := by
    funext i; simp only [app, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by ring

theorem T_map {z u : k} (π : Equiv.Perm (Fin 5)) (l : Fin 4 → k) (i : Fin 4) :
    T (algebraMap k F z) (algebraMap k F u) π (fun j => algebraMap k F (l j)) i =
      algebraMap k F (T z u π l i) := by
  fin_cases i <;> simp [T, toL, toX, fourier, ofCubics, LinearMap.funLeft]

theorem T_expand {R : Type*} [CommRing R] (M : (Fin 4 → R) →ₗ[R] Fin 4 → R) (l : Fin 4 → R)
    (i : Fin 4) : M l i = ∑ j, l j * M (Pi.single j 1) i := by
  have e : l = ∑ j, l j • (Pi.single j (1 : R) : Fin 4 → R) := by
    funext i; simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [e]
  simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]

/-- The eigen-coordinates `fourierPt` go to combinations of themselves. -/
theorem aut_pt {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) (σ : F ≃ₐ[k] F) :
    ∃ (f : F) (A : Fin 4 → Fin 4 → k), f ≠ 0 ∧ ∀ i, f * σ (fourierPt (algebraMap k[X] F X) t i) =
      app (fun i j => algebraMap k F (A i j)) (fourierPt (algebraMap k[X] F X) t) i := by
  obtain ⟨f, A, hf, hA⟩ := aut_span hm hζ h2 h5 σ
  refine ⟨f, ![![A 0 0, -A 0 3, A 0 1, A 0 2], ![-A 3 0, A 3 3, -A 3 1, -A 3 2],
    ![A 1 0, -A 1 3, A 1 1, A 1 2], ![A 2 0, -A 2 3, A 2 1, A 2 2]], hf, fun i => ?_⟩
  have h0 := hA 0
  have h1 := hA 1
  have h2 := hA 2
  have h3 := hA 3
  simp only [eig, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
    map_mul, map_pow, map_one] at h0 h1 h2 h3
  fin_cases i <;> simp [app, fourierPt, tens, Fin.sum_univ_four]
  · linear_combination h0
  · linear_combination -h3
  · linear_combination h1
  · linear_combination h2

set_option maxHeartbeats 800000 in
theorem pt_independent {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) (c : Fin 4 → k)
    (h : ∑ i, algebraMap k F (c i) * fourierPt (algebraMap k[X] F X) t i = 0) : c = 0 := by
  have h1 := Fintype.linearIndependent_iff.1 (eig_independent hm) ![c 0, c 2, c 3, -c 1] (by
    rw [← h]
    simp [Fin.sum_univ_four, eig, fourierPt, tens, Algebra.smul_def]
    ring)
  have e0 := h1 0
  have e1 := h1 1
  have e2 := h1 2
  have e3 := h1 3
  simp at e0 e1 e2 e3
  funext i
  fin_cases i <;> assumption

/-- The linear map of an automorphism carries the quadric and the cubic to multiples of
themselves. -/
theorem forms_of_aut {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t)
    (σ : F ≃ₐ[k] F) {f : F} {A : Fin 4 → Fin 4 → k} (h2 : (2 : k) ≠ 0)
    (hA : ∀ i, f * σ (fourierPt (algebraMap k[X] F X) t i) =
      app (fun i j => algebraMap k F (A i j)) (fourierPt (algebraMap k[X] F X) t) i) :
    (∀ l, qd (appL A l) = quadCoeff A 2 3 * qd l) ∧
      ∃ μ : k, ∀ l, qd l = 0 → cu (appL A l) = μ * cu l := by
  set x := algebraMap k[X] F X with hx
  have hA' : app (fun i j => algebraMap k F (A i j)) (fourierPt x t) =
      fun i => f * σ (fourierPt x t i) :=
    funext fun i => (hA i).symm
  -- the quadric goes to a multiple of itself
  have hq0 : qd (app (fun i j => algebraMap k F (A i j)) (fourierPt x t)) = 0 := by
    have e : qd (fourierPt x t) = 0 := qd_tens _ _ _ _
    have e' := congrArg σ e
    rw [hA']
    simp only [qd, map_add, map_mul, map_zero] at e' ⊢
    linear_combination f ^ 2 * e'
  have hqf := quadric_form hm h2 (A 0 0 * A 1 0 + A 2 0 * A 3 0) (A 0 1 * A 1 1 + A 2 1 * A 3 1)
    (A 0 2 * A 1 2 + A 2 2 * A 3 2) (A 0 3 * A 1 3 + A 2 3 * A 3 3) (quadCoeff A 0 1)
    (quadCoeff A 0 2) (quadCoeff A 0 3) (quadCoeff A 1 2) (quadCoeff A 1 3) (quadCoeff A 2 3)
    (by
      rintro l rfl
      rw [← hq0, qd_app]
      simp only [quadCoeff, map_add, map_mul]
      rfl)
  obtain ⟨q1, q2, q3, q4, q5, q6, q7, q8, q9⟩ := hqf
  have hL : ∀ l, qd (appL A l) = quadCoeff A 2 3 * qd l := fun l => by
    change qd (app A l) = _
    rw [qd_app, q1, q2, q3, q4, q5, q6, q7, q8, q9, qd]
    ring
  -- the cubic goes to a multiple of itself on the quadric
  have hc0 : cu (app (fun i j => algebraMap k F (A i j)) (fourierPt x t)) = 0 := by
    have e' := congrArg σ (cu_fourierPt hm)
    rw [hA']
    simp only [cu, map_add, map_sub, map_mul, map_pow, map_zero] at e' ⊢
    linear_combination f ^ 3 * e'
  obtain ⟨μ, hμ⟩ := cubic_form hm h2 (cubicCoeff A) (by
    rw [← hc0, fourierPt, cu_app_tens]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [cubicCoeff_map (algebraMap k F) A])
  have hK : ∀ y : k, y ≠ 0 → IsUnit y := fun y hy => hy.isUnit
  have hC : ∀ l, qd l = 0 → cu (appL A l) = μ * cu l := fun l hl => by
    obtain ⟨a, b, c, d, rfl⟩ := exists_tens hK hl
    exact (cu_app_tens A a b c d).trans (hμ a b c d)
  exact ⟨hL, μ, hC⟩

/-- The linear map of an automorphism is onto. -/
theorem surjective_of_aut {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t)
    (σ : F ≃ₐ[k] F) {f : F} {A : Fin 4 → Fin 4 → k} (hf : f ≠ 0)
    (hA : ∀ i, f * σ (fourierPt (algebraMap k[X] F X) t i) =
      app (fun i j => algebraMap k F (A i j)) (fourierPt (algebraMap k[X] F X) t) i) :
    Function.Surjective (appL A) := by
  set x := algebraMap k[X] F X with hx
  rw [← LinearMap.range_eq_top]
  by_contra hne
  obtain ⟨φ, hφ, hle⟩ := Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 hne)
  refine hφ ?_
  have hφ' : ∀ l : Fin 4 → k, φ l = ∑ i, l i * φ (Pi.single i 1) := fun l => by
    have e : l = ∑ j, l j • (Pi.single j (1 : k) : Fin 4 → k) := by
      funext i; simp [Finset.sum_apply, Pi.single_apply]
    conv_lhs => rw [e]
    simp only [map_sum, map_smul, smul_eq_mul]
  have hcol : ∀ j, ∑ i, A i j * φ (Pi.single i 1) = 0 := fun j => by
    have h1 : φ (appL A (Pi.single j 1)) = 0 := hle ⟨_, rfl⟩
    rw [hφ'] at h1
    rw [← h1]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp [appL, app, Pi.single_apply]
  have h0 := pt_independent hm (fun i => φ (Pi.single i 1)) (by
    have e1 : f * σ (∑ i, algebraMap k F (φ (Pi.single i 1)) * fourierPt x t i) = 0 := by
      have : f * σ (∑ i, algebraMap k F (φ (Pi.single i 1)) * fourierPt x t i) =
          ∑ i, algebraMap k F (φ (Pi.single i 1)) * (f * σ (fourierPt x t i)) := by
        rw [map_sum, Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ => by rw [map_mul, σ.commutes]; ring
      rw [this]
      simp only [hA, app, Finset.mul_sum]
      rw [Finset.sum_comm]
      refine Finset.sum_eq_zero fun j _ => ?_
      have h2 := congrArg (algebraMap k F) (hcol j)
      rw [map_sum, map_zero] at h2
      rw [← zero_mul (fourierPt x t j), ← h2, Finset.sum_mul]
      exact Finset.sum_congr rfl fun i _ => by rw [map_mul]; ring
    have e2 := (mul_eq_zero.1 e1).resolve_left hf
    exact (map_eq_zero_iff σ σ.injective).1 e2)
  refine LinearMap.ext fun l => ?_
  rw [hφ' l, LinearMap.zero_apply]
  exact Finset.sum_eq_zero fun i _ => by
    have := congrFun h0 i
    simp only [Pi.zero_apply] at this
    rw [this, mul_zero]

/-- A linear map that is a permutation in Fourier coordinates permutes the coordinates. -/
theorem lift_perm {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t)
    (σ : F ≃ₐ[k] F) {f : F} {A : Fin 4 → Fin 4 → k} (hf : f ≠ 0)
    (hA : ∀ i, f * σ (fourierPt (algebraMap k[X] F X) t i) =
      app (fun i j => algebraMap k F (A i j)) (fourierPt (algebraMap k[X] F X) t) i)
    {ζ : k} (hz : ζ ^ 4 + ζ ^ 3 + ζ ^ 2 + ζ + 1 = 0) (hu : (5 : k) * 5⁻¹ = 1) {c : k}
    (hc : c ≠ 0) {π : Equiv.Perm (Fin 5)} (hπ : ∀ l, appL A l = c • T ζ 5⁻¹ π l) :
    ∃ (f : F) (π : Equiv.Perm (Fin 5)), f ≠ 0 ∧ ∀ i,
      f * σ (bringLin (algebraMap k F ζ) (algebraMap k[X] F X) t i) =
        bringLin (algebraMap k F ζ) (algebraMap k[X] F X) t (π i) := by
  set x := algebraMap k[X] F X with hx
  have hA' : app (fun i j => algebraMap k F (A i j)) (fourierPt x t) =
      fun i => f * σ (fourierPt x t i) :=
    funext fun i => (hA i).symm
  -- lift to the function field
  set s := algebraMap k F ζ with hs
  set u := algebraMap k F 5⁻¹ with hu'
  have hzF : s ^ 4 + s ^ 3 + s ^ 2 + s + 1 = 0 := by
    have := congrArg (algebraMap k F) hz
    simpa only [map_add, map_pow, map_one, map_zero] using this
  have huF : (5 : F) * u = 1 := by
    have := congrArg (algebraMap k F) hu
    simpa only [map_mul, map_one, map_ofNat] using this
  have hF : app (fun i j => algebraMap k F (A i j)) (fourierPt x t) =
      algebraMap k F c • T s u π (fourierPt x t) := by
    funext i
    rw [Pi.smul_apply, smul_eq_mul, T_expand, app, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    have h1 : A i j = c * T ζ 5⁻¹ π (Pi.single j 1) i := by
      have := congrFun (hπ (Pi.single j 1)) i
      rw [Pi.smul_apply, smul_eq_mul] at this
      rw [← this]
      simp [appL, app, Pi.single_apply]
    have h2 : (Pi.single j (1 : F) : Fin 4 → F) =
        fun a => algebraMap k F ((Pi.single j (1 : k) : Fin 4 → k) a) := by
      funext a
      by_cases h : a = j
      · subst h; simp
      · simp [Pi.single_eq_of_ne h]
    rw [h1, map_mul, h2, T_map]
    ring
  have hlin : ∀ i, bringLin s x t i = toX s (fourierPt x t) i := fun i => by
    simp [bringLin, toX, ofCubics, fourierPt, tens]; ring
  have hcF : algebraMap k F c ≠ 0 := (_root_.map_ne_zero _).2 hc
  refine ⟨(algebraMap k F c)⁻¹ * f, π, mul_ne_zero (inv_ne_zero hcF) hf, fun i => ?_⟩
  have e1 := congrFun (congrArg (toX s) (hA'.symm.trans hF)) i
  rw [map_smul, toX_T hzF huF] at e1
  have e2 : toX s (fun i => f * σ (fourierPt x t i)) i = f * σ (toX s (fourierPt x t) i) := by
    have hss : σ s = s := σ.commutes ζ
    simp only [toX, LinearMap.coe_mk, AddHom.coe_mk, ofCubics, map_add, map_sub, map_mul, map_pow,
      hss]
    ring
  rw [e2] at e1
  rw [hlin, hlin, mul_assoc, e1, Pi.smul_apply, smul_eq_mul, inv_mul_cancel_left₀ hcF]
  rfl

/-- **The automorphisms on the model**: `σ` permutes the five coordinates, up to a common factor. -/
theorem aut_model {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) (h30 : (30 : k) ≠ 0) (σ : F ≃ₐ[k] F) :
    ∃ (f : F) (π : Equiv.Perm (Fin 5)), f ≠ 0 ∧ ∀ i,
      f * σ (bringLin (algebraMap k F ζ) (algebraMap k[X] F X) t i) =
        bringLin (algebraMap k F ζ) (algebraMap k[X] F X) t (π i) := by
  have h2 : (2 : k) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h5 : (5 : k) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  have h10 : (10 : k) ≠ 0 := fun h => h30 (by linear_combination 3 * h)
  have h15 : (15 : k) ≠ 0 := fun h => h30 (by linear_combination 2 * h)
  have hz : ζ ^ 4 + ζ ^ 3 + ζ ^ 2 + ζ + 1 = 0 := by linear_combination cyclo_five hζ
  have hu : (5 : k) * 5⁻¹ = 1 := mul_inv_cancel₀ h5
  obtain ⟨f, A, hf, hA⟩ := aut_pt hm hζ h2 h5 σ
  obtain ⟨hL, μ, hC⟩ := forms_of_aut hm σ h2 hA
  have hsurj := surjective_of_aut hm σ hf hA
  have hK : ∀ y : k, y ≠ 0 → IsUnit y := fun y hy => hy.isUnit
  have hm0 : quadCoeff A 2 3 ≠ 0 := fun h => by
    obtain ⟨l, hl⟩ := hsurj ![1, 1, 0, 0]
    have e := hL l
    rw [hl, h, zero_mul] at e
    simp [qd] at e
  obtain ⟨c, π, hπ⟩ := eq_perm hz hu h2 hK (hK _ h10) (hK _ h15) hm0 hL hC
  have hc : c ≠ 0 := by
    rintro rfl
    obtain ⟨l, hl⟩ := hsurj ![1, 1, 0, 0]
    rw [hπ, zero_smul] at hl
    simpa using congrFun hl 0
  exact lift_perm hm σ hf hA hz hu hc hπ

end curve

/-- **Every automorphism of Bring's curve is a permutation of its coordinates.** -/
theorem IsBring.automorphism {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F]
    {z : Fin 5 → F} (h : IsBring k z) {ζ : k} (hζ : IsPrimitiveRoot ζ 5) (h30 : (30 : k) ≠ 0)
    (σ : F ≃ₐ[k] F) :
    ∃ π : Equiv.Perm (Fin 5), ∀ i j, σ (z i / z j) = z (π i) / z (π j) := by
  have h2 : (2 : k) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h5 : (5 : k) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  obtain ⟨x, t, hm, hr⟩ := h.exists_model hζ h2 h5
  obtain ⟨_, _, _, _, _, _, _, rfl, -, -⟩ := hm.exists_functionField hζ h2 h5
  obtain ⟨f, π, hf, hσ⟩ := aut_model hm hζ h30 σ
  refine ⟨π, fun i j => ?_⟩
  rw [hr, hr, map_div₀, ← mul_div_mul_left _ _ hf, hσ, hσ]

end RiemannRoch
