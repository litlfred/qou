/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.Racah
import MathlibExt.QuantumSixJ.Tetrahedron
import Mathlib.RingTheory.Localization.FractionRing

/-!
# Tetrahedra at a given quantum characteristic

Let `R` be a commutative ring and `δ ∈ R`.  We say that `r : ℕ` is the quantum characteristic if
`[r] = 0` and `[1], …, [r - 1]` are units; `r = 0` means that all `[n]`, `n ≥ 1`, are units.  For
`δ = q + q⁻¹` in a field this is the generic case for `r = 0`, and `q ^ 2` is a primitive `r`-th
root of unity otherwise.

A face with half perimeter `s` is good at `r > 0` if `s ≤ r - 2`, that is, if `[s + 1]!` is a unit.
The two facts that make the theory at `r > 0` the same as the generic theory are

* the weight of a bad face is zero, by the convention `Ring.inverse 0 = 0` (`tri_eq_zero`);
* the Racah sum of a tetrahedron with a bad face is zero, if its colours are at most `r - 1`
  (`tetZ_eq_zero`): each summand is a quantum multinomial that contains the factor `[r]`.

## Main definitions

* `Face`, `Faces`, `tetra`: tetrahedra with natural colours, in every commutative ring.
* `tetZ`: the same with integer colours.
* `Good r a b c`: a face at the quantum characteristic `r`.
* `Col r c`: a colour at the quantum characteristic `r`: `0 ≤ c`, and `c ≤ r - 2` if `r > 0`.

## Main results

* `eq_of_universal`: an identity that holds in the field of fractions of `ℤ[X]` holds in every
  commutative ring.  It carries the contiguous relations (`tetZ_up_up`, …) and the values of the
  tetrahedra with a short edge (`tri_mul_tetZ_up_up`, …) from `MathlibExt.QuantumSixJ.Tetrahedron`.

## References

* [kauffmanlins1994] L. H. Kauffman, S. L. Lins, *Temperley–Lieb Recoupling Theory and Invariants
  of 3-Manifolds*, Annals of Mathematics Studies 134, Princeton 1994, Ch. 6, 7 and 9.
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

theorem zInt_map {S : Type*} [CommRing S] (f : R →+* S) (δ : R) (n : ℤ) :
    f (zInt δ n) = zInt (f δ) n := by
  obtain ⟨m, rfl | rfl⟩ := n.eq_nat_or_neg <;> simp [zInt_neg, map_qInt]

theorem zFact_map {S : Type*} [CommRing S] (f : R →+* S) (δ : R) (n : ℤ) :
    f (zFact δ n) = zFact (f δ) n := map_qFact f δ _

/-! ## Tetrahedra with integer colours, in every commutative ring -/

/-- The Racah sum of a tetrahedron with integer colours, zero if a face is bad.  No division. -/
def tetZ (δ : R) (e01 e02 e03 e12 e13 e23 : ℤ) : R :=
  if 0 ≤ e01 ∧ 0 ≤ e02 ∧ 0 ≤ e03 ∧ 0 ≤ e12 ∧ 0 ≤ e13 ∧ 0 ≤ e23 then
    tetra δ e01.toNat e02.toNat e03.toNat e12.toNat e13.toNat e23.toNat
  else 0

theorem tetZ_natCast (δ : R) (c01 c02 c03 c12 c13 c23 : ℕ) :
    tetZ δ c01 c02 c03 c12 c13 c23 = tetra δ c01 c02 c03 c12 c13 c23 :=
  if_pos (by omega)

theorem map_tetZ {S : Type*} [CommRing S] (f : R →+* S) (δ : R) (e01 e02 e03 e12 e13 e23 : ℤ) :
    f (tetZ δ e01 e02 e03 e12 e13 e23) = tetZ (f δ) e01 e02 e03 e12 e13 e23 := by
  unfold tetZ
  split_ifs
  · exact map_tetra f δ _ _ _ _ _ _
  · exact map_zero f

theorem tetZ_eq_tet {δ : R} (hu : ∀ n : ℕ, IsUnit (qInt δ (n + 1))) (e01 e02 e03 e12 e13 e23 : ℤ) :
    tetZ δ e01 e02 e03 e12 e13 e23 = tet δ e01 e02 e03 e12 e13 e23 := by
  unfold tetZ
  split_ifs with h
  · rw [tetra_eq_tet hu]; congr 1 <;> omega
  · exact (tet_eq_zero (by unfold Adm; omega)).symm

/-- The weight of a face without its denominator `[s + 1]!`. -/
def signedTriNum (δ : R) (a b c : ℤ) : R :=
  (-1) ^ ((a + b + c) / 2).toNat *
    (zFact δ ((a + b - c) / 2) * zFact δ ((b + c - a) / 2) * zFact δ ((a + c - b) / 2))

theorem map_signedTriNum {S : Type*} [CommRing S] (f : R →+* S) (δ : R) (a b c : ℤ) :
    f (signedTriNum δ a b c) = signedTriNum (f δ) a b c := by simp [signedTriNum, zFact_map]

/-- Exchange of the last two vertices. -/
theorem tetZ_swap (δ : R) (e01 e02 e03 e12 e13 e23 : ℤ) :
    tetZ δ e01 e02 e03 e12 e13 e23 = tetZ δ e01 e03 e02 e13 e12 e23 := by
  have h := eq_of_universal δ (p := tetZ X e01 e02 e03 e12 e13 e23)
    (q := tetZ X e01 e03 e02 e13 e12 e23)
    (by simpa only [map_tetZ, tetZ_eq_tet isUnit_qInt_universal] using tet_swap _ _ _ _ _ _)
  simpa only [map_tetZ, specialize_X] using h

/-- Exchange of the second and third vertex. -/
theorem tetZ_swap' (δ : R) (e01 e02 e03 e12 e13 e23 : ℤ) :
    tetZ δ e01 e02 e03 e12 e13 e23 = tetZ δ e02 e01 e03 e12 e23 e13 := by
  have h := eq_of_universal δ (p := tetZ X e01 e02 e03 e12 e13 e23)
    (q := tetZ X e02 e01 e03 e12 e23 e13)
    (by simpa only [map_tetZ, tetZ_eq_tet isUnit_qInt_universal] using tet_swap' _ _ _ _ _ _)
  simpa only [map_tetZ, specialize_X] using h

section contiguous

variable (δ : R) {c01 c02 c04 c12 c14 c24 α A B C : ℤ}

/-- The colours `03` and `23` go up from the colours `04` and `24`. -/
theorem tetZ_up_up (h1 : c01 + c02 + c12 = 2 * α) (h2 : c01 + c04 + c14 = 2 * A)
    (h3 : c12 + c14 + c24 = 2 * B) (h4 : c02 + c04 + c24 = 2 * C) (hA : 0 ≤ A) :
    zInt δ (c14 + 1) * (-zInt δ (C + 2)) * tetZ δ c01 c02 c04 c12 c14 c24 =
      zInt δ (A - c01 + 1) * zInt δ (B - c12 + 1) *
          tetZ δ c01 c02 (c04 + 1) c12 (c14 + 1) (c24 + 1) -
        zInt δ (A - c14 + 1) * zInt δ (B - c14 + 1) *
          tetZ δ c01 c02 (c04 + 1) c12 (c14 - 1) (c24 + 1) := by
  have h := eq_of_universal δ
    (p := zInt (X : ℤ[X]) (c14 + 1) * (-zInt (X : ℤ[X]) (C + 2)) *
      tetZ (X : ℤ[X]) c01 c02 c04 c12 c14 c24)
    (q := zInt (X : ℤ[X]) (A - c01 + 1) * zInt (X : ℤ[X]) (B - c12 + 1) *
          tetZ (X : ℤ[X]) c01 c02 (c04 + 1) c12 (c14 + 1) (c24 + 1) -
        zInt (X : ℤ[X]) (A - c14 + 1) * zInt (X : ℤ[X]) (B - c14 + 1) *
          tetZ (X : ℤ[X]) c01 c02 (c04 + 1) c12 (c14 - 1) (c24 + 1))
    (by simpa only [map_sub, map_neg, map_mul, zInt_map, map_tetZ,
      tetZ_eq_tet isUnit_qInt_universal] using tet_up_up isUnit_qInt_universal h1 h2 h3 h4 hA)
  simpa only [map_sub, map_neg, map_mul, zInt_map, map_tetZ, specialize_X] using h

/-- The colour `03` goes up and `23` goes down. -/
theorem tetZ_up_down (h1 : c01 + c02 + c12 = 2 * α) (h2 : c01 + c04 + c14 = 2 * A)
    (h3 : c12 + c14 + c24 = 2 * B) (h4 : c02 + c04 + c24 = 2 * C) (hα : 0 ≤ α) :
    zInt δ (c14 + 1) * zInt δ (C - c04) * tetZ δ c01 c02 c04 c12 c14 c24 =
      zInt δ (A - c01 + 1) * zInt δ (B - c24 + 1) *
          tetZ δ c01 c02 (c04 + 1) c12 (c14 + 1) (c24 - 1) -
        zInt δ (A - c14 + 1) * (-zInt δ (B + 1)) *
          tetZ δ c01 c02 (c04 + 1) c12 (c14 - 1) (c24 - 1) := by
  have h := eq_of_universal δ
    (p := zInt (X : ℤ[X]) (c14 + 1) * zInt (X : ℤ[X]) (C - c04) *
      tetZ (X : ℤ[X]) c01 c02 c04 c12 c14 c24)
    (q := zInt (X : ℤ[X]) (A - c01 + 1) * zInt (X : ℤ[X]) (B - c24 + 1) *
          tetZ (X : ℤ[X]) c01 c02 (c04 + 1) c12 (c14 + 1) (c24 - 1) -
        zInt (X : ℤ[X]) (A - c14 + 1) * (-zInt (X : ℤ[X]) (B + 1)) *
          tetZ (X : ℤ[X]) c01 c02 (c04 + 1) c12 (c14 - 1) (c24 - 1))
    (by simpa only [map_sub, map_neg, map_mul, zInt_map, map_tetZ,
      tetZ_eq_tet isUnit_qInt_universal] using tet_up_down isUnit_qInt_universal h1 h2 h3 h4 hα)
  simpa only [map_sub, map_neg, map_mul, zInt_map, map_tetZ, specialize_X] using h

/-- The colour `03` goes down and `23` goes up. -/
theorem tetZ_down_up (h1 : c01 + c02 + c12 = 2 * α) (h2 : c01 + c04 + c14 = 2 * A)
    (h3 : c12 + c14 + c24 = 2 * B) (h4 : c02 + c04 + c24 = 2 * C) (hα : 0 ≤ α) :
    zInt δ (c14 + 1) * zInt δ (C - c24) * tetZ δ c01 c02 c04 c12 c14 c24 =
      zInt δ (A - c04 + 1) * zInt δ (B - c12 + 1) *
          tetZ δ c01 c02 (c04 - 1) c12 (c14 + 1) (c24 + 1) -
        (-zInt δ (A + 1)) * zInt δ (B - c14 + 1) *
          tetZ δ c01 c02 (c04 - 1) c12 (c14 - 1) (c24 + 1) := by
  have h := eq_of_universal δ
    (p := zInt (X : ℤ[X]) (c14 + 1) * zInt (X : ℤ[X]) (C - c24) *
      tetZ (X : ℤ[X]) c01 c02 c04 c12 c14 c24)
    (q := zInt (X : ℤ[X]) (A - c04 + 1) * zInt (X : ℤ[X]) (B - c12 + 1) *
          tetZ (X : ℤ[X]) c01 c02 (c04 - 1) c12 (c14 + 1) (c24 + 1) -
        (-zInt (X : ℤ[X]) (A + 1)) * zInt (X : ℤ[X]) (B - c14 + 1) *
          tetZ (X : ℤ[X]) c01 c02 (c04 - 1) c12 (c14 - 1) (c24 + 1))
    (by simpa only [map_sub, map_neg, map_mul, zInt_map, map_tetZ,
      tetZ_eq_tet isUnit_qInt_universal] using tet_down_up isUnit_qInt_universal h1 h2 h3 h4 hα)
  simpa only [map_sub, map_neg, map_mul, zInt_map, map_tetZ, specialize_X] using h

/-- The colours `03` and `23` go down. -/
theorem tetZ_down_down (h1 : c01 + c02 + c12 = 2 * α) (h2 : c01 + c04 + c14 = 2 * A)
    (h3 : c12 + c14 + c24 = 2 * B) (h4 : c02 + c04 + c24 = 2 * C) (hα : 0 ≤ α) :
    zInt δ (c14 + 1) * zInt δ (C - c02) * tetZ δ c01 c02 c04 c12 c14 c24 =
      zInt δ (A - c04 + 1) * zInt δ (B - c24 + 1) *
          tetZ δ c01 c02 (c04 - 1) c12 (c14 + 1) (c24 - 1) -
        (-zInt δ (A + 1)) * (-zInt δ (B + 1)) *
          tetZ δ c01 c02 (c04 - 1) c12 (c14 - 1) (c24 - 1) := by
  have h := eq_of_universal δ
    (p := zInt (X : ℤ[X]) (c14 + 1) * zInt (X : ℤ[X]) (C - c02) *
      tetZ (X : ℤ[X]) c01 c02 c04 c12 c14 c24)
    (q := zInt (X : ℤ[X]) (A - c04 + 1) * zInt (X : ℤ[X]) (B - c24 + 1) *
          tetZ (X : ℤ[X]) c01 c02 (c04 - 1) c12 (c14 + 1) (c24 - 1) -
        (-zInt (X : ℤ[X]) (A + 1)) * (-zInt (X : ℤ[X]) (B + 1)) *
          tetZ (X : ℤ[X]) c01 c02 (c04 - 1) c12 (c14 - 1) (c24 - 1))
    (by simpa only [map_sub, map_neg, map_mul, zInt_map, map_tetZ,
      tetZ_eq_tet isUnit_qInt_universal] using tet_down_down isUnit_qInt_universal h1 h2 h3 h4 hα)
  simpa only [map_sub, map_neg, map_mul, zInt_map, map_tetZ, specialize_X] using h

end contiguous

/-! ## Faces and colours at the quantum characteristic `r` -/

/-- A face at the quantum characteristic `r`: for `r > 0` the half perimeter is at most `r - 2`. -/
abbrev Good (r : ℕ) (a b c : ℤ) : Prop :=
  (2 ∣ a + b + c ∧ c ≤ a + b ∧ a ≤ b + c ∧ b ≤ a + c) ∧ (r = 0 ∨ a + b + c + 4 ≤ 2 * r)

/-- A colour at the quantum characteristic `r`: for `r > 0` it is at most `r - 2`. -/
abbrev Col (r : ℕ) (c : ℤ) : Prop := 0 ≤ c ∧ (r = 0 ∨ c + 2 ≤ r)

variable {δ : R} {r : ℕ}

theorem Col.lt {c : ℤ} (h : Col r c) : r = 0 ∨ c < r := by omega

theorem qFact_eq_zero (hr : qInt δ r = 0) (h0 : r ≠ 0) {n : ℕ} (h : r ≤ n) : qFact δ n = 0 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero h0
  exact prod_eq_zero (mem_range.2 h) hr

/-- The weight of a face whose half perimeter is too large is zero. -/
theorem tri_eq_zero (hr : qInt δ r = 0) {a b c : ℤ} (h0 : r ≠ 0) (h : 2 * r < a + b + c + 4)
    (h2 : 2 ∣ a + b + c) : tri δ a b c = 0 := by
  rw [tri, rFact, if_pos (by omega), qFact_eq_zero hr h0 (by omega), Ring.inverse_zero, mul_zero]

section
variable (hu : ∀ n : ℕ, r = 0 ∨ n + 1 < r → IsUnit (qInt δ (n + 1)))
include hu

theorem isUnit_qFact_of_lt {n : ℕ} (h : r = 0 ∨ n < r) : IsUnit (qFact δ n) :=
  isUnit_qFact δ n fun i hi _ => by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hi
    exact hu j (by omega)

theorem zFact_mul_rFact' {n : ℤ} (h0 : 0 ≤ n) (h : r = 0 ∨ n < r) :
    zFact δ n * rFact δ n = 1 := by
  rw [rFact, if_pos h0]
  exact Ring.mul_inverse_cancel _ (isUnit_qFact_of_lt hu (by omega))

/-- **A tetrahedron with a bad face is zero**, if its colours are at most `r - 1`. -/
theorem tetZ_eq_zero (hr : qInt δ r = 0) {e01 e02 e03 e12 e13 e23 : ℤ}
    (g01 : r = 0 ∨ e01 < r) (g02 : r = 0 ∨ e02 < r) (g03 : r = 0 ∨ e03 < r)
    (g12 : r = 0 ∨ e12 < r) (g13 : r = 0 ∨ e13 < r) (g23 : r = 0 ∨ e23 < r)
    (h : ¬(Good r e01 e02 e12 ∧ Good r e01 e03 e13 ∧ Good r e02 e03 e23 ∧ Good r e12 e13 e23)) :
    tetZ δ e01 e02 e03 e12 e13 e23 = 0 := by
  unfold tetZ
  split_ifs with h0
  swap
  · rfl
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h0
  lift e01 to ℕ using h1
  lift e02 to ℕ using h2
  lift e03 to ℕ using h3
  lift e12 to ℕ using h4
  lift e13 to ℕ using h5
  lift e23 to ℕ using h6
  simp only [Int.toNat_natCast]
  unfold tetra
  split_ifs with hf
  swap
  · rfl
  unfold Faces Face at hf
  have hr0 : r ≠ 0 := by omega
  refine sum_eq_zero fun s hs => ?_
  obtain ⟨ha, hb⟩ := mem_Icc_racah.1 hs
  have a0 := ha 0; have a1 := ha 1; have a2 := ha 2; have a3 := ha 3
  have b0 := hb 0; have b1 := hb 1; have b2 := hb 2
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at a0 a1 a2 a3 b0 b1 b2
  have key := racahTerm_mul_denominators δ (by
    simp only [Fin.sum_univ_four, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val]
    omega) ha hb
  rw [qFact_eq_zero hr hr0 (by omega)] at key
  have hunit : ∀ n ∈ racahParts ![(e01 + e02 + e12) / 2, (e01 + e03 + e13) / 2,
      (e02 + e03 + e23) / 2, (e12 + e13 + e23) / 2] ![(e02 + e03 + e12 + e13) / 2,
      (e01 + e03 + e12 + e23) / 2, (e01 + e02 + e13 + e23) / 2] s, n < r := by
    clear key ha hb hs
    replace g01 := g01.resolve_left hr0; replace g02 := g02.resolve_left hr0
    replace g03 := g03.resolve_left hr0; replace g12 := g12.resolve_left hr0
    replace g13 := g13.resolve_left hr0; replace g23 := g23.resolve_left hr0
    obtain ⟨⟨⟨x0, h0⟩, -⟩, ⟨⟨x1, h1⟩, -⟩, ⟨⟨x2, h2⟩, -⟩, ⟨x3, h3⟩, -⟩ := hf
    simp only [racahParts, List.ofFn_succ, List.ofFn_zero, List.mem_append, List.mem_cons,
      List.not_mem_nil, or_false, Matrix.cons_val_zero, Matrix.cons_val_succ, Fin.isValue]
    rintro n ((h | h | h | h) | h | h | h) <;> omega
  have hprod : ∀ l : List ℕ, (∀ n ∈ l, n < r) → IsUnit (l.map (qFact δ)).prod := by
    intro l hl
    induction l with
    | nil => simp
    | cons n l ih =>
      rw [List.map_cons, List.prod_cons]
      exact (isUnit_qFact_of_lt hu (Or.inr (hl n (by simp)))).mul
        (ih fun m hm => hl m (by simp [hm]))
  rw [(hprod _ hunit).mul_left_eq_zero.1 key, mul_zero]

/-! ## Tetrahedra with an edge of colour zero or one -/

/-- A value of `tet` times the weight of a face, carried from the field of fractions of `ℤ[X]` to
a good face at the quantum characteristic `r`. -/
theorem tri_mul_tetZ {a b c s : ℤ} (hs : a + b + c = 2 * s) (hg : Good r a b c)
    {e01 e02 e03 e12 e13 e23 : ℤ} (v : ℤ[X])
    (h : ∀ {K : Type} [CommRing K] {d : K}, (∀ n : ℕ, IsUnit (qInt d (n + 1))) →
      ∀ f : ℤ[X] →+* K, f X = d → tri d a b c * tet d e01 e02 e03 e12 e13 e23 = f v) :
    tri δ a b c * tetZ δ e01 e02 e03 e12 e13 e23 = specialize δ v := by
  have cl : signedTriNum δ a b c * tetZ δ e01 e02 e03 e12 e13 e23
      = specialize δ v * zFact δ (s + 1) := by
    have k := eq_of_universal δ (p := signedTriNum X a b c * tetZ X e01 e02 e03 e12 e13 e23)
      (q := v * zFact X (s + 1)) (by
        have hU := isUnit_qInt_universal
        have e := h hU (algebraMap ℤ[X] (FractionRing ℤ[X])) rfl
        simp only [map_mul, map_signedTriNum, map_tetZ, zFact_map, tetZ_eq_tet hU]
        have e1 := zFact_mul_rFact hU (n := s + 1) (by omega)
        rw [← e, tri, show (a + b + c) / 2 + 1 = s + 1 by omega, signedTriNum]
        linear_combination -((-1) ^ ((a + b + c) / 2).toNat *
          (zFact (algebraMap ℤ[X] (FractionRing ℤ[X]) X) ((a + b - c) / 2) *
            zFact (algebraMap ℤ[X] (FractionRing ℤ[X]) X) ((b + c - a) / 2) *
            zFact (algebraMap ℤ[X] (FractionRing ℤ[X]) X) ((a + c - b) / 2)) *
          tet (algebraMap ℤ[X] (FractionRing ℤ[X]) X) e01 e02 e03 e12 e13 e23) * e1)
    simpa only [map_mul, map_signedTriNum, map_tetZ, zFact_map, specialize_X] using k
  have e1 := zFact_mul_rFact' hu (n := s + 1) (by omega) (by omega)
  have e2 : tri δ a b c = signedTriNum δ a b c * rFact δ (s + 1) := by
    rw [tri, show (a + b + c) / 2 + 1 = s + 1 by omega, signedTriNum]
  rw [e2]
  linear_combination rFact δ (s + 1) * cl + specialize δ v * e1

/-- A tetrahedron with an edge of colour zero is the inverse of a face. -/
theorem tri_mul_tetZ_edge_zero {x i j : ℤ} (h : Good r x i j) :
    tri δ x i j * tetZ δ x i i j j 0 = 1 := by
  obtain ⟨s, hs⟩ := h.1.1
  simpa using tri_mul_tetZ hu hs h 1 fun hU f _ => by
    rw [map_one]; exact tri_mul_tet_edge_zero hU h.1

/-- Both colours go up along the edge of colour one. -/
theorem tri_mul_tetZ_up_up {x i j a : ℤ} (hx : x + i + j = 2 * a) (hi : 0 ≤ i)
    (h : Good r x (i + 1) (j + 1)) :
    tri δ x (i + 1) (j + 1) * tetZ δ x (i + 1) i (j + 1) j 1 = zInt δ (a - x + 1) := by
  simpa only [map_neg, zInt_map, specialize_X] using
    tri_mul_tetZ hu (s := a + 1) (by omega) h (zInt X (a - x + 1)) fun hU f hf => by
      rw [zInt_map, hf]; exact tri_mul_tet_up_up hU hx hi h.1

/-- The first colour goes up and the second goes down along the edge of colour one. -/
theorem tri_mul_tetZ_up_down {x i j a : ℤ} (hx : x + i + j = 2 * a) (hi : 0 ≤ i)
    (h : Good r x (i + 1) (j - 1)) :
    tri δ x (i + 1) (j - 1) * tetZ δ x (i + 1) i (j - 1) j 1 = zInt δ (a - j + 1) := by
  simpa only [map_neg, zInt_map, specialize_X] using
    tri_mul_tetZ hu (s := a) (by omega) h (zInt X (a - j + 1)) fun hU f hf => by
      rw [zInt_map, hf]; exact tri_mul_tet_up_down hU hx hi h.1

/-- The first colour goes down and the second goes up along the edge of colour one. -/
theorem tri_mul_tetZ_down_up {x i j a : ℤ} (hx : x + i + j = 2 * a) (hi : 1 ≤ i)
    (h : Good r x (i - 1) (j + 1)) :
    tri δ x (i - 1) (j + 1) * tetZ δ x (i - 1) i (j + 1) j 1 = zInt δ (a - i + 1) := by
  simpa only [map_neg, zInt_map, specialize_X] using
    tri_mul_tetZ hu (s := a) (by omega) h (zInt X (a - i + 1)) fun hU f hf => by
      rw [zInt_map, hf]; exact tri_mul_tet_down_up hU hx hi h.1

/-- Both colours go down along the edge of colour one. -/
theorem tri_mul_tetZ_down_down {x i j a : ℤ} (hx : x + i + j = 2 * a) (hi : 1 ≤ i)
    (h : Good r x (i - 1) (j - 1)) :
    tri δ x (i - 1) (j - 1) * tetZ δ x (i - 1) i (j - 1) j 1 = -zInt δ (a + 1) := by
  simpa only [map_neg, zInt_map, specialize_X] using
    tri_mul_tetZ hu (s := a - 1) (by omega) h (-zInt X (a + 1)) fun hU f hf => by
      rw [map_neg, zInt_map, hf]; exact tri_mul_tet_down_down hU hx hi h.1

/-- The face with an edge of colour zero is the inverse of a loop. -/
theorem loopZ_mul_tri_zero {j : ℤ} (hj : 0 ≤ j) (h : r = 0 ∨ j + 1 < r) :
    loopZ δ j * tri δ j j 0 = 1 := by
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hj
  rw [tri_eq (s := n) (by ring), loopZ, Int.toNat_natCast, sub_zero, sub_self]
  have e1 := zFact_mul_rFact' hu (n := (n : ℤ) + 1) (by omega) (by omega)
  have e6 := neg_one_pow_mul_self (R := R) n
  have e7 : zFact δ ((n : ℤ) + 1) = zFact δ n * zInt δ (n + 1) := by
    simp only [zFact, show ((n : ℤ) + 1).toNat = n + 1 by omega, Int.toNat_natCast, qFact_succ]
    rfl
  have z0 : zFact δ 0 = 1 := by simp [zFact]
  rw [e7] at e1
  rw [z0]
  linear_combination e1 + (zFact δ n * zInt δ (n + 1) * rFact δ (n + 1)) * e6

/-- The face with an edge of colour one, times its loop: the colour goes up. -/
theorem loopZ_mul_tri_up {j : ℤ} (hj : 0 ≤ j) (h : r = 0 ∨ j + 2 < r) :
    zInt δ (j + 1) * (loopZ δ (j + 1) * tri δ (j + 1) j 1) = 1 := by
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hj
  rw [tri_eq (s := n + 1) (by ring), loopZ, show ((n : ℤ) + 1).toNat = n + 1 by omega,
    show (n : ℤ) + 1 - 1 = n by ring, show (n : ℤ) + 1 - (n + 1) = 0 by ring,
    show (n : ℤ) + 1 - n = 1 by ring]
  have e1 := zFact_mul_rFact' hu (n := (n : ℤ) + 1 + 1) (by omega) (by omega)
  have e6 := neg_one_pow_mul_self (R := R) (n + 1)
  have e7 : zFact δ ((n : ℤ) + 1 + 1) = zFact δ n * zInt δ (n + 1) * zInt δ (n + 1 + 1) := by
    simp only [zFact, show ((n : ℤ) + 1 + 1).toNat = n + 1 + 1 by omega, Int.toNat_natCast,
      qFact_succ]
    rfl
  have z0 : zFact δ 0 = 1 := by simp [zFact]
  have z1 : zFact δ 1 = 1 := by simp [zFact]
  rw [e7] at e1
  rw [z0, z1]
  linear_combination e1 + (zFact δ n * zInt δ (n + 1) * zInt δ (n + 1 + 1)
    * rFact δ (n + 1 + 1)) * e6

/-- The face with an edge of colour one, times its loop: the colour goes down. -/
theorem loopZ_mul_tri_down {j : ℤ} (hj : 1 ≤ j) (h : r = 0 ∨ j + 1 < r) :
    zInt δ (j + 1) * (loopZ δ (j - 1) * tri δ (j - 1) j 1) = -1 := by
  obtain ⟨n, rfl⟩ : ∃ n : ℕ, j = n + 1 := ⟨(j - 1).toNat, by omega⟩
  rw [tri_eq (s := n + 1) (by ring), loopZ, show ((n : ℤ) + 1 - 1).toNat = n by omega,
    show ((n : ℤ) + 1).toNat = n + 1 by omega,
    show (n : ℤ) + 1 - 1 = n by ring, show (n : ℤ) + 1 - (n + 1) = 0 by ring,
    show (n : ℤ) + 1 - n = 1 by ring]
  have e1 := zFact_mul_rFact' hu (n := (n : ℤ) + 1 + 1) (by omega) (by omega)
  have e6 := neg_one_pow_mul_self (R := R) n
  have e7 : zFact δ ((n : ℤ) + 1 + 1) = zFact δ n * zInt δ (n + 1) * zInt δ (n + 1 + 1) := by
    simp only [zFact, show ((n : ℤ) + 1 + 1).toNat = n + 1 + 1 by omega, Int.toNat_natCast,
      qFact_succ]
    rfl
  have z0 : zFact δ 0 = 1 := by simp [zFact]
  have z1 : zFact δ 1 = 1 := by simp [zFact]
  rw [e7] at e1
  rw [z0, z1, pow_succ]
  linear_combination -e1 - (zFact δ n * zInt δ (n + 1) * zInt δ (n + 1 + 1)
    * rFact δ (n + 1 + 1)) * e6

end

end MathlibExt.QuantumSixJ
