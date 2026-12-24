/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.Pentagon

/-!
# Pentagon and orthogonality of the Racah sums, over every commutative ring

The identities of `MathlibExt.QuantumSixJ.Pentagon` are carried to the division-free Racah sum
`racahSum` of `MathlibExt.QuantumSixJ.Racah`, with natural colours.

## Main definitions

* `faceNum δ M a b c`: the weight of a face times `[M + 1]!`; no division.
* `faceInv δ a b c`: the weight of a face, `(-1) ^ s [m]! [n]! [p]! / [s + 1]!`.

## Main results

* `racah_pentagon_cleared`: the pentagon identity in every commutative ring and for every `δ`,
  multiplied by `[M + 1]! ^ 3`.
* `racah_pentagon`: the pentagon identity when the quantum integers that occur are invertible.
* `racah_orthogonality_cleared`, `racah_orthogonality`: the same for orthogonality.
* `quantum_sixJ_identities`: the four statements together.
* `racah_pentagon_root`, `racah_orthogonality_root`, `quantum_sixJ_identities_root`: both
  identities where `[r] = 0` and `[1], …, [r - 1]` are units, with sums over the colours `≤ r - 2`.
* `qInt_root`: for `δ = q + q⁻¹` this is the case that `q ^ 2` is a primitive `r`-th root of unity.
* `qInt_golden`: the case `r = 5` over `ℤ[φ]`.

The cleared identities are identities between polynomials in `δ` with integer coefficients, so it
is enough to prove them in the field of fractions of `ℤ[X]`, where every quantum integer is
invertible.

## References

* [kauffmanlins1994] L. H. Kauffman, S. L. Lins, *Temperley–Lieb Recoupling Theory and Invariants
  of 3-Manifolds*, Annals of Mathematics Studies 134, Princeton 1994, Ch. 7 and 9.
* [kirillovreshetikhin1989] A. N. Kirillov, N. Yu. Reshetikhin, *Representations of the algebra
  `U_q(sl(2))`, `q`-orthogonal polynomials and invariants of links*, 1989, §5.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSixJ

open Finset Polynomial

variable {R : Type*} [CommRing R]

/-- The weight of a face, times `[M + 1]!`, without division. -/
def faceNum (δ : R) (M a b c : ℕ) : R :=
  (-1) ^ ((a + b + c) / 2) *
    (qFact δ ((a + b - c) / 2) * qFact δ ((b + c - a) / 2) * qFact δ ((a + c - b) / 2)) *
    ∏ i ∈ Ico ((a + b + c) / 2 + 1) (M + 1), qInt δ (i + 1)

/-- **The weight of a face**: `(-1) ^ s [m]! [n]! [p]! / [s + 1]!`, where `s` is half the
perimeter and `m, n, p` are the strand counts.  It is the inverse of the theta network. -/
noncomputable def faceInv (δ : R) (a b c : ℕ) : R :=
  (-1) ^ ((a + b + c) / 2) *
    (qFact δ ((a + b - c) / 2) * qFact δ ((b + c - a) / 2) * qFact δ ((a + c - b) / 2)) *
    Ring.inverse (qFact δ ((a + b + c) / 2 + 1))

theorem faceNum_eq (δ : R) {M a b c : ℕ} (hM : (a + b + c) / 2 ≤ M)
    (h : IsUnit (qFact δ ((a + b + c) / 2 + 1))) :
    faceNum δ M a b c = qFact δ (M + 1) * faceInv δ a b c := by
  have e : qFact δ (M + 1) = qFact δ ((a + b + c) / 2 + 1)
      * ∏ i ∈ Ico ((a + b + c) / 2 + 1) (M + 1), qInt δ (i + 1) := by
    unfold qFact
    rw [prod_range_mul_prod_Ico _ (by omega)]
  have e2 := Ring.mul_inverse_cancel _ h
  rw [faceNum, faceInv, e]
  linear_combination -((-1) ^ ((a + b + c) / 2) * (qFact δ ((a + b - c) / 2)
    * qFact δ ((b + c - a) / 2) * qFact δ ((a + c - b) / 2))
    * ∏ i ∈ Ico ((a + b + c) / 2 + 1) (M + 1), qInt δ (i + 1)) * e2

theorem map_faceNum {S : Type*} [CommRing S] (f : R →+* S) (δ : R) (M a b c : ℕ) :
    f (faceNum δ M a b c) = faceNum (f δ) M a b c := by
  simp [faceNum, map_qFact, map_qInt, map_prod]

theorem faceInv_eq_tri {δ : R} {a b c : ℕ} (h : Face a b c) : faceInv δ a b c = tri δ a b c := by
  unfold Face at h
  have e : ((a : ℤ) + b + c) / 2 + 1 = (((a + b + c) / 2 + 1 : ℕ) : ℤ) := by omega
  rw [faceInv, tri, rFact, if_pos (by omega), e, Int.toNat_natCast]
  simp only [zFact]
  rw [show (((a : ℤ) + b + c) / 2).toNat = (a + b + c) / 2 by omega,
    show (((a : ℤ) + b - c) / 2).toNat = (a + b - c) / 2 by omega,
    show (((b : ℤ) + c - a) / 2).toNat = (b + c - a) / 2 by omega,
    show (((a : ℤ) + c - b) / 2).toNat = (a + c - b) / 2 by omega]

/-- A term of the pentagon sum at natural colours. -/
theorem pentTerm_natCast (δ : R) (c01 c02 c03 c04 c12 c14 c23 c24 c34 x : ℕ) :
    pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 c34 x =
      loopVal δ x * (faceInv δ c01 c03 x * faceInv δ c12 x c23 * faceInv δ x c14 c34) *
        (tetra δ c01 c02 c03 c12 x c23 * tetra δ c01 c03 c04 x c14 c34 *
          tetra δ c12 x c14 c23 c24 c34) := by
  rw [pentTerm, tetZ_natCast, tetZ_natCast, tetZ_natCast, loopVal_eq_loopZ]
  by_cases h1 : Faces c01 c02 c03 c12 x c23
  · by_cases h2 : Faces c01 c03 c04 x c14 c34
    · rw [faceInv_eq_tri h1.2.1, faceInv_eq_tri h1.2.2.2, faceInv_eq_tri h2.2.2.2]
    · rw [show tetra δ c01 c03 c04 x c14 c34 = 0 from if_neg h2]; ring
  · rw [show tetra δ c01 c02 c03 c12 x c23 = 0 from if_neg h1]; ring

/-- The other side of the pentagon at natural colours. -/
theorem pentPair_natCast (δ : R) (c01 c02 c03 c04 c12 c14 c23 c24 c34 : ℕ) :
    pentPair δ c01 c02 c03 c04 c12 c14 c23 c24 c34 =
      faceInv δ c02 c04 c24 *
        (tetra δ c01 c02 c04 c12 c14 c24 * tetra δ c02 c03 c04 c23 c24 c34) := by
  rw [pentPair, tetZ_natCast, tetZ_natCast]
  by_cases h : Faces c01 c02 c04 c12 c14 c24
  · rw [faceInv_eq_tri h.2.2.1]
  · rw [show tetra δ c01 c02 c04 c12 c14 c24 = 0 from if_neg h]; ring

/-- A term of the orthogonality sum at natural colours. -/
theorem orthTerm_natCast (δ : R) (a b c d j j' x : ℕ) :
    loopZ δ x * (tri δ a d x * tri δ b x c) * (tetZ δ a j d b x c * tetZ δ a j' d b x c) =
      loopVal δ x * (faceInv δ a d x * faceInv δ b x c) *
        (tetra δ a j d b x c * tetra δ a j' d b x c) := by
  rw [tetZ_natCast, tetZ_natCast, loopVal_eq_loopZ]
  by_cases h : Faces a j d b x c
  · rw [faceInv_eq_tri h.2.1, faceInv_eq_tri h.2.2.2]
  · rw [show tetra δ a j d b x c = 0 from if_neg h]; ring

/-! ## The pentagon identity -/

/-- One term of the pentagon sum, cleared: the three tetrahedra around the edge `13`. -/
def pentTermNum (δ : R) (M c01 c02 c03 c04 c12 c14 c23 c24 c34 x : ℕ) : R :=
  loopVal δ x * (faceNum δ M c01 c03 x * faceNum δ M c12 x c23 * faceNum δ M x c14 c34) *
    (tetra δ c01 c02 c03 c12 x c23 * tetra δ c01 c03 c04 x c14 c34 *
      tetra δ c12 x c14 c23 c24 c34)

/-- **The pentagon identity in every commutative ring**, multiplied by `[M + 1]! ^ 3`.  Here `δ`
is any element, and `M` bounds the half perimeters of the faces that occur. -/
theorem racah_pentagon_cleared (δ : R) {M c01 c02 c03 c04 c12 c14 c23 c24 c34 N : ℕ}
    (hN : c01 + c03 < N) (h1 : c01 + c03 ≤ M) (h2 : c12 + c23 ≤ M) (h3 : c14 + c34 ≤ M)
    (h4 : c02 + c04 ≤ M) :
    ∑ x ∈ range N, pentTermNum δ M c01 c02 c03 c04 c12 c14 c23 c24 c34 x =
      qFact δ (M + 1) ^ 2 * (faceNum δ M c02 c04 c24 *
        (tetra δ c01 c02 c04 c12 c14 c24 * tetra δ c02 c03 c04 c23 c24 c34)) := by
  -- it is enough to prove it for `δ = X` in the field of fractions of `ℤ[X]`
  suffices key : ∀ {K : Type} [CommRing K] {d : K}, (∀ n : ℕ, IsUnit (qInt d (n + 1))) →
      ∑ x ∈ range N, pentTermNum d M c01 c02 c03 c04 c12 c14 c23 c24 c34 x =
        qFact d (M + 1) ^ 2 * (faceNum d M c02 c04 c24 *
          (tetra d c01 c02 c04 c12 c14 c24 * tetra d c02 c03 c04 c23 c24 c34)) by
    have h := eq_of_universal δ
      (p := ∑ x ∈ range N, pentTermNum X M c01 c02 c03 c04 c12 c14 c23 c24 c34 x)
      (q := qFact X (M + 1) ^ 2 * (faceNum X M c02 c04 c24 *
        (tetra X c01 c02 c04 c12 c14 c24 * tetra X c02 c03 c04 c23 c24 c34)))
      (by simpa only [pentTermNum, map_sum, map_mul, map_pow, map_loopVal, map_faceNum, map_tetra,
        map_qFact] using key isUnit_qInt_universal)
    simpa only [pentTermNum, map_sum, map_mul, map_pow, map_loopVal, map_faceNum, map_tetra,
      map_qFact, specialize_X] using h
  intro K _ d hu
  have hf : ∀ {a b c : ℕ}, (a + b + c) / 2 ≤ M →
      faceNum d M a b c = qFact d (M + 1) * faceInv d a b c := fun h =>
    faceNum_eq d h (isUnit_qFact' hu _)
  have h := pentagon (r := 0) (fun n _ => hu n) (qInt_zero d) c34 (c01 := c01) (c02 := c02)
    (c03 := c03) (c04 := c04) (c12 := c12) (c14 := c14) (c23 := c23) (c24 := c24) (by omega)
    (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
    (N := N) (by omega)
  rw [pentPair_natCast, sum_congr rfl fun x _ => pentTerm_natCast d ..] at h
  have e1 : ∀ x ∈ range N, pentTermNum d M c01 c02 c03 c04 c12 c14 c23 c24 c34 x
      = qFact d (M + 1) ^ 3 *
        (loopVal d x * (faceInv d c01 c03 x * faceInv d c12 x c23 * faceInv d x c14 c34) *
          (tetra d c01 c02 c03 c12 x c23 * tetra d c01 c03 c04 x c14 c34 *
            tetra d c12 x c14 c23 c24 c34)) := by
    intro x _
    rw [pentTermNum]
    by_cases k1 : Faces c01 c02 c03 c12 x c23
    · by_cases k2 : Faces c01 c03 c04 x c14 c34
      · unfold Faces Face at k1 k2
        rw [hf (a := c01) (by omega), hf (a := c12) (by omega), hf (a := x) (by omega)]
        ring
      · rw [show tetra d c01 c03 c04 x c14 c34 = 0 from if_neg k2]; ring
    · rw [show tetra d c01 c02 c03 c12 x c23 = 0 from if_neg k1]; ring
  rw [sum_congr rfl e1, ← mul_sum, h]
  by_cases k : Faces c01 c02 c04 c12 c14 c24
  · unfold Faces Face at k
    rw [hf (a := c02) (by omega)]; ring
  · rw [show tetra d c01 c02 c04 c12 c14 c24 = 0 from if_neg k]; ring

/-- **The pentagon (Biedenharn–Elliott) identity for quantum `6j` symbols**, over any commutative
ring in which `[1], …, [M + 1]` are invertible.  Five points carry ten colours; the sum is over the
colour `x` of the edge `13`. -/
theorem racah_pentagon (δ : R) {M c01 c02 c03 c04 c12 c14 c23 c24 c34 N : ℕ}
    (hu : ∀ n ≤ M, IsUnit (qInt δ (n + 1)))
    (hN : c01 + c03 < N) (h1 : c01 + c03 ≤ M) (h2 : c12 + c23 ≤ M) (h3 : c14 + c34 ≤ M)
    (h4 : c02 + c04 ≤ M) :
    ∑ x ∈ range N,
        loopVal δ x * (faceInv δ c01 c03 x * faceInv δ c12 x c23 * faceInv δ x c14 c34) *
          (tetra δ c01 c02 c03 c12 x c23 * tetra δ c01 c03 c04 x c14 c34 *
            tetra δ c12 x c14 c23 c24 c34) =
      faceInv δ c02 c04 c24 *
        (tetra δ c01 c02 c04 c12 c14 c24 * tetra δ c02 c03 c04 c23 c24 c34) := by
  have hq : ∀ m ≤ M + 1, IsUnit (qFact δ m) := fun m hm => isUnit_qFact δ m fun i hi hi' => by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hi
    exact hu j (by omega)
  have hf : ∀ {a b c : ℕ}, (a + b + c) / 2 ≤ M →
      faceNum δ M a b c = qFact δ (M + 1) * faceInv δ a b c := fun h =>
    faceNum_eq δ h (hq _ (by omega))
  refine ((hq (M + 1) le_rfl).pow 3).mul_left_cancel ?_
  have h := racah_pentagon_cleared δ (c24 := c24) hN h1 h2 h3 h4
  rw [mul_sum]
  refine Eq.trans (sum_congr rfl fun x _ => ?_) (h.trans ?_)
  · rw [pentTermNum]
    by_cases hx : Face c01 c03 x ∧ Face c12 x c23 ∧ Face x c14 c34
    · unfold Face at hx
      rw [hf (a := c01) (by omega), hf (a := c12) (by omega), hf (a := x) (by omega)]
      ring
    · have : tetra δ c01 c02 c03 c12 x c23 = 0 ∨ tetra δ c01 c03 c04 x c14 c34 = 0 := by
        unfold tetra Faces
        by_cases k : Face c01 c03 x ∧ Face c12 x c23
        · right; exact if_neg (by tauto)
        · left; exact if_neg (by tauto)
      rcases this with k | k <;> rw [k] <;> ring
  · by_cases hc : Face c02 c04 c24
    · unfold Face at hc
      rw [hf (a := c02) (by omega)]; ring
    · have : tetra δ c01 c02 c04 c12 c14 c24 = 0 := by
        unfold tetra Faces; exact if_neg (by tauto)
      rw [this]; ring

/-! ## Orthogonality -/

/-- **Orthogonality in every commutative ring**, multiplied by `[M + 1]! ^ 4`. -/
theorem racah_orthogonality_cleared (δ : R) {M a b c d j j' N : ℕ} (h1 : Face a j b)
    (h2 : Face j d c) (hN : a + d < N) (ha : a + d ≤ M) (hb : b + c ≤ M)
    (hab : a + b ≤ M) (hdc : d + c ≤ M) :
    loopVal δ j * faceNum δ M a j b * faceNum δ M j d c *
      ∑ x ∈ range N, loopVal δ x * (faceNum δ M a d x * faceNum δ M b x c) *
        (tetra δ a j d b x c * tetra δ a j' d b x c) =
      if j = j' then qFact δ (M + 1) ^ 4 else 0 := by
  suffices key : ∀ {K : Type} [CommRing K] {t : K}, (∀ n : ℕ, IsUnit (qInt t (n + 1))) →
      loopVal t j * faceNum t M a j b * faceNum t M j d c *
        ∑ x ∈ range N, loopVal t x * (faceNum t M a d x * faceNum t M b x c) *
          (tetra t a j d b x c * tetra t a j' d b x c) =
        if j = j' then qFact t (M + 1) ^ 4 else 0 by
    have h := eq_of_universal δ
      (p := loopVal X j * faceNum X M a j b * faceNum X M j d c *
        ∑ x ∈ range N, loopVal X x * (faceNum X M a d x * faceNum X M b x c) *
          (tetra X a j d b x c * tetra X a j' d b x c))
      (q := if j = j' then qFact X (M + 1) ^ 4 else 0)
      (by simpa only [map_sum, map_mul, map_pow, map_loopVal, map_faceNum, map_tetra,
        map_qFact, apply_ite, map_zero] using key isUnit_qInt_universal)
    simpa only [map_sum, map_mul, map_pow, map_loopVal, map_faceNum, map_tetra,
      map_qFact, specialize_X, apply_ite, map_zero] using h
  intro K _ t hu
  have hf : ∀ {a b c : ℕ}, (a + b + c) / 2 ≤ M →
      faceNum t M a b c = qFact t (M + 1) * faceInv t a b c := fun h =>
    faceNum_eq t h (isUnit_qFact' hu _)
  have k1 := h1
  have k2 := h2
  unfold Face at k1 k2
  have h := orthogonality (r := 0) (fun n _ => hu n) (qInt_zero t) (a := a) (b := b) (d := d)
    (j := j) (j' := j') (c := c) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
    (by omega) (by omega) (N := N) (by omega)
  simp only [Nat.cast_inj] at h
  rw [sum_congr rfl fun x _ => orthTerm_natCast t .., ← faceInv_eq_tri h1, ← faceInv_eq_tri h2,
    ← loopVal_eq_loopZ] at h
  have e1 : ∀ x ∈ range N, loopVal t x * (faceNum t M a d x * faceNum t M b x c) *
        (tetra t a j d b x c * tetra t a j' d b x c)
      = qFact t (M + 1) ^ 2 * (loopVal t x * (faceInv t a d x * faceInv t b x c) *
        (tetra t a j d b x c * tetra t a j' d b x c)) := by
    intro x _
    by_cases hx : Faces a j d b x c
    · unfold Faces Face at hx
      rw [hf (a := a) (by omega), hf (a := b) (by omega)]; ring
    · rw [show tetra t a j d b x c = 0 from if_neg hx]; ring
  rw [sum_congr rfl e1, ← mul_sum, hf (a := a) (by omega), hf (a := j) (by omega)]
  calc _ = qFact t (M + 1) ^ 4 * (loopVal t j * faceInv t a j b * faceInv t j d c *
        ∑ x ∈ range N, loopVal t x * (faceInv t a d x * faceInv t b x c) *
          (tetra t a j d b x c * tetra t a j' d b x c)) := by ring
    _ = _ := by rw [h, mul_ite, mul_one, mul_zero]

/-- **Orthogonality of the quantum `6j` symbols**, over any commutative ring in which
`[1], …, [M + 1]` are invertible.  The two tetrahedra share the edge of colour `x` and the
quadrilateral `a, b, c, d`; their opposite edges have the colours `j` and `j'`. -/
theorem racah_orthogonality (δ : R) {M a b c d j j' N : ℕ}
    (hu : ∀ n ≤ M, IsUnit (qInt δ (n + 1))) (h1 : Face a j b) (h2 : Face j d c)
    (hN : a + d < N) (ha : a + d ≤ M) (hb : b + c ≤ M) (hab : a + b ≤ M) (hdc : d + c ≤ M) :
    loopVal δ j * faceInv δ a j b * faceInv δ j d c *
      ∑ x ∈ range N, loopVal δ x * (faceInv δ a d x * faceInv δ b x c) *
        (tetra δ a j d b x c * tetra δ a j' d b x c) = if j = j' then 1 else 0 := by
  have hq : ∀ m ≤ M + 1, IsUnit (qFact δ m) := fun m hm => isUnit_qFact δ m fun i hi hi' => by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hi
    exact hu j (by omega)
  have hf : ∀ {a b c : ℕ}, (a + b + c) / 2 ≤ M →
      faceNum δ M a b c = qFact δ (M + 1) * faceInv δ a b c := fun h =>
    faceNum_eq δ h (hq _ (by omega))
  have h := racah_orthogonality_cleared δ (j' := j') h1 h2 hN ha hb hab hdc
  have e1 : ∀ x ∈ range N, loopVal δ x * (faceNum δ M a d x * faceNum δ M b x c) *
        (tetra δ a j d b x c * tetra δ a j' d b x c)
      = qFact δ (M + 1) ^ 2 * (loopVal δ x * (faceInv δ a d x * faceInv δ b x c) *
        (tetra δ a j d b x c * tetra δ a j' d b x c)) := by
    intro x _
    by_cases hx : Face a d x ∧ Face b x c
    · unfold Face at hx
      rw [hf (a := a) (by omega), hf (a := b) (by omega)]; ring
    · have : tetra δ a j d b x c = 0 := by unfold tetra Faces; exact if_neg (by tauto)
      rw [this]; ring
  unfold Face at h1 h2
  rw [sum_congr rfl e1, ← mul_sum, hf (a := a) (by omega), hf (a := j) (by omega)] at h
  refine ((hq (M + 1) le_rfl).pow 4).mul_left_cancel ?_
  rw [mul_ite, mul_one, mul_zero, ← h]
  ring

/-- **The identities of the quantum `6j` symbols**: the pentagon identity and orthogonality, over
any commutative ring in which `[1], …, [M + 1]` are invertible, and both of them without
denominators over every commutative ring. -/
theorem quantum_sixJ_identities (δ : R) (M : ℕ) :
    ((∀ n ≤ M, IsUnit (qInt δ (n + 1))) →
      (∀ {c01 c02 c03 c04 c12 c14 c23 c24 c34 N : ℕ}, c01 + c03 < N → c01 + c03 ≤ M →
        c12 + c23 ≤ M → c14 + c34 ≤ M → c02 + c04 ≤ M →
        ∑ x ∈ range N,
          loopVal δ x * (faceInv δ c01 c03 x * faceInv δ c12 x c23 * faceInv δ x c14 c34) *
            (tetra δ c01 c02 c03 c12 x c23 * tetra δ c01 c03 c04 x c14 c34 *
              tetra δ c12 x c14 c23 c24 c34) =
          faceInv δ c02 c04 c24 *
            (tetra δ c01 c02 c04 c12 c14 c24 * tetra δ c02 c03 c04 c23 c24 c34)) ∧
      (∀ {a b c d j j' N : ℕ}, Face a j b → Face j d c → a + d < N → a + d ≤ M → b + c ≤ M →
        a + b ≤ M → d + c ≤ M →
        loopVal δ j * faceInv δ a j b * faceInv δ j d c *
          ∑ x ∈ range N, loopVal δ x * (faceInv δ a d x * faceInv δ b x c) *
            (tetra δ a j d b x c * tetra δ a j' d b x c) = if j = j' then 1 else 0)) ∧
    (∀ {c01 c02 c03 c04 c12 c14 c23 c24 c34 N : ℕ}, c01 + c03 < N → c01 + c03 ≤ M →
      c12 + c23 ≤ M → c14 + c34 ≤ M → c02 + c04 ≤ M →
      ∑ x ∈ range N, pentTermNum δ M c01 c02 c03 c04 c12 c14 c23 c24 c34 x =
        qFact δ (M + 1) ^ 2 * (faceNum δ M c02 c04 c24 *
          (tetra δ c01 c02 c04 c12 c14 c24 * tetra δ c02 c03 c04 c23 c24 c34))) ∧
    (∀ {a b c d j j' N : ℕ}, Face a j b → Face j d c → a + d < N → a + d ≤ M → b + c ≤ M →
      a + b ≤ M → d + c ≤ M →
      loopVal δ j * faceNum δ M a j b * faceNum δ M j d c *
        ∑ x ∈ range N, loopVal δ x * (faceNum δ M a d x * faceNum δ M b x c) *
          (tetra δ a j d b x c * tetra δ a j' d b x c) =
        if j = j' then qFact δ (M + 1) ^ 4 else 0) :=
  ⟨fun hu => ⟨racah_pentagon δ hu, racah_orthogonality δ hu⟩, racah_pentagon_cleared δ,
    racah_orthogonality_cleared δ⟩

/-! ## At a root of unity -/

section
variable {δ : R} {r : ℕ}

/-- **The pentagon identity at a root of unity.**  Let `[r] = 0`, and let `[1], …, [r - 1]` be
units.  If the nine colours are at most `r - 2`, the pentagon identity holds with the sum over the
colours `x ≤ r - 2`. -/
theorem racah_pentagon_root (hr : qInt δ r = 0) (hu : ∀ n, n + 1 < r → IsUnit (qInt δ (n + 1)))
    {c01 c02 c03 c04 c12 c14 c23 c24 c34 : ℕ} (h01 : c01 + 2 ≤ r) (h02 : c02 + 2 ≤ r)
    (h03 : c03 + 2 ≤ r) (h04 : c04 + 2 ≤ r) (h12 : c12 + 2 ≤ r) (h14 : c14 + 2 ≤ r)
    (h23 : c23 + 2 ≤ r) (h24 : c24 + 2 ≤ r) (h34 : c34 + 2 ≤ r) :
    ∑ x ∈ range (r - 1),
        loopVal δ x * (faceInv δ c01 c03 x * faceInv δ c12 x c23 * faceInv δ x c14 c34) *
          (tetra δ c01 c02 c03 c12 x c23 * tetra δ c01 c03 c04 x c14 c34 *
            tetra δ c12 x c14 c23 c24 c34) =
      faceInv δ c02 c04 c24 *
        (tetra δ c01 c02 c04 c12 c14 c24 * tetra δ c02 c03 c04 c23 c24 c34) := by
  have h := pentagon (r := r) (fun n hn => hu n (by omega)) hr c34 (c01 := c01) (c02 := c02)
    (c03 := c03) (c04 := c04) (c12 := c12) (c14 := c14) (c23 := c23) (c24 := c24) (by omega)
    (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
    (N := r - 1) (by omega)
  rwa [pentPair_natCast, sum_congr rfl fun x _ => pentTerm_natCast δ ..] at h

/-- **Orthogonality at a root of unity.**  Let `[r] = 0`, and let `[1], …, [r - 1]` be units.  The
colours are at most `r - 2`, the faces `(a, j, b)` and `(j, d, c)` have half perimeter at most
`r - 2`, and the sum is over the colours `x ≤ r - 2`. -/
theorem racah_orthogonality_root (hr : qInt δ r = 0)
    (hu : ∀ n, n + 1 < r → IsUnit (qInt δ (n + 1))) {a b c d j j' : ℕ} (ha : a + 2 ≤ r)
    (hb : b + 2 ≤ r) (hc : c + 2 ≤ r) (hd : d + 2 ≤ r) (hj : j + 2 ≤ r) (hj' : j' + 2 ≤ r)
    (h1 : Face a j b) (h2 : Face j d c) (h1' : a + j + b + 4 ≤ 2 * r)
    (h2' : j + d + c + 4 ≤ 2 * r) :
    loopVal δ j * faceInv δ a j b * faceInv δ j d c *
      ∑ x ∈ range (r - 1), loopVal δ x * (faceInv δ a d x * faceInv δ b x c) *
        (tetra δ a j d b x c * tetra δ a j' d b x c) = if j = j' then 1 else 0 := by
  have k1 := h1
  have k2 := h2
  unfold Face at k1 k2
  have h := orthogonality (r := r) (fun n hn => hu n (by omega)) hr (a := a) (b := b) (d := d)
    (j := j) (j' := j') (c := c) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
    ⟨by omega, by omega⟩ ⟨by omega, by omega⟩ (N := r - 1) (by omega)
  simp only [Nat.cast_inj] at h
  rwa [sum_congr rfl fun x _ => orthTerm_natCast δ .., ← faceInv_eq_tri h1, ← faceInv_eq_tri h2,
    ← loopVal_eq_loopZ] at h

/-- A bad face has weight zero, and a tetrahedron with a bad face has value zero.  So the sums
above are over the colours `x` for which all faces are good. -/
theorem tetra_eq_zero_root (hr : qInt δ r = 0) (hu : ∀ n, n + 1 < r → IsUnit (qInt δ (n + 1)))
    {c01 c02 c03 c12 c13 c23 : ℕ} (h01 : c01 + 2 ≤ r) (h02 : c02 + 2 ≤ r) (h03 : c03 + 2 ≤ r)
    (h12 : c12 + 2 ≤ r) (h13 : c13 + 2 ≤ r) (h23 : c23 + 2 ≤ r)
    (h : 2 * r < c01 + c02 + c12 + 4 ∨ 2 * r < c01 + c03 + c13 + 4 ∨ 2 * r < c02 + c03 + c23 + 4 ∨
      2 * r < c12 + c13 + c23 + 4) : tetra δ c01 c02 c03 c12 c13 c23 = 0 := by
  rw [← tetZ_natCast]
  refine tetZ_eq_zero (r := r) (fun n hn => hu n (by omega)) hr (by omega) (by omega) (by omega)
    (by omega) (by omega) (by omega) ?_
  rintro ⟨⟨-, k1⟩, ⟨-, k2⟩, ⟨-, k3⟩, ⟨-, k4⟩⟩
  omega

/-- For `δ = q + q⁻¹` the hypotheses on the quantum integers say that `q ^ (2 r) = 1` and that
`q ^ (2 n) - 1` is a unit for `0 < n < r`; in a field, that `q ^ 2` is a primitive `r`-th root of
unity. -/
theorem qInt_root (hr : 2 ≤ r) {q q' : R} (hq : q * q' = 1) (h : q ^ (2 * r) = 1)
    (hu : ∀ n, 0 < n → n < r → IsUnit (q ^ (2 * n) - 1)) :
    qInt (q + q') r = 0 ∧ ∀ n, n + 1 < r → IsUnit (qInt (q + q') (n + 1)) := by
  have key : ∀ n, q ^ n * ((q - q') * qInt (q + q') n) = q ^ (2 * n) - 1 := by
    intro n
    have e : q ^ n * q' ^ n = 1 := by rw [← mul_pow, hq, one_pow]
    rw [sub_mul_qInt q q' hq n, mul_sub, e]; ring
  have k1 : IsUnit (q * (q - q')) := by
    have := key 1
    rw [qInt_one, pow_one, mul_one] at this
    rw [this]; exact hu 1 one_pos (by omega)
  have kd : IsUnit (q - q') := isUnit_of_mul_isUnit_right k1
  have kq : IsUnit q := isUnit_of_mul_isUnit_left k1
  constructor
  · have := key r
    rw [h, sub_self] at this
    exact kd.mul_right_eq_zero.1 ((kq.pow r).mul_right_eq_zero.1 this)
  · intro n hn
    have := hu (n + 1) n.succ_pos hn
    rw [← key] at this
    exact isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_right this)

/-- The case `r = 5`: if `δ ^ 2 = δ + 1`, then `[5] = 0`, and `[1], …, [4]` are the units
`1, δ, δ, 1`.  So over `ℤ[φ]`, with the golden ratio `φ`, both identities hold without any
denominator. -/
theorem qInt_golden {δ : R} (h : δ ^ 2 = δ + 1) :
    qInt δ 5 = 0 ∧ ∀ n, n + 1 < 5 → IsUnit (qInt δ (n + 1)) := by
  have e3 : qInt δ 3 = δ := by rw [qInt_three, h]; ring
  have e4 : qInt δ 4 = 1 := by rw [qInt_four]; linear_combination (δ + 1) * h
  have hu : IsUnit δ := isUnit_iff_exists_inv.2 ⟨δ - 1, by linear_combination h⟩
  refine ⟨by rw [qInt_add_two, e4, e3]; ring, fun n hn => ?_⟩
  match n, hn with
  | 0, _ => simp
  | 1, _ => simpa using hu
  | 2, _ => rwa [e3]
  | 3, _ => rw [e4]; exact isUnit_one

end

/-- **The identities of the quantum `6j` symbols at a root of unity**: the pentagon identity and
orthogonality, with all sums over the colours `x ≤ r - 2`, over every commutative ring with
`[r] = 0` in which `[1], …, [r - 1]` are units. -/
theorem quantum_sixJ_identities_root (δ : R) {r : ℕ} (hr : qInt δ r = 0)
    (hu : ∀ n, n + 1 < r → IsUnit (qInt δ (n + 1))) :
    (∀ {c01 c02 c03 c04 c12 c14 c23 c24 c34 : ℕ}, c01 + 2 ≤ r → c02 + 2 ≤ r → c03 + 2 ≤ r →
      c04 + 2 ≤ r → c12 + 2 ≤ r → c14 + 2 ≤ r → c23 + 2 ≤ r → c24 + 2 ≤ r → c34 + 2 ≤ r →
      ∑ x ∈ range (r - 1),
          loopVal δ x * (faceInv δ c01 c03 x * faceInv δ c12 x c23 * faceInv δ x c14 c34) *
            (tetra δ c01 c02 c03 c12 x c23 * tetra δ c01 c03 c04 x c14 c34 *
              tetra δ c12 x c14 c23 c24 c34) =
        faceInv δ c02 c04 c24 *
          (tetra δ c01 c02 c04 c12 c14 c24 * tetra δ c02 c03 c04 c23 c24 c34)) ∧
    (∀ {a b c d j j' : ℕ}, a + 2 ≤ r → b + 2 ≤ r → c + 2 ≤ r → d + 2 ≤ r → j + 2 ≤ r →
      j' + 2 ≤ r → Face a j b → Face j d c → a + j + b + 4 ≤ 2 * r → j + d + c + 4 ≤ 2 * r →
      loopVal δ j * faceInv δ a j b * faceInv δ j d c *
        ∑ x ∈ range (r - 1), loopVal δ x * (faceInv δ a d x * faceInv δ b x c) *
          (tetra δ a j d b x c * tetra δ a j' d b x c) = if j = j' then 1 else 0) :=
  ⟨racah_pentagon_root hr hu, racah_orthogonality_root hr hu⟩

end MathlibExt.QuantumSixJ
