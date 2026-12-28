/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.MvPolynomial.Monad
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.MvPolynomial.Rename
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination

/-!
# The rotations of the cube, their quartic forms and their fixed points

The rotation group of the cube (the symmetric group on four letters) acts on three coordinates by
signed permutations. Everything here is over a commutative ring.

* `invariant_quartic`: a quartic form that is invariant under the two sign changes and the cyclic
  permutation is `a (x⁴+y⁴+z⁴) + b (x²y²+y²z²+z²x²)`, if `2` is not a zero divisor.
* `singular_pow`: at a common zero of the three partial derivatives of
  `x⁴+y⁴+z⁴ + t (x²y²+y²z²+z²x²)`, one has `8 (t+1)(t+2)(t-2)² x⁷ = 0`, and the same for `y`, `z`.
  So the curve is smooth when `2`, `t+1`, `t-2`, `t+2` are units (`smooth_of_isUnit`).
* `singular_neg_two`, `singular_two`, `singular_neg_one`: the three excluded values are singular;
  `quartic_two`, `quartic_neg_two` are a double conic and four lines.
* `no_stable_pair`: if a quarter turn and the cyclic permutation preserve a pair of lines, then the
  spanning vectors are killed by `2`. In particular there is no invariant line.

-- Ref: [klein1884ikosaeder] F. Klein, Vorlesungen über das Ikosaeder, Teubner, Leipzig, 1884
-/

namespace QOU.EightfoldWay.OctahedralQuartics

/-! ## Invariant quartic forms -/

section Invariants

open MvPolynomial

variable {R : Type*} [CommRing R]

/-- The exponent `(i, j, k)`. -/
noncomputable def expo (i j k : ℕ) : Fin 3 →₀ ℕ :=
  Finsupp.single 0 i + Finsupp.single 1 j + Finsupp.single 2 k

theorem expo_apply (i j k : ℕ) : expo i j k 0 = i ∧ expo i j k 1 = j ∧ expo i j k 2 = k := by
  simp [expo]

theorem expo_eta (d : Fin 3 →₀ ℕ) : d = expo (d 0) (d 1) (d 2) := by
  ext i
  fin_cases i
  · exact (expo_apply _ _ _).1.symm
  · exact (expo_apply _ _ _).2.1.symm
  · exact (expo_apply _ _ _).2.2.symm

theorem expo_inj {i j k i' j' k' : ℕ} :
    expo i j k = expo i' j' k' ↔ i = i' ∧ j = j' ∧ k = k' := by
  constructor
  · intro h
    have h0 := DFunLike.congr_fun h 0
    have h1 := DFunLike.congr_fun h 1
    have h2 := DFunLike.congr_fun h 2
    rw [(expo_apply _ _ _).1, (expo_apply _ _ _).1] at h0
    rw [(expo_apply _ _ _).2.1, (expo_apply _ _ _).2.1] at h1
    rw [(expo_apply _ _ _).2.2, (expo_apply _ _ _).2.2] at h2
    exact ⟨h0, h1, h2⟩
  · rintro ⟨rfl, rfl, rfl⟩; rfl

/-- Multiply the variables by constants. -/
noncomputable def scale (ε : Fin 3 → R) : MvPolynomial (Fin 3) R →ₐ[R] MvPolynomial (Fin 3) R :=
  bind₁ fun i => C (ε i) * X i

theorem coeff_scale (ε : Fin 3 → R) (f : MvPolynomial (Fin 3) R) (i j k : ℕ) :
    coeff (expo i j k) (scale ε f) = ε 0 ^ i * ε 1 ^ j * ε 2 ^ k * coeff (expo i j k) f := by
  induction f using MvPolynomial.induction_on' with
  | monomial d a =>
    have : scale ε (monomial d a) = monomial d (ε 0 ^ d 0 * ε 1 ^ d 1 * ε 2 ^ d 2 * a) := by
      have e : ∏ i ∈ d.support, (C (ε i) * X i : MvPolynomial (Fin 3) R) ^ d i
          = ∏ i, (C (ε i) * X i) ^ d i :=
        Finset.prod_subset (Finset.subset_univ _) fun i _ hi => by
          rw [Finsupp.notMem_support_iff.1 hi, pow_zero]
      rw [scale, bind₁_monomial, e, Fin.prod_univ_three,
        monomial_eq (s := d), Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
      simp only [mul_pow, map_mul, map_pow]
      ring
    rw [this, coeff_monomial, coeff_monomial]
    split_ifs with h
    · subst h; rw [(expo_apply _ _ _).1, (expo_apply _ _ _).2.1, (expo_apply _ _ _).2.2]
    · ring
  | add p q hp hq => rw [map_add, coeff_add, coeff_add, hp, hq]; ring

/-- The cyclic permutation `x → y → z → x` of the variables. -/
noncomputable def cyc : MvPolynomial (Fin 3) R →ₐ[R] MvPolynomial (Fin 3) R :=
  rename (finRotate 3)

theorem coeff_cyc (f : MvPolynomial (Fin 3) R) (i j k : ℕ) :
    coeff (expo k i j) (cyc f) = coeff (expo i j k) f := by
  have : expo k i j = Finsupp.mapDomain (finRotate 3) (expo i j k) := by
    simp only [expo, Finsupp.mapDomain_add, Finsupp.mapDomain_single]
    change _ = Finsupp.single 1 i + Finsupp.single 2 j + Finsupp.single 0 k
    abel
  rw [this, cyc, coeff_rename_mapDomain _ (finRotate 3).injective]

/-- `x⁴ + y⁴ + z⁴`. -/
noncomputable def fermat (R : Type*) [CommRing R] : MvPolynomial (Fin 3) R :=
  monomial (expo 4 0 0) 1 + monomial (expo 0 4 0) 1 + monomial (expo 0 0 4) 1

/-- `x²y² + y²z² + z²x²`. -/
noncomputable def squares (R : Type*) [CommRing R] : MvPolynomial (Fin 3) R :=
  monomial (expo 2 2 0) 1 + monomial (expo 0 2 2) 1 + monomial (expo 2 0 2) 1

theorem fermat_eq : fermat R = X 0 ^ 4 + X 1 ^ 4 + X 2 ^ 4 := by
  simp [fermat, expo, X_pow_eq_monomial]

theorem squares_eq :
    squares R = X 0 ^ 2 * X 1 ^ 2 + X 1 ^ 2 * X 2 ^ 2 + X 2 ^ 2 * X 0 ^ 2 := by
  simp [squares, expo, X_pow_eq_monomial, monomial_mul, add_comm]

/-- **The invariant quartic forms are a pencil.** The hypotheses use only the alternating subgroup. -/
theorem invariant_quartic (h2 : ∀ a : R, 2 * a = 0 → a = 0) {f : MvPolynomial (Fin 3) R}
    (hf : f.IsHomogeneous 4) (h1 : scale ![-1, -1, 1] f = f) (h1' : scale ![1, -1, -1] f = f)
    (hc : cyc f = f) :
    f = C (coeff (expo 4 0 0) f) * fermat R + C (coeff (expo 2 2 0) f) * squares R := by
  have odd1 : ∀ i j k, (-1 : R) ^ (i + j) * coeff (expo i j k) f = coeff (expo i j k) f := by
    intro i j k
    conv_rhs => rw [← h1, coeff_scale]
    change _ = (-1 : R) ^ i * (-1) ^ j * 1 ^ k * _
    rw [one_pow, pow_add, mul_one]
  have odd2 : ∀ i j k, (-1 : R) ^ (j + k) * coeff (expo i j k) f = coeff (expo i j k) f := by
    intro i j k
    conv_rhs => rw [← h1', coeff_scale]
    change _ = (1 : R) ^ i * (-1) ^ j * (-1) ^ k * _
    rw [one_pow, pow_add, one_mul]
  have rot : ∀ i j k, coeff (expo k i j) f = coeff (expo i j k) f := fun i j k => by
    conv_lhs => rw [← hc]
    exact coeff_cyc f i j k
  have z1 : ∀ i j k, Odd (i + j) → coeff (expo i j k) f = 0 := fun i j k h => by
    have := odd1 i j k; rw [h.neg_one_pow] at this
    exact h2 _ (by linear_combination -this)
  have z2 : ∀ i j k, Odd (j + k) → coeff (expo i j k) f = 0 := fun i j k h => by
    have := odd2 i j k; rw [h.neg_one_pow] at this
    exact h2 _ (by linear_combination -this)
  have r1 : coeff (expo 0 0 4) f = coeff (expo 4 0 0) f := (rot 0 4 0).trans (rot 4 0 0)
  have r2 : coeff (expo 2 0 2) f = coeff (expo 2 2 0) f := (rot 0 2 2).trans (rot 2 2 0)
  ext d
  rw [expo_eta d]
  generalize d 0 = i
  generalize d 1 = j
  generalize d 2 = k
  simp only [fermat, squares, coeff_add, coeff_C_mul, coeff_monomial, expo_inj]
  by_cases hs : i + j + k = 4
  · obtain rfl : k = 4 - i - j := by omega
    have hi : i ≤ 4 := by omega
    interval_cases i <;> (have hj : j ≤ 4 := by omega) <;> interval_cases j <;>
      first
      | omega
      | (simp; done)
      | (rw [z1 _ _ _ (by decide)]; simp)
      | (rw [z2 _ _ _ (by decide)]; simp)
      | (simp [rot 4 0 0, r1]; done)
      | simp [rot 2 2 0, r2]
  · have : coeff (expo i j k) f = 0 := by
      by_contra hne
      apply hs
      have := hf hne
      rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => by simp), Fin.sum_univ_three,
        (expo_apply _ _ _).1, (expo_apply _ _ _).2.1, (expo_apply _ _ _).2.2] at this
      simpa using this
    rw [this]
    rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega),
      if_neg (by omega), if_neg (by omega)]
    ring

end Invariants

/-! ## Singular members of the pencil -/

section Singular

variable {R : Type*} [CommRing R]

/-- The quartic form of the pencil. -/
def quartic (t x y z : R) : R :=
  x ^ 4 + y ^ 4 + z ^ 4 + t * (x ^ 2 * y ^ 2 + y ^ 2 * z ^ 2 + z ^ 2 * x ^ 2)

/-- Its derivative in the first variable; the others follow by the cyclic symmetry. -/
def dq (t x y z : R) : R := 4 * x ^ 3 + 2 * t * x * (y ^ 2 + z ^ 2)

/-- `dq` is the derivative: the expansion of the form to first order. -/
theorem quartic_expand (t x y z e : R) : ∃ r, quartic t (x + e) y z
    = quartic t x y z + e * dq t x y z + e ^ 2 * r :=
  ⟨6 * x ^ 2 + 4 * x * e + e ^ 2 + t * (y ^ 2 + z ^ 2), by simp only [quartic, dq]; ring⟩

theorem quartic_cyc (t x y z : R) : quartic t x y z = quartic t y z x := by
  simp only [quartic]; ring

theorem euler (t x y z : R) :
    4 * quartic t x y z = x * dq t x y z + y * dq t y z x + z * dq t z x y := by
  simp only [quartic, dq]; ring

/-- **A power of each coordinate is killed by the discriminant.** -/
theorem singular_pow {t x y z : R} (hx : dq t x y z = 0) (hy : dq t y z x = 0)
    (hz : dq t z x y = 0) : 8 * ((t + 1) * (t + 2) * (t - 2) ^ 2) * x ^ 7 = 0 := by
  simp only [dq] at hx hy hz
  linear_combination
    2 * (t - 2) * (t ^ 3 * x ^ 4 - t ^ 3 * y ^ 2 * z ^ 2 + t ^ 2 * x ^ 4 + 2 * t ^ 2 * x ^ 2 * y ^ 2
      + 2 * t ^ 2 * x ^ 2 * z ^ 2 - 2 * t ^ 2 * y ^ 2 * z ^ 2 - 4 * t * x ^ 4
      + 2 * t * x ^ 2 * y ^ 2 + 2 * t * x ^ 2 * z ^ 2 - 4 * x ^ 4) * hx
    - 2 * t ^ 2 * x * y * (t - 2) * (t * x ^ 2 - t * z ^ 2 + x ^ 2) * hy
    - 2 * t ^ 2 * x * z * (t - 2) * (t * x ^ 2 - t * y ^ 2 + x ^ 2) * hz

/-- **Smooth members.** If `2`, `t+1`, `t+2`, `t-2` are units, then every common zero of the three
derivatives is `0`, over every reduced ring, in particular over a field. -/
theorem smooth_of_isUnit [IsReduced R] {t x y z : R} (h2 : IsUnit (2 : R)) (h1 : IsUnit (t + 1))
    (hp : IsUnit (t + 2)) (hm : IsUnit (t - 2)) (hx : dq t x y z = 0) (hy : dq t y z x = 0)
    (hz : dq t z x y = 0) : x = 0 ∧ y = 0 ∧ z = 0 := by
  have hu : IsUnit (8 * ((t + 1) * (t + 2) * (t - 2) ^ 2)) := by
    have h8 : IsUnit (8 : R) := by
      have := h2.pow 3; norm_num at this; exact this
    exact h8.mul ((h1.mul hp).mul (hm.pow 2))
  have k : ∀ w : R, 8 * ((t + 1) * (t + 2) * (t - 2) ^ 2) * w ^ 7 = 0 → w = 0 := fun w hw =>
    (IsReduced.eq_zero _ ⟨7, hu.mul_right_eq_zero.1 hw⟩)
  exact ⟨k x (singular_pow hx hy hz), k y (singular_pow hy hz hx), k z (singular_pow hz hx hy)⟩

/-- At `t = -2` the point `(1 : 1 : 0)` is singular. -/
theorem singular_neg_two : quartic (-2 : R) 1 1 0 = 0 ∧ dq (-2 : R) 1 1 0 = 0
    ∧ dq (-2 : R) 1 0 1 = 0 ∧ dq (-2 : R) 0 1 1 = 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [quartic, dq] <;> ring

/-- At `t = 2` the form is a square: a conic counted twice. -/
theorem quartic_two (x y z : R) : quartic 2 x y z = (x ^ 2 + y ^ 2 + z ^ 2) ^ 2 := by
  simp only [quartic]; ring

/-- At `t = -2` the form is a product of four linear forms. -/
theorem quartic_neg_two (x y z : R) :
    quartic (-2) x y z = -((x + y + z) * (-x + y + z) * (x - y + z) * (x + y - z)) := by
  simp only [quartic]; ring

/-- At `t = -1` the point `(1 : 1 : 1)` is singular. -/
theorem singular_neg_one : quartic (-1 : R) 1 1 1 = 0 ∧ dq (-1 : R) 1 1 1 = 0 := by
  refine ⟨?_, ?_⟩ <;> simp only [quartic, dq] <;> ring

/-- At `t = 2` the point `(1 : i : 0)`, `i² = -1`, is singular. -/
theorem singular_two {i : R} (hi : i ^ 2 = -1) : quartic (2 : R) 1 i 0 = 0 ∧ dq (2 : R) 1 i 0 = 0
    ∧ dq (2 : R) i 0 1 = 0 ∧ dq (2 : R) 0 1 i = 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [quartic, dq]
  · linear_combination (i ^ 2 + 1) * hi
  · linear_combination 4 * hi
  · linear_combination 4 * i * hi
  · ring

end Singular

/-! ## No stable pair of lines -/

section Pair

variable {R : Type*} [CommRing R]

/-- The quarter turn about the third axis. -/
def turn (v : R × R × R) : R × R × R := (-v.2.1, v.1, v.2.2)

/-- The cyclic permutation of the coordinates: a rotation by a third of a full turn. -/
def third (v : R × R × R) : R × R × R := (v.2.2, v.1, v.2.1)

/-- The linear map `h` preserves the pair of lines spanned by `v` and `w`: it fixes both, or it
exchanges them. -/
def StablePair (h : R × R × R → R × R × R) (v w : R × R × R) : Prop :=
  ((∃ l : R, h v = l • v) ∧ ∃ l : R, h w = l • w) ∨ (∃ l : R, h v = l • w) ∧ ∃ l : R, h w = l • v

/-- The square of `h` fixes each line of a stable pair. -/
theorem StablePair.square {h : R × R × R → R × R × R} (hl : ∀ (l : R) u, h (l • u) = l • h u)
    {v w : R × R × R} (H : StablePair h v w) : ∃ l : R, h (h v) = l • v := by
  rcases H with ⟨⟨l, h1⟩, -⟩ | ⟨⟨l, h1⟩, m, h2⟩
  · exact ⟨l * l, by rw [h1, hl, h1, smul_smul]⟩
  · exact ⟨l * m, by rw [h1, hl, h2, smul_smul]⟩

/-- **No stable pair of lines.** If the quarter turn and the cyclic permutation, which generate the
rotation group of the cube, preserve the pair of lines spanned by `v` and `w`, then `2 v = 0`. -/
theorem no_stable_pair {v w : R × R × R} (h1 : StablePair turn v w) (h2 : StablePair third v w) :
    (2 : R) • v = 0 := by
  obtain ⟨l, hl⟩ := h1.square fun l u => by simp [turn]
  obtain ⟨m, hm⟩ := h2.square fun l u => rfl
  obtain ⟨x, y, z⟩ := v
  simp only [turn, third, Prod.smul_mk, Prod.mk.injEq, smul_eq_mul] at hl hm
  obtain ⟨a1, a2, a3⟩ := hl
  obtain ⟨b1, b2, b3⟩ := hm
  have hx : 2 * x = 0 := by linear_combination -a1 + (1 - l) * b3 + m * a3
  have hy : 2 * y = 0 := by
    linear_combination -a2 + (1 - l) * b1 + m * ((1 - l) * b3 + m * a3)
  have hz : 2 * z = 0 := by linear_combination 2 * b2 + m * hy
  simp only [Prod.smul_mk, smul_eq_mul, hx, hy, hz]; rfl

/-- In particular no line is invariant. -/
theorem no_invariant_line {v : R × R × R} (h1 : ∃ l : R, turn v = l • v)
    (h2 : ∃ l : R, third v = l • v) : (2 : R) • v = 0 :=
  no_stable_pair (Or.inl ⟨h1, h1⟩) (Or.inl ⟨h2, h2⟩)

end Pair

section Statement

open MvPolynomial

variable {R : Type*} [CommRing R]

/-- The quarter turn `(x, y, z) ↦ (-y, x, z)` as a substitution. -/
noncomputable def turnForm (f : MvPolynomial (Fin 3) R) : MvPolynomial (Fin 3) R :=
  bind₁ (fun i => if i = 0 then -X 1 else if i = 1 then X 0 else X 2) f

/-- The form `x⁴ + y⁴ + z⁴ + t (x² y² + y² z² + z² x²)`. -/
noncomputable def pencil (t : R) : MvPolynomial (Fin 3) R :=
  X 0 ^ 4 + X 1 ^ 4 + X 2 ^ 4 + C t * (X 0 ^ 2 * X 1 ^ 2 + X 1 ^ 2 * X 2 ^ 2 + X 2 ^ 2 * X 0 ^ 2)

theorem eval_pderiv_pencil (t : R) (v : Fin 3 → R) :
    eval v (pderiv 0 (pencil t)) = dq t (v 0) (v 1) (v 2) ∧
      eval v (pderiv 1 (pencil t)) = dq t (v 1) (v 2) (v 0) ∧
      eval v (pderiv 2 (pencil t)) = dq t (v 2) (v 0) (v 1) := by
  refine ⟨?_, ?_, ?_⟩ <;>
    simp [pencil, dq, pderiv_X, Derivation.leibniz, Derivation.leibniz_pow] <;>
    ring

/-- **The plane quartics with octahedral symmetry.** Part 1: the invariant quartic forms. Part 2:
the partial derivatives of the forms `f_t`, and the three singular curves. Part 3: no line and no
pair of lines is preserved. -/
theorem octahedral_quartic_pencil :
    ((∀ a : R, 2 * a = 0 → a = 0) → ∀ f : MvPolynomial (Fin 3) R, f.IsHomogeneous 4 →
      ((scale ![-1, -1, 1] f = f ∧ scale ![1, -1, -1] f = f ∧ cyc f = f) ↔
        ∃ a b : R, f = C a * (X 0 ^ 4 + X 1 ^ 4 + X 2 ^ 4) +
          C b * (X 0 ^ 2 * X 1 ^ 2 + X 1 ^ 2 * X 2 ^ 2 + X 2 ^ 2 * X 0 ^ 2)) ∧
      (scale ![-1, -1, 1] f = f → scale ![1, -1, -1] f = f → cyc f = f → turnForm f = f)) ∧
    ((∀ (t : R) (v : Fin 3 → R), (∀ i, eval v (pderiv i (pencil t)) = 0) →
        ∀ i, 8 * ((t + 1) * (t + 2) * (t - 2) ^ 2) * v i ^ 7 = 0) ∧
      (IsReduced R → ∀ t : R, IsUnit (2 : R) → IsUnit (t + 1) → IsUnit (t + 2) → IsUnit (t - 2) →
        ∀ v : Fin 3 → R, (∀ i, eval v (pderiv i (pencil t)) = 0) → v = 0) ∧
      (eval (fun _ => (1 : R)) (pencil (-1)) = 0 ∧
        ∀ i, eval (fun _ => (1 : R)) (pderiv i (pencil (-1))) = 0) ∧
      pencil (2 : R) = (X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2) ^ 2 ∧
      pencil (-2 : R) = -((X 0 + X 1 + X 2) * (-X 0 + X 1 + X 2) * (X 0 - X 1 + X 2) *
        (X 0 + X 1 - X 2))) ∧
    ∀ v w : R × R × R, StablePair (fun u => (-u.2.1, u.1, u.2.2)) v w →
      StablePair (fun u => (u.2.2, u.1, u.2.1)) v w → (2 : R) • v = 0 ∧ (2 : R) • w = 0 := by
  have hd : ∀ (t : R) (v : Fin 3 → R), (∀ i, eval v (pderiv i (pencil t)) = 0) →
      dq t (v 0) (v 1) (v 2) = 0 ∧ dq t (v 1) (v 2) (v 0) = 0 ∧ dq t (v 2) (v 0) (v 1) = 0 :=
    fun t v h => by
      obtain ⟨a, b, c⟩ := eval_pderiv_pencil t v
      exact ⟨a ▸ h 0, b ▸ h 1, c ▸ h 2⟩
  have inv : ∀ (a b : R) (f : MvPolynomial (Fin 3) R), f = C a * (X 0 ^ 4 + X 1 ^ 4 + X 2 ^ 4) +
      C b * (X 0 ^ 2 * X 1 ^ 2 + X 1 ^ 2 * X 2 ^ 2 + X 2 ^ 2 * X 0 ^ 2) →
      (scale ![-1, -1, 1] f = f ∧ scale ![1, -1, -1] f = f ∧ cyc f = f) ∧ turnForm f = f := by
    rintro a b f rfl
    refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
    · simp only [scale, map_add, map_mul, map_pow, bind₁_X_right, bind₁_C_right]
      simp; ring
    · simp only [scale, map_add, map_mul, map_pow, bind₁_X_right, bind₁_C_right]
      simp; ring
    · simp only [cyc, map_add, map_mul, map_pow, rename_X, rename_C]
      rw [show finRotate 3 0 = 1 from by decide, show finRotate 3 1 = 2 from by decide,
        show finRotate 3 2 = 0 from by decide]
      ring
    · simp only [turnForm, map_add, map_mul, map_pow, bind₁_X_right, bind₁_C_right]
      simp; ring
  refine ⟨fun h2 f hf => ?_, ⟨fun t v h i => ?_, fun _ t h2 h1 hp hm v h => ?_, ⟨?_, fun i => ?_⟩,
    ?_, ?_⟩, fun v w h1 h2 => ⟨no_stable_pair h1 h2, no_stable_pair (w := v) ?_ ?_⟩⟩
  · have form : scale ![-1, -1, 1] f = f → scale ![1, -1, -1] f = f → cyc f = f →
        ∃ a b : R, f = C a * (X 0 ^ 4 + X 1 ^ 4 + X 2 ^ 4) +
          C b * (X 0 ^ 2 * X 1 ^ 2 + X 1 ^ 2 * X 2 ^ 2 + X 2 ^ 2 * X 0 ^ 2) := fun a b c =>
      ⟨_, _, by rw [← fermat_eq, ← squares_eq]; exact invariant_quartic h2 hf a b c⟩
    refine ⟨⟨fun ⟨a, b, c⟩ => form a b c, ?_⟩, fun a b c => ?_⟩
    · rintro ⟨a, b, rfl⟩; exact (inv a b _ rfl).1
    · obtain ⟨r, t, h⟩ := form a b c; exact (inv r t f h).2
  · obtain ⟨a, b, c⟩ := hd t v h
    fin_cases i
    · exact singular_pow a b c
    · exact singular_pow b c a
    · exact singular_pow c a b
  · obtain ⟨a, b, c⟩ := hd t v h
    obtain ⟨x, y, z⟩ := smooth_of_isUnit h2 h1 hp hm a b c
    funext i; fin_cases i <;> assumption
  · simp [pencil]; ring
  · obtain ⟨a, b, c⟩ := eval_pderiv_pencil (-1 : R) fun _ => 1
    fin_cases i
    · exact a.trans singular_neg_one.2
    · exact b.trans singular_neg_one.2
    · exact c.trans singular_neg_one.2
  · rw [pencil, show (C (2 : R) : MvPolynomial (Fin 3) R) = 2 from map_ofNat C 2]; ring
  · rw [pencil, map_neg, show (C (2 : R) : MvPolynomial (Fin 3) R) = 2 from map_ofNat C 2]; ring
  · rcases h1 with ⟨a, b⟩ | ⟨a, b⟩
    exacts [.inl ⟨b, a⟩, .inr ⟨b, a⟩]
  · rcases h2 with ⟨a, b⟩ | ⟨a, b⟩
    exacts [.inl ⟨b, a⟩, .inr ⟨b, a⟩]

end Statement

end QOU.EightfoldWay.OctahedralQuartics
