/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.Pentagon
import MathlibExt.QuantumSixJ.Racah
import Mathlib.RingTheory.Localization.FractionRing

/-!
# Pentagon and orthogonality of the Racah sums, over every commutative ring

The identities of `MathlibExt.QuantumSixJ.Pentagon` are carried to the division-free Racah sum
`racahSum` of `MathlibExt.QuantumSixJ.Racah`, with natural colours.

## Main definitions

* `Face a b c`: three natural colours form a face.
* `tetra δ c01 … c23`: the Racah sum of six natural colours, zero if a face is bad.  It is defined
  in every commutative ring.
* `faceNum δ M a b c`: the weight of a face times `[M + 1]!`; no division.
* `faceInv δ a b c`: the weight of a face, `(-1) ^ s [m]! [n]! [p]! / [s + 1]!`.

## Main results

* `racah_pentagon_cleared`: the pentagon identity in every commutative ring and for every `δ`,
  multiplied by `[M + 1]! ^ 3`.
* `racah_pentagon`: the pentagon identity when the quantum integers that occur are invertible.
* `racah_orthogonality_cleared`, `racah_orthogonality`: the same for orthogonality.
* `quantum_sixJ_identities`: the four statements together.

The cleared identities are identities between polynomials in `δ` with integer coefficients, so it
is enough to prove them in the field of fractions of `ℤ[X]`, where every quantum integer is
invertible.

## References

* [kauffmanlins1994] L. H. Kauffman, S. L. Lins, *Temperley–Lieb Recoupling Theory and Invariants
  of 3-Manifolds*, Annals of Mathematics Studies 134, Princeton 1994, Ch. 7.
* [kirillovreshetikhin1989] A. N. Kirillov, N. Yu. Reshetikhin, *Representations of the algebra
  `U_q(sl(2))`, `q`-orthogonal polynomials and invariants of links*, 1989, §5.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSixJ

open Finset Polynomial

variable {R : Type*} [CommRing R]

/-- Three natural colours form a face: even perimeter and the triangle inequalities. -/
def Face (a b c : ℕ) : Prop := 2 ∣ a + b + c ∧ c ≤ a + b ∧ a ≤ b + c ∧ b ≤ a + c

instance (a b c : ℕ) : Decidable (Face a b c) := by unfold Face; infer_instance

theorem adm_iff_face (a b c : ℕ) : Adm a b c ↔ Face a b c := by unfold Adm Face; omega

/-- All four faces of a coloured tetrahedron are good. -/
def Faces (c01 c02 c03 c12 c13 c23 : ℕ) : Prop :=
  Face c01 c02 c12 ∧ Face c01 c03 c13 ∧ Face c02 c03 c23 ∧ Face c12 c13 c23

instance (c01 c02 c03 c12 c13 c23 : ℕ) : Decidable (Faces c01 c02 c03 c12 c13 c23) := by
  unfold Faces; infer_instance

/-- **The Racah sum of a coloured tetrahedron**, in every commutative ring: `racahSum` of the four
half perimeters of the faces and the three half perimeters of the quadrilaterals. -/
def tetra (δ : R) (c01 c02 c03 c12 c13 c23 : ℕ) : R :=
  if Faces c01 c02 c03 c12 c13 c23 then
    racahSum δ ![(c01 + c02 + c12) / 2, (c01 + c03 + c13) / 2, (c02 + c03 + c23) / 2,
        (c12 + c13 + c23) / 2]
      ![(c02 + c03 + c12 + c13) / 2, (c01 + c03 + c12 + c23) / 2, (c01 + c02 + c13 + c23) / 2]
  else 0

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

theorem map_loopVal {S : Type*} [CommRing S] (f : R →+* S) (δ : R) (c : ℕ) :
    f (loopVal δ c) = loopVal (f δ) c := by simp [loopVal, map_qInt]

theorem map_tetra {S : Type*} [CommRing S] (f : R →+* S) (δ : R) (c01 c02 c03 c12 c13 c23 : ℕ) :
    f (tetra δ c01 c02 c03 c12 c13 c23) = tetra (f δ) c01 c02 c03 c12 c13 c23 := by
  unfold tetra
  split_ifs
  · exact map_racahSum f δ _ _
  · exact map_zero f

/-! ## Comparison with the integer-coloured versions -/

section
variable {δ : R} (hu : ∀ n : ℕ, IsUnit (qInt δ (n + 1)))

theorem faceInv_eq_tri {a b c : ℕ} (h : Face a b c) : faceInv δ a b c = tri δ a b c := by
  unfold Face at h
  have e : ((a : ℤ) + b + c) / 2 + 1 = (((a + b + c) / 2 + 1 : ℕ) : ℤ) := by omega
  rw [faceInv, tri, rFact, if_pos (by omega), e, Int.toNat_natCast]
  simp only [zFact]
  rw [show (((a : ℤ) + b + c) / 2).toNat = (a + b + c) / 2 by omega,
    show (((a : ℤ) + b - c) / 2).toNat = (a + b - c) / 2 by omega,
    show (((b : ℤ) + c - a) / 2).toNat = (b + c - a) / 2 by omega,
    show (((a : ℤ) + c - b) / 2).toNat = (a + c - b) / 2 by omega]

theorem loopVal_eq_loopZ (c : ℕ) : loopVal δ c = loopZ δ c := by
  rw [loopVal, loopZ, Int.toNat_natCast]; rfl

include hu in
/-- The division-free Racah sum is the Racah sum with integer arguments. -/
theorem racahSum_eq_rSum {α A B C P Q S : ℕ} (h : α + A + B + C = P + Q + S) :
    racahSum δ ![α, A, B, C] ![P, Q, S] = rSum δ α A B C P Q S := by
  rw [rSum_eq_sum_range (N := P + 1) _ _ _ _ _ _ _ (by push_cast; omega), racahSum]
  have hsub : Icc (racahLo ![α, A, B, C]) (racahHi ![P, Q, S]) ⊆ range (P + 1) := by
    intro s hs
    have h0 : s ≤ P := (mem_Icc_racah.1 hs).2 0
    rw [mem_range]
    omega
  rw [← sum_subset hsub]
  · refine sum_congr rfl fun s hs => ?_
    obtain ⟨ha, hb⟩ := mem_Icc_racah.1 hs
    have a0 : α ≤ s := ha 0
    have a1 : A ≤ s := ha 1
    have a2 : B ≤ s := ha 2
    have a3 : C ≤ s := ha 3
    have b0 : s ≤ P := hb 0
    have b1 : s ≤ Q := hb 1
    have b2 : s ≤ S := hb 2
    have key : racahTerm δ ![α, A, B, C] ![P, Q, S] s *
        (qFact δ (s - α) * qFact δ (s - A) * qFact δ (s - B) * qFact δ (s - C) *
          (qFact δ (P - s) * qFact δ (Q - s) * qFact δ (S - s))) = qFact δ (s + 1) := by
      rw [← racahTerm_mul_denominators δ (a := ![α, A, B, C]) (b := ![P, Q, S]) (s := s)
        (by simpa [Fin.sum_univ_four, Fin.sum_univ_three] using h) ha hb]
      simp [racahParts, List.ofFn_succ, mul_assoc]
    have e : ∀ {m n : ℕ}, m ≤ n → qFact δ (n - m) * rFact δ ((n : ℤ) - m) = 1 := by
      intro m n hmn
      rw [show (n : ℤ) - m = ((n - m : ℕ) : ℤ) by omega]
      exact qFact_mul_rFact hu _
    rw [rTerm, ← key]
    have k0 := e a0
    have k1 := e a1
    have k2 := e a2
    have k3 := e a3
    have l0 := e b0
    have l1 := e b1
    have l2 := e b2
    generalize racahTerm δ ![α, A, B, C] ![P, Q, S] s = t
    generalize qFact δ (s - α) = x0 at *
    generalize qFact δ (s - A) = x1 at *
    generalize qFact δ (s - B) = x2 at *
    generalize qFact δ (s - C) = x3 at *
    generalize qFact δ (P - s) = y0 at *
    generalize qFact δ (Q - s) = y1 at *
    generalize qFact δ (S - s) = y2 at *
    calc (-1) ^ s * t = (-1) ^ s * t * ((x0 * rFact δ (s - α)) * (x1 * rFact δ (s - A))
          * (x2 * rFact δ (s - B)) * (x3 * rFact δ (s - C)) * (y0 * rFact δ (P - s))
          * (y1 * rFact δ (Q - s)) * (y2 * rFact δ (S - s))) := by
            rw [k0, k1, k2, k3, l0, l1, l2]; ring
      _ = _ := by ring
  · intro s _ hs
    refine if h' : (P < s ∨ Q < s ∨ S < s) then rTerm_eq_zero_of_lt (by exact_mod_cast h')
      else rTerm_eq_zero_of_gt ?_
    by_contra hcon
    refine hs (mem_Icc_racah.2 ⟨fun i => ?_, fun j => ?_⟩)
    · fin_cases i <;> simp <;> omega
    · fin_cases j <;> simp <;> omega

include hu in
/-- `tetra` is `tet` at natural colours. -/
theorem tetra_eq_tet (c01 c02 c03 c12 c13 c23 : ℕ) :
    tetra δ c01 c02 c03 c12 c13 c23 = tet δ c01 c02 c03 c12 c13 c23 := by
  unfold tetra
  split_ifs with h
  · unfold Faces Face at h
    obtain ⟨⟨⟨α, h1⟩, -⟩, ⟨⟨A, h2⟩, -⟩, ⟨⟨B, h3⟩, -⟩, ⟨C, h4⟩, -⟩ := h
    rw [racahSum_eq_rSum hu (by omega), tet_eq (α := α) (A := A) (B := B) (by omega) (by omega)
      (by omega)]
    congr 1 <;> omega
  · exact (tet_eq_zero (by simpa only [Faces, adm_iff_face] using h)).symm

end

/-! ## The field of fractions of `ℤ[X]` -/

/-- An identity between integer polynomials in `δ` that holds in the field of fractions of
`ℤ[X]`, at `δ = X`, holds in every commutative ring. -/
theorem eq_of_universal (δ : R) {p q : ℤ[X]}
    (h : algebraMap ℤ[X] (FractionRing ℤ[X]) p = algebraMap ℤ[X] (FractionRing ℤ[X]) q) :
    specialize δ p = specialize δ q :=
  congrArg _ (IsFractionRing.injective ℤ[X] (FractionRing ℤ[X]) h)

theorem isUnit_qInt_universal (n : ℕ) :
    IsUnit (qInt (algebraMap ℤ[X] (FractionRing ℤ[X]) X) (n + 1)) := by
  rw [← map_qInt, isUnit_iff_ne_zero]
  refine (map_ne_zero_iff _ (IsFractionRing.injective ℤ[X] (FractionRing ℤ[X]))).2 fun h => ?_
  exact qFact_X_ne_zero (n + 1) (by rw [qFact_succ, h, mul_zero])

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
  have hf : ∀ {a b c : ℕ}, Face a b c → a + b ≤ M →
      faceNum d M a b c = qFact d (M + 1) * tri d a b c := by
    intro a b c h hM
    rw [← faceInv_eq_tri h, faceNum_eq d (by unfold Face at h; omega) (isUnit_qFact' hu _)]
  have h := pentagon hu c34 (c01 := c01) (c02 := c02) (c03 := c03) (c04 := c04) (c12 := c12)
    (c14 := c14) (c23 := c23) (c24 := c24) (by omega) (by omega) (by omega) (by omega) (by omega)
    (by omega) (by omega) (by omega) (N := N) (by exact_mod_cast hN)
  have e1 : ∀ x ∈ range N, pentTermNum d M c01 c02 c03 c04 c12 c14 c23 c24 c34 x
      = qFact d (M + 1) ^ 3 * pentTerm d c01 c02 c03 c04 c12 c14 c23 c24 c34 x := by
    intro x _
    by_cases hx : Face c01 c03 x ∧ Face c12 x c23 ∧ Face x c14 c34
    · have k2 : faceNum d M c12 x c23 = qFact d (M + 1) * tri d c12 x c23 := by
        rw [← faceInv_eq_tri hx.2.1,
          faceNum_eq d (by have := hx.2.1; unfold Face at this; omega) (isUnit_qFact' hu _)]
      have k3 : faceNum d M x c14 c34 = qFact d (M + 1) * tri d x c14 c34 := by
        rw [← faceInv_eq_tri hx.2.2,
          faceNum_eq d (by have := hx.2.2; unfold Face at this; omega) (isUnit_qFact' hu _)]
      rw [pentTermNum, hf hx.1 h1, k2, k3, loopVal_eq_loopZ, tetra_eq_tet hu, tetra_eq_tet hu,
        tetra_eq_tet hu, pentTerm]
      ring
    · rw [pentTerm_eq_zero (by simpa only [adm_iff_face] using hx), pentTermNum]
      have : tetra d c01 c02 c03 c12 x c23 = 0 ∨ tetra d c01 c03 c04 x c14 c34 = 0 := by
        unfold tetra Faces
        by_cases k : Face c01 c03 x ∧ Face c12 x c23
        · right; exact if_neg (by tauto)
        · left; exact if_neg (by tauto)
      rcases this with k | k <;> rw [k] <;> ring
  rw [sum_congr rfl e1, ← mul_sum, h, pentPair, tetra_eq_tet hu, tetra_eq_tet hu]
  by_cases hc : Face c02 c04 c24
  · rw [hf hc h4]; ring
  · rw [tet_eq_zero (e01 := c01) (e02 := c02) (e03 := c04)
      (by simp only [adm_iff_face]; tauto)]
    ring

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
  have hf : ∀ {a b c : ℕ}, Face a b c → (a + b + c) / 2 ≤ M →
      faceNum t M a b c = qFact t (M + 1) * tri t a b c := by
    intro a b c h hM
    rw [← faceInv_eq_tri h, faceNum_eq t hM (isUnit_qFact' hu _)]
  have h := orthogonality hu (a := a) (b := b) (d := d) (j := j) (j' := j') (c := c) (N := N)
    (by omega) (by omega) (by omega) (by omega) (by omega) ((adm_iff_face _ _ _).2 h1)
    ((adm_iff_face _ _ _).2 h2) (by exact_mod_cast hN)
  have e1 : ∀ x ∈ range N, loopVal t x * (faceNum t M a d x * faceNum t M b x c) *
        (tetra t a j d b x c * tetra t a j' d b x c)
      = qFact t (M + 1) ^ 2 * (loopZ t x * (tri t a d x * tri t b x c) *
        (tet t a j d b x c * tet t a j' d b x c)) := by
    intro x _
    by_cases hx : Face a d x ∧ Face b x c
    · have hx' := hx
      unfold Face at hx'
      rw [hf hx.1 (by omega), hf hx.2 (by omega), loopVal_eq_loopZ, tetra_eq_tet hu,
        tetra_eq_tet hu]
      ring
    · have : tetra t a j d b x c = 0 := by unfold tetra Faces; exact if_neg (by tauto)
      rw [← tetra_eq_tet hu, this]; ring
  have h1' := h1
  have h2' := h2
  unfold Face at h1' h2'
  rw [sum_congr rfl e1, ← mul_sum, hf h1 (by omega), hf h2 (by omega), loopVal_eq_loopZ]
  simp only [Nat.cast_inj] at h
  calc _ = qFact t (M + 1) ^ 4 * (loopZ t j * tri t a j b * tri t j d c *
        ∑ x ∈ range N, loopZ t x * (tri t a d x * tri t b x c) *
          (tet t a j d b x c * tet t a j' d b x c)) := by ring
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

end MathlibExt.QuantumSixJ
