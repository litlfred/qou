/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.Backing.KoideRationalNoGo
import QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge

/-!
# Koide's relation on the Hecke deformation of the generation space

The generation space is the permutation module of `S₃`: a singlet along `(1,1,1)` and a doublet.
Its Hecke deformation is the three-dimensional weight space of
`KoideIdempotentRankProtectionAndWhiteheadBridge`, with singlet line `w = (q², q, 1)` and the
projections `projSym_3 q`, `projMixed_3 q`, cleared by `D = q⁴ + q² + 1`.

* `hecke_equal_norm_iff`: equal norm in the deformed singlet and doublet is
  `D (x² + y² + z²) = 2 (q² x + q y + z)²` (`HeckeKoide`).
* `heckeKoide_one`: at `q = 1` it is Koide's relation.
* `heckeKoide_reverse`: inverting `q` is the same as reversing the order of the generations.
* `invariant_form`: a symmetric form invariant under both generators is
  `a · projSym_3 q + b · projMixed_3 q` after clearing `D`. So the relative normalisation of the
  two sectors is a free choice, for every `q`, including `q = 1`.
* `heckeKoide_at_most_two`: given two roots, at most two values of the third satisfy it, so it is
  an extra condition on the roots, as Koide's relation is.
* `heckeKoide_masses_not_rational`: no nonzero nonnegative roots satisfy it whose squares are, up
  to one positive factor, polynomials in `q` with coefficients in a ring where `a² + b² = 3c²` has
  only the zero solution. Here `q` satisfies no polynomial relation over that ring.

No measured value is used. Base rings: commutative rings, ordered where signs matter.
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.KoideHecke

open Polynomial Matrix
open QOU.MassTheory.Backing.KoideFibreGenerationWeight (nsq tot)
open QOU.MassTheory.Backing.KoideRationalNoGo
open QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge
  (d3Clear projSym_3 projMixed_3 tl3GenU1_3 tl3GenU2_3)

section Ring

variable {R : Type*} [CommRing R]

/-- **The Hecke form of Koide's relation**, generations in the order `x, y, z`. -/
def HeckeKoide (q x y z : R) : Prop :=
  d3Clear q * (x ^ 2 + y ^ 2 + z ^ 2) = 2 * (q ^ 2 * x + q * y + z) ^ 2

/-- Equal norm in the two deformed sectors is `HeckeKoide`, when `D` is not a zero divisor. -/
theorem hecke_equal_norm_iff {q : R} (hD : IsLeftRegular (d3Clear q)) (x y z : R) :
    projSym_3 q *ᵥ ![x, y, z] ⬝ᵥ projSym_3 q *ᵥ ![x, y, z] =
      projMixed_3 q *ᵥ ![x, y, z] ⬝ᵥ projMixed_3 q *ᵥ ![x, y, z] ↔ HeckeKoide q x y z := by
  have e : projMixed_3 q *ᵥ ![x, y, z] ⬝ᵥ projMixed_3 q *ᵥ ![x, y, z] -
      projSym_3 q *ᵥ ![x, y, z] ⬝ᵥ projSym_3 q *ᵥ ![x, y, z] =
      d3Clear q * (d3Clear q * (x ^ 2 + y ^ 2 + z ^ 2) - 2 * (q ^ 2 * x + q * y + z) ^ 2) := by
    simp [projMixed_3, projSym_3, d3Clear, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
      Matrix.one_apply]
    ring
  unfold HeckeKoide
  constructor
  · intro h
    apply sub_eq_zero.mp
    apply hD
    show d3Clear q * _ = d3Clear q * 0
    rw [← e, h, sub_self, mul_zero]
  · intro h
    rw [h, sub_self, mul_zero] at e
    exact (sub_eq_zero.mp e).symm

/-- At `q = 1` the Hecke form is Koide's relation. -/
theorem heckeKoide_one (x y z : R) :
    HeckeKoide 1 x y z ↔ 3 * nsq ![x, y, z] = 2 * tot ![x, y, z] ^ 2 := by
  simp [HeckeKoide, d3Clear, nsq, tot]
  norm_num

/-- `q ↦ q⁻¹` reverses the order of the generations. -/
theorem heckeKoide_reverse {q p : R} (h : q * p = 1) (x y z : R) :
    HeckeKoide p x y z ↔ HeckeKoide q z y x := by
  have hq : IsUnit (q ^ 4) := (isUnit_iff_exists_inv.mpr ⟨p, h⟩).pow 4
  have e : q ^ 4 * (d3Clear p * (x ^ 2 + y ^ 2 + z ^ 2) - 2 * (p ^ 2 * x + p * y + z) ^ 2) =
      d3Clear q * (z ^ 2 + y ^ 2 + x ^ 2) - 2 * (q ^ 2 * z + q * y + x) ^ 2 := by
    have h2 : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, h, one_pow]
    have h4 : q ^ 4 * p ^ 4 = 1 := by rw [← mul_pow, h, one_pow]
    have hs : q ^ 2 * (p ^ 2 * x + p * y + z) = q ^ 2 * z + q * y + x := by
      linear_combination x * h2 + q * y * h
    have hd : q ^ 4 * d3Clear p = d3Clear q := by
      unfold d3Clear; linear_combination h4 + q ^ 2 * h2
    rw [← hs, ← hd]; ring
  unfold HeckeKoide
  rw [← sub_eq_zero, ← sub_eq_zero (a := d3Clear q * _), ← e, hq.mul_right_eq_zero]

/-- **The invariant forms.** A symmetric matrix commuting with both generators is, after clearing
`D`, a combination of the two projections. The two coefficients are free. -/
theorem invariant_form {q p : R} (hq : q * p = 1) (B : Matrix (Fin 3) (Fin 3) R) (hB : Bᵀ = B)
    (h₁ : B * tl3GenU1_3 q = tl3GenU1_3 q * B) (h₂ : B * tl3GenU2_3 q = tl3GenU2_3 q * B) :
    ∃ a b : R, d3Clear q • B = a • projSym_3 q + b • projMixed_3 q := by
  have s10 : B 1 0 = B 0 1 := congrFun (congrFun hB 0) 1
  have s20 : B 2 0 = B 0 2 := congrFun (congrFun hB 0) 2
  have s21 : B 2 1 = B 1 2 := congrFun (congrFun hB 1) 2
  have e₁ := congrFun (congrFun h₁ 0) 1
  have e₂ := congrFun (congrFun h₁ 0) 2
  have e₃ := congrFun (congrFun h₂ 0) 1
  have e₄ := congrFun (congrFun h₂ 1) 2
  simp [tl3GenU1_3, tl3GenU2_3, Matrix.mul_apply, Fin.sum_univ_three] at e₁ e₂ e₃ e₄
  -- `B = β + γ · projSym_3 q`
  have b12 : B 1 2 = p * B 0 2 := by linear_combination -(B 1 2) * hq + p * e₂
  have b01 : B 0 1 = q * B 0 2 := by linear_combination e₃
  have b11 : B 1 1 = B 0 0 + (1 - q ^ 2) * B 0 2 := by
    linear_combination p * e₁ + p * (1 - q ^ 2) * b01 +
      ((1 - q ^ 2) * B 0 2 + B 0 0 - B 1 1) * hq
  have b22 : B 2 2 = B 0 0 + (p ^ 2 - q ^ 2) * B 0 2 := by
    linear_combination p * e₄ + (B 1 1 - B 2 2 - q * B 1 2) * hq + b11 + (p - q) * b12 -
      B 0 2 * hq
  refine ⟨B 0 0 - q ^ 4 * (p ^ 2 * B 0 2) + d3Clear q * (p ^ 2 * B 0 2),
    B 0 0 - q ^ 4 * (p ^ 2 * B 0 2), ?_⟩
  have h2 : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [projMixed_3, projSym_3, s10, s20, s21, b01, b11, b12, b22] <;>
    unfold d3Clear
  · ring
  · linear_combination -(q ^ 4 + q ^ 2 + 1) * q * B 0 2 * h2
  · linear_combination -(q ^ 4 + q ^ 2 + 1) * B 0 2 * h2
  · linear_combination -(q ^ 4 + q ^ 2 + 1) * q * B 0 2 * h2
  · linear_combination (q ^ 4 + q ^ 2 + 1) * (q ^ 2 - 1) * B 0 2 * h2
  · linear_combination -(q ^ 4 + q ^ 2 + 1) * p * B 0 2 * hq
  · linear_combination -(q ^ 4 + q ^ 2 + 1) * B 0 2 * h2
  · linear_combination -(q ^ 4 + q ^ 2 + 1) * p * B 0 2 * hq
  · linear_combination (q ^ 4 + q ^ 2 + 1) * q ^ 2 * B 0 2 * h2

/-- **The condition on the third root.** With `k = q⁴ + q² − 1` and `L = q² x + q y`, the relation
multiplied by `k` is `(k z − 2L)² = D (2L² − k (x² + y²))`. -/
theorem heckeKoide_square (q x y z : R) :
    (q ^ 4 + q ^ 2 - 1) * (d3Clear q * (x ^ 2 + y ^ 2 + z ^ 2) - 2 * (q ^ 2 * x + q * y + z) ^ 2) =
      ((q ^ 4 + q ^ 2 - 1) * z - 2 * (q ^ 2 * x + q * y)) ^ 2 -
        d3Clear q * (2 * (q ^ 2 * x + q * y) ^ 2 - (q ^ 4 + q ^ 2 - 1) * (x ^ 2 + y ^ 2)) := by
  unfold d3Clear; ring

/-- **The relation is a genuine extra condition.** For given `q`, `x`, `y` with `q⁴ + q² ≠ 1`, no
three different values of `z` satisfy it. -/
theorem heckeKoide_at_most_two [IsDomain R] {q x y z z' z'' : R} (hk : q ^ 4 + q ^ 2 - 1 ≠ 0)
    (h : HeckeKoide q x y z) (h' : HeckeKoide q x y z') (h'' : HeckeKoide q x y z'')
    (n : z ≠ z') (n' : z ≠ z'') : z' = z'' := by
  unfold HeckeKoide d3Clear at h h' h''
  have a : (q ^ 4 + q ^ 2 - 1) * (z + z') - 4 * (q ^ 2 * x + q * y) = 0 :=
    (mul_eq_zero.mp (show (z - z') * _ = 0 by linear_combination h - h')).resolve_left
      (sub_ne_zero.mpr n)
  have b : (q ^ 4 + q ^ 2 - 1) * (z + z'') - 4 * (q ^ 2 * x + q * y) = 0 :=
    (mul_eq_zero.mp (show (z - z'') * _ = 0 by linear_combination h - h'')).resolve_left
      (sub_ne_zero.mpr n')
  have c : (q ^ 4 + q ^ 2 - 1) * (z' - z'') = 0 := by linear_combination a - b
  exact sub_eq_zero.mp ((mul_eq_zero.mp c).resolve_left hk)

end Ring

/-! ## No polynomial solution -/

section Polynomial

variable {A : Type*} [CommRing A]

/-- Koide's form has no nonzero zero in `A`. -/
private theorem koide_zero (hA : NoThree A) {x y z : A}
    (h : 3 * (x ^ 2 + y ^ 2 + z ^ 2) = 2 * (x + y + z) ^ 2) : x = 0 ∧ y = 0 ∧ z = 0 := by
  have t : ∀ a : A, 3 * a = 0 → a = 0 := fun a ha =>
    (hA 0 0 a (by linear_combination -a * ha)).2.2
  obtain ⟨h1, h2, h3⟩ := hA (z - 2 * (x + y)) (3 * y) (x + 2 * y) (by linear_combination h)
  have hy := t y h2
  have hx : x = 0 := by linear_combination h3 - 2 * hy
  exact ⟨hx, hy, by linear_combination h1 + 2 * hx + 2 * hy⟩

/-- The form in the coordinates `q² x, q y, z`, cleared of denominators, at `q = 1 + X`. Its value
at `X = 0` is Koide's form, so it has no nonzero zero in `A[X]`. -/
theorem hecke_form_zero (hA : NoThree A) (a b c : A[X])
    (h : d3Clear (X + 1) * a ^ 2 + d3Clear (X + 1) * (X + 1) ^ 2 * b ^ 2 +
      d3Clear (X + 1) * (X + 1) ^ 4 * c ^ 2 = 2 * (X + 1) ^ 4 * (a + b + c) ^ 2) :
    a = 0 ∧ b = 0 ∧ c = 0 := by
  have H : ∀ n : ℕ, ∀ a b c : A[X], d3Clear (X + 1) * a ^ 2 + d3Clear (X + 1) * (X + 1) ^ 2 * b ^ 2 +
      d3Clear (X + 1) * (X + 1) ^ 4 * c ^ 2 = 2 * (X + 1) ^ 4 * (a + b + c) ^ 2 →
      X ^ n ∣ a ∧ X ^ n ∣ b ∧ X ^ n ∣ c := by
    intro n
    induction n with
    | zero => intro a b c _; simp
    | succ n ih =>
      intro a b c h
      have h0 := congrArg (eval 0) h
      simp only [d3Clear, eval_add, eval_mul, eval_pow, eval_X, eval_one, eval_ofNat, zero_add,
        one_pow, mul_one] at h0
      obtain ⟨ha, hb, hc⟩ := koide_zero hA (x := eval 0 a) (y := eval 0 b) (z := eval 0 c)
        (by linear_combination h0)
      rw [← coeff_zero_eq_eval_zero, ← X_dvd_iff] at ha hb hc
      obtain ⟨a', rfl⟩ := ha
      obtain ⟨b', rfl⟩ := hb
      obtain ⟨c', rfl⟩ := hc
      have hreg : ∀ f g : A[X], X * f = X * g → f = g := fun f g hfg => by
        ext d
        simpa using congrArg (fun r => coeff r (d + 1)) hfg
      obtain ⟨ha, hb, hc⟩ := ih a' b' c' (hreg _ _ (hreg _ _ (by linear_combination h)))
      simp only [pow_succ']
      exact ⟨mul_dvd_mul_left X ha, mul_dvd_mul_left X hb, mul_dvd_mul_left X hc⟩
  have zero : ∀ x : A[X], (∀ n : ℕ, X ^ n ∣ x) → x = 0 := by
    intro x hx
    ext d
    exact (X_pow_dvd_iff.mp (hx (d + 1))) d (Nat.lt_succ_self d)
  exact ⟨zero a fun n => (H n a b c h).1, zero b fun n => (H n a b c h).2.1,
    zero c fun n => (H n a b c h).2.2⟩

end Polynomial

/-! ## No rational masses -/

section Masses

variable {A R : Type*} [CommRing A] [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- A form `Σ cᵢ xᵢ² = e (Σ xᵢ)²` with no nonzero zero in `A` has no zero with `x₀ ≠ 0` whose
squares, and whose sum of products, come from `A` up to one positive factor. -/
private theorem first_zero (φ : A →+* R) (hφ : Function.Injective φ) {c₀ c₁ c₂ e : A}
    (hA : ∀ a b c : A, c₀ * a ^ 2 + c₁ * b ^ 2 + c₂ * c ^ 2 = e * (a + b + c) ^ 2 →
      a = 0 ∧ b = 0 ∧ c = 0)
    {x y z d s : R} {a₀ a₁ a₂ t : A} (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z)
    (hd : 0 < d) (hs : 0 < s)
    (h₀ : d * x ^ 2 = s * φ a₀) (h₁ : d * y ^ 2 = s * φ a₁) (h₂ : d * z ^ 2 = s * φ a₂)
    (ht : s * φ t = 4 * (d * x * y + d * y * z + d * z * x))
    (H : φ c₀ * x ^ 2 + φ c₁ * y ^ 2 + φ c₂ * z ^ 2 = φ e * (x + y + z) ^ 2) : x = 0 := by
  have hs0 : s ≠ 0 := hs.ne'
  have n₁ : 0 ≤ φ a₁ := nonneg_of_mul_nonneg_right (h₁ ▸ by positivity) hs
  have n₂ : 0 ≤ φ a₂ := nonneg_of_mul_nonneg_right (h₂ ▸ by positivity) hs
  have nt : 0 ≤ φ t := nonneg_of_mul_nonneg_right (ht ▸ by positivity) hs
  have hxx : (d * x * y) ^ 2 = s ^ 2 * φ a₀ * φ a₁ := by
    linear_combination (d * y ^ 2) * h₀ + s * φ a₀ * h₁
  have hyy : (d * y * z) ^ 2 = s ^ 2 * φ a₁ * φ a₂ := by
    linear_combination (d * z ^ 2) * h₁ + s * φ a₁ * h₂
  have hzz : (d * z * x) ^ 2 = s ^ 2 * φ a₀ * φ a₂ := by
    linear_combination (d * z ^ 2) * h₀ + s * φ a₀ * h₂
  let Dy : A := 8 * (4 * a₂ + t)
  let Dz : A := 8 * (4 * a₁ + t)
  let Ny : A := t ^ 2 + 16 * a₀ * a₁ - 16 * a₀ * a₂ - 16 * a₁ * a₂
  let Nz : A := t ^ 2 + 16 * a₀ * a₂ - 16 * a₀ * a₁ - 16 * a₁ * a₂
  have ey : φ Dy * (d * x * y) = s * φ Ny := by
    simp only [Dy, Ny, map_add, map_sub, map_mul, map_pow, map_ofNat]
    apply mul_left_cancel₀ hs0
    linear_combination
      -(s * φ t - 4 * (d * x * y) + 4 * (d * y * z + d * z * x)) * ht +
        16 * hxx - 16 * hyy - 16 * hzz - 32 * (d * x * y) * h₂
  have ez : φ Dz * (d * z * x) = s * φ Nz := by
    simp only [Dz, Nz, map_add, map_sub, map_mul, map_pow, map_ofNat]
    apply mul_left_cancel₀ hs0
    linear_combination
      -(s * φ t - 4 * (d * z * x) + 4 * (d * x * y + d * y * z)) * ht +
        16 * hzz - 16 * hxx - 16 * hyy - 32 * (d * z * x) * h₁
  let P : A := a₀ * Dy * Dz
  let Q : A := Ny * Dz
  let W : A := Nz * Dy
  have eP : s * φ P = φ Dy * φ Dz * d * x * x := by
    simp only [P, map_mul]; linear_combination -(φ Dy * φ Dz) * h₀
  have eQ : s * φ Q = φ Dy * φ Dz * d * x * y := by
    simp only [Q, map_mul]; linear_combination -(φ Dz) * ey
  have eW : s * φ W = φ Dy * φ Dz * d * x * z := by
    simp only [W, map_mul]; linear_combination -(φ Dy) * ez
  have hP := (hA P Q W (by
    apply hφ
    apply mul_left_cancel₀ (pow_ne_zero 2 hs0)
    have key : φ c₀ * (s * φ P) ^ 2 + φ c₁ * (s * φ Q) ^ 2 + φ c₂ * (s * φ W) ^ 2 =
        φ e * (s * φ P + s * φ Q + s * φ W) ^ 2 := by
      rw [eP, eQ, eW]
      linear_combination (φ Dy * φ Dz * d * x) ^ 2 * H
    simp only [map_add, map_mul, map_pow]
    linear_combination key)).1
  have sq0 : ∀ {w : R} {a : A}, d * w ^ 2 = s * φ a → φ a = 0 → w = 0 := fun {w a} h h' => by
    rw [h', mul_zero] at h
    exact pow_eq_zero_iff two_ne_zero |>.mp ((mul_eq_zero.mp h).resolve_left hd.ne')
  -- if only the first root is nonzero, `(a₀, 0, 0)` is a zero of the form
  have single : y = 0 → z = 0 → x = 0 := by
    intro y0 z0
    subst y0 z0
    refine sq0 h₀ ?_
    rw [(hA a₀ 0 0 (by
      apply hφ
      apply mul_left_cancel₀ hs0
      simp only [map_add, map_mul, map_pow, map_zero]
      linear_combination -(φ c₀ - φ e) * φ a₀ * h₀ + d * φ a₀ * H)).1, map_zero]
  have hP' : φ a₀ * φ Dy * φ Dz = 0 := by
    rw [← map_mul, ← map_mul, show a₀ * Dy * Dz = 0 from hP, map_zero]
  have dy : φ Dy = 8 * (4 * φ a₂ + φ t) := by simp only [Dy, map_add, map_mul, map_ofNat]
  have dz : φ Dz = 8 * (4 * φ a₁ + φ t) := by simp only [Dz, map_add, map_mul, map_ofNat]
  have prods : φ t = 0 → x * y = 0 ∧ z * x = 0 := by
    intro h
    rw [h, mul_zero] at ht
    have p₁ : 0 ≤ d * x * y := by positivity
    have p₂ : 0 ≤ d * y * z := by positivity
    have p₃ : 0 ≤ d * z * x := by positivity
    have q₁ : d * (x * y) = 0 := by linarith
    have q₃ : d * (z * x) = 0 := by linarith
    exact ⟨(mul_eq_zero.mp q₁).resolve_left hd.ne', (mul_eq_zero.mp q₃).resolve_left hd.ne'⟩
  rcases mul_eq_zero.mp hP' with h | h
  · rcases mul_eq_zero.mp h with h | h
    · exact sq0 h₀ h
    · rw [dy] at h
      have z0 := sq0 h₂ (by linarith)
      rcases mul_eq_zero.mp (prods (by linarith)).1 with h | h
      · exact h
      · exact single h z0
  · rw [dz] at h
    have y0 := sq0 h₁ (by linarith)
    rcases mul_eq_zero.mp (prods (by linarith)).2 with h | h
    · exact single y0 h
    · exact h

/-- **No rational masses satisfy the Hecke form.** Let `φ : A[X] → R` be injective into an ordered
ring, where `a² + b² = 3c²` has only the zero solution in `A`, and let `q = φ(X + 1) > 0`. If the
roots `x, y, z ≥ 0` have squares proportional to elements of the image, with one positive factor,
and satisfy the Hecke form of Koide's relation, then they vanish. -/
theorem heckeKoide_masses_not_rational (hA : NoThree A) (φ : A[X] →+* R)
    (hφ : Function.Injective φ) {q x y z d s : R} (hq : q = φ (X + 1)) (hq0 : 0 < q)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) (hd : 0 < d) (hs : 0 < s) (a : Fin 3 → A[X])
    (h₀ : d * x ^ 2 = s * φ (a 0)) (h₁ : d * y ^ 2 = s * φ (a 1)) (h₂ : d * z ^ 2 = s * φ (a 2))
    (H : HeckeKoide q x y z) : x = 0 ∧ y = 0 ∧ z = 0 := by
  let g : A[X] := X + 1
  have F : ∀ a b c : A[X], d3Clear g * a ^ 2 + d3Clear g * g ^ 2 * b ^ 2 +
      d3Clear g * g ^ 4 * c ^ 2 = 2 * g ^ 4 * (a + b + c) ^ 2 → a = 0 ∧ b = 0 ∧ c = 0 :=
    hecke_form_zero hA
  let t : A[X] := d3Clear g * (a 0 + a 1 + a 2) - 2 * (g ^ 4 * a 0 + g ^ 2 * a 1 + a 2)
  have eg : φ g = q := hq.symm
  have eD : φ (d3Clear g) = d3Clear q := by simp only [d3Clear, map_add, map_pow, map_one, eg]
  have k₀ : d * (q ^ 2 * x) ^ 2 = s * φ (g ^ 4 * a 0) := by
    simp only [map_mul, map_pow, eg]; linear_combination q ^ 4 * h₀
  have k₁ : d * (q * y) ^ 2 = s * φ (g ^ 2 * a 1) := by
    simp only [map_mul, map_pow, eg]; linear_combination q ^ 2 * h₁
  unfold HeckeKoide at H
  have kt : s * φ t = 4 * (d * (q ^ 2 * x) * (q * y) + d * (q * y) * z + d * z * (q ^ 2 * x)) := by
    simp only [t, map_sub, map_add, map_mul, map_pow, map_ofNat, eg, eD]
    linear_combination d * H - (d3Clear q - 2 * q ^ 4) * h₀ - (d3Clear q - 2 * q ^ 2) * h₁ -
      (d3Clear q - 2) * h₂
  have K : φ (d3Clear g) * (q ^ 2 * x) ^ 2 + φ (d3Clear g * g ^ 2) * (q * y) ^ 2 +
      φ (d3Clear g * g ^ 4) * z ^ 2 = φ (2 * g ^ 4) * (q ^ 2 * x + q * y + z) ^ 2 := by
    simp only [map_mul, map_pow, map_ofNat, eg, eD]
    linear_combination q ^ 4 * H
  have nx : 0 ≤ q ^ 2 * x := by positivity
  have ny : 0 ≤ q * y := by positivity
  have r₀ := first_zero φ hφ F nx ny hz hd hs k₀ k₁ h₂ kt K
  have r₁ := first_zero (c₀ := d3Clear g * g ^ 2) (c₁ := d3Clear g * g ^ 4) (c₂ := d3Clear g)
    (e := 2 * g ^ 4) φ hφ
    (fun a b c h => by
      obtain ⟨h1, h2, h3⟩ := F c a b (by linear_combination h)
      exact ⟨h2, h3, h1⟩)
    ny hz nx hd hs k₁ h₂ k₀ (by linear_combination kt) (by linear_combination K)
  have r₂ := first_zero (c₀ := d3Clear g * g ^ 4) (c₁ := d3Clear g) (c₂ := d3Clear g * g ^ 2)
    (e := 2 * g ^ 4) φ hφ
    (fun a b c h => by
      obtain ⟨h1, h2, h3⟩ := F b c a (by linear_combination h)
      exact ⟨h3, h1, h2⟩)
    hz nx ny hd hs h₂ k₀ k₁ (by linear_combination kt) (by linear_combination K)
  exact ⟨(mul_eq_zero.mp r₀).resolve_left (by positivity),
    (mul_eq_zero.mp r₁).resolve_left hq0.ne', r₂⟩

end Masses

end QOU.MassTheory.Backing.KoideHecke
