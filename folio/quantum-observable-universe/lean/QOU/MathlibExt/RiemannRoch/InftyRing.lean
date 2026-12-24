import Mathlib.FieldTheory.RatFunc.Degree
import Mathlib.RingTheory.DiscreteValuationRing.Basic
import Mathlib.RingTheory.DedekindDomain.Dvr

/-!
# The ring of rational functions regular at infinity

`inftyRing k` is the subalgebra of `k(X)` of rational functions of degree `≤ 0`, the
functions with no pole at `∞`. It is a discrete valuation ring with uniformizer `1 / X`
and fraction field `k(X)`.
-/

set_option autoImplicit false

open Polynomial

namespace RatFunc

variable (k : Type*) [Field k]

/-- The rational functions with no pole at infinity. -/
def inftyRing : Subalgebra k (RatFunc k) where
  carrier := {f | f.intDegree ≤ 0}
  zero_mem' := by simp [intDegree_zero]
  one_mem' := by simp [intDegree_one]
  add_mem' {a b} ha hb := by
    by_cases hb0 : b = 0
    · simpa [hb0] using ha
    by_cases hab : a + b = 0
    · simp [hab, intDegree_zero]
    exact le_trans (intDegree_add_le hb0 hab) (max_le ha hb)
  mul_mem' {a b} ha hb := by
    by_cases ha0 : a = 0
    · simp [ha0, intDegree_zero]
    by_cases hb0 : b = 0
    · simp [hb0, intDegree_zero]
    simp only [Set.mem_setOf_eq] at *
    rw [intDegree_mul ha0 hb0]; omega
  algebraMap_mem' c := by
    simp only [Set.mem_setOf_eq]
    rw [RatFunc.algebraMap_eq_C, intDegree_C]

variable {k}

theorem mem_inftyRing {f : RatFunc k} : f ∈ inftyRing k ↔ f.intDegree ≤ 0 := Iff.rfl

/-- The uniformizer `1 / X` at infinity. -/
noncomputable def inftyUnif : inftyRing k :=
  ⟨X⁻¹, by rw [mem_inftyRing, intDegree_inv, intDegree_X]; norm_num⟩

theorem isUnit_of_intDegree_eq_zero {f : inftyRing k} (hf : (f : RatFunc k) ≠ 0)
    (h : (f : RatFunc k).intDegree = 0) : IsUnit f := by
  refine ⟨⟨f, ⟨(f : RatFunc k)⁻¹, ?_⟩, ?_, ?_⟩, rfl⟩
  · rw [mem_inftyRing, intDegree_inv, h]; rfl
  · exact Subtype.ext (mul_inv_cancel₀ hf)
  · exact Subtype.ext (inv_mul_cancel₀ hf)

theorem intDegree_eq_zero_of_isUnit {f : inftyRing k} (hf : IsUnit f) :
    (f : RatFunc k).intDegree = 0 := by
  obtain ⟨u, rfl⟩ := hf
  have h1 := mem_inftyRing.1 u.1.2
  have h2 := mem_inftyRing.1 u.inv.2
  have hu : (u.1 : RatFunc k) * u.inv = 1 := congrArg Subtype.val u.val_inv
  have h0 : (u.1 : RatFunc k) ≠ 0 := left_ne_zero_of_mul_eq_one hu
  have h0' : (u.inv : RatFunc k) ≠ 0 := right_ne_zero_of_mul_eq_one hu
  have := congrArg intDegree hu
  rw [intDegree_mul h0 h0', intDegree_one] at this
  omega

theorem irreducible_inftyUnif : Irreducible (inftyUnif (k := k)) := by
  have hX : (X : RatFunc k) ≠ 0 := X_ne_zero
  refine ⟨fun h => ?_, fun a b hab => ?_⟩
  · have := intDegree_eq_zero_of_isUnit h
    simp [inftyUnif, intDegree_inv, intDegree_X] at this
  · have hab' : (X⁻¹ : RatFunc k) = a * b := congrArg Subtype.val hab
    have ha0 : (a : RatFunc k) ≠ 0 := by
      intro h; rw [h, zero_mul] at hab'; exact inv_ne_zero hX hab'
    have hb0 : (b : RatFunc k) ≠ 0 := by
      intro h; rw [h, mul_zero] at hab'; exact inv_ne_zero hX hab'
    have := congrArg intDegree hab'
    rw [intDegree_inv, intDegree_X, intDegree_mul ha0 hb0] at this
    have ha := mem_inftyRing.1 a.2
    have hb := mem_inftyRing.1 b.2
    rcases (show (a : RatFunc k).intDegree = 0 ∨ (b : RatFunc k).intDegree = 0 by omega) with h | h
    · exact Or.inl (isUnit_of_intDegree_eq_zero ha0 h)
    · exact Or.inr (isUnit_of_intDegree_eq_zero hb0 h)

theorem intDegree_X_pow (n : ℕ) : ((X : RatFunc k) ^ n).intDegree = n := by
  induction n with
  | zero => simp [intDegree_one]
  | succ n ih =>
    rw [pow_succ, intDegree_mul (pow_ne_zero _ X_ne_zero) X_ne_zero, ih, intDegree_X]; push_cast; ring

theorem inftyRing_hasUnitMulPow : IsDiscreteValuationRing.HasUnitMulPowIrreducibleFactorization
    (inftyRing k) := by
  refine ⟨inftyUnif, irreducible_inftyUnif, fun {f} hf => ?_⟩
  have hf' : (f : RatFunc k) ≠ 0 := fun h => hf (Subtype.ext h)
  have hd := mem_inftyRing.1 f.2
  obtain ⟨n, hn⟩ : ∃ n : ℕ, (f : RatFunc k).intDegree = -n := ⟨(-(f : RatFunc k).intDegree).toNat, by omega⟩
  refine ⟨n, ?_⟩
  have hu : ((X : RatFunc k) ^ n * f).intDegree = 0 := by
    rw [intDegree_mul (pow_ne_zero _ X_ne_zero) hf', intDegree_X_pow, hn]; ring
  have hmem : (X : RatFunc k) ^ n * f ∈ inftyRing k := by rw [mem_inftyRing, hu]
  obtain ⟨u, hu'⟩ := isUnit_of_intDegree_eq_zero (f := ⟨_, hmem⟩)
    (mul_ne_zero (pow_ne_zero _ X_ne_zero) hf') hu
  refine ⟨u, Subtype.ext ?_⟩
  simp only [Subalgebra.coe_mul, Subalgebra.coe_pow, hu', inftyUnif]
  rw [← mul_assoc, ← mul_pow, inv_mul_cancel₀ X_ne_zero, one_pow, one_mul]

instance : IsDiscreteValuationRing (inftyRing k) :=
  IsDiscreteValuationRing.ofHasUnitMulPowIrreducibleFactorization inftyRing_hasUnitMulPow

theorem poly_div_X_pow_mem (p : k[X]) {n : ℕ} (hn : p.natDegree ≤ n) :
    algebraMap k[X] (RatFunc k) p / X ^ n ∈ inftyRing k := by
  rw [mem_inftyRing]
  by_cases hp : p = 0
  · simp [hp, intDegree_zero]
  rw [div_eq_mul_inv, intDegree_mul (by simpa using hp) (inv_ne_zero (pow_ne_zero _ X_ne_zero)),
    intDegree_inv, intDegree_X_pow, intDegree_polynomial]
  omega

instance : IsFractionRing (inftyRing k) (RatFunc k) :=
  IsFractionRing.of_field _ _ fun z => by
    set n := max z.num.natDegree z.denom.natDegree
    refine ⟨⟨_, poly_div_X_pow_mem z.num (le_max_left _ _ : _ ≤ n)⟩,
      ⟨_, poly_div_X_pow_mem z.denom (le_max_right _ _ : _ ≤ n)⟩, ?_⟩
    change z = (algebraMap k[X] (RatFunc k) z.num / X ^ n) /
      (algebraMap k[X] (RatFunc k) z.denom / X ^ n)
    rw [div_div_div_cancel_right₀ (pow_ne_zero _ X_ne_zero), num_div_denom]

theorem intDegree_div_poly {p q : k[X]} (hp : p ≠ 0) (hq : q ≠ 0) :
    (algebraMap k[X] (RatFunc k) p / algebraMap k[X] (RatFunc k) q).intDegree =
      (p.natDegree : ℤ) - q.natDegree := by
  rw [div_eq_mul_inv, intDegree_mul (by simpa using hp) (inv_ne_zero (by simpa using hq)),
    intDegree_inv, intDegree_polynomial, intDegree_polynomial]; ring

/-- Every function regular at infinity is a constant plus a function vanishing there. -/
theorem exists_sub_C_intDegree_neg (f : RatFunc k) (hf : f.intDegree ≤ 0) :
    ∃ c : k, f - C c = 0 ∨ (f - C c).intDegree < 0 := by
  by_cases hf0 : f = 0
  · exact ⟨0, Or.inl (by simp [hf0])⟩
  by_cases h0 : f.intDegree < 0
  · exact ⟨0, by simp [h0]⟩
  have hdeg : f.num.natDegree = f.denom.natDegree := by
    have : f.intDegree = 0 := by omega
    unfold intDegree at this; omega
  have hden := f.denom_ne_zero
  have hnum0 : f.num ≠ 0 := num_ne_zero hf0
  have hlc : f.denom.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.2 hden
  refine ⟨f.num.leadingCoeff / f.denom.leadingCoeff, ?_⟩
  set c := f.num.leadingCoeff / f.denom.leadingCoeff with hc
  have hc0 : c ≠ 0 := div_ne_zero (leadingCoeff_ne_zero.2 hnum0) hlc
  have hf' : f - C c = algebraMap k[X] (RatFunc k) (f.num - Polynomial.C c * f.denom) /
      algebraMap k[X] (RatFunc k) f.denom := by
    rw [map_sub, sub_div, map_mul, mul_div_assoc, div_self (by simpa using hden), mul_one,
      num_div_denom, algebraMap_C]
  by_cases hz : f.num - Polynomial.C c * f.denom = 0
  · left; rw [hf', hz, map_zero, zero_div]
  right
  rw [hf', intDegree_div_poly hz hden]
  have hd2 : (Polynomial.C c * f.denom).degree = f.num.degree := by
    rw [degree_C_mul hc0, degree_eq_natDegree hden, degree_eq_natDegree hnum0, hdeg]
  have hl2 : (Polynomial.C c * f.denom).leadingCoeff = f.num.leadingCoeff := by
    rw [leadingCoeff_mul, leadingCoeff_C, hc, div_mul_cancel₀ _ hlc]
  have hlt := degree_sub_lt hd2.symm hnum0 hl2.symm
  have : (f.num - Polynomial.C c * f.denom).natDegree < f.num.natDegree :=
    natDegree_lt_natDegree hz hlt
  omega

theorem sub_algebraMap_mem (p : Ideal (inftyRing k)) [p.IsPrime] (hp : p ≠ ⊥)
    (f : inftyRing k) : ∃ c : k, f - algebraMap k (inftyRing k) c ∈ p := by
  have hmax : p = IsLocalRing.maximalIdeal (inftyRing k) :=
    IsLocalRing.eq_maximalIdeal (Ideal.IsPrime.isMaximal inferInstance hp)
  obtain ⟨c, hc⟩ := exists_sub_C_intDegree_neg (f : RatFunc k) (mem_inftyRing.1 f.2)
  refine ⟨c, ?_⟩
  rw [hmax, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
  have hval : ((f - algebraMap k (inftyRing k) c : inftyRing k) : RatFunc k) = f - C c := by
    simp [RatFunc.algebraMap_eq_C]
  intro hu
  have h1 := intDegree_eq_zero_of_isUnit hu
  rw [hval] at h1
  rcases hc with h | h
  · have h0 : f - algebraMap k (inftyRing k) c = 0 := Subtype.ext (by rw [hval, h]; rfl)
    rw [h0] at hu
    exact not_isUnit_zero hu
  · omega

instance (p : Ideal (inftyRing k)) [p.IsPrime] [Fact (p ≠ ⊥)] :
    Module.Finite k (inftyRing k ⧸ p) := by
  refine Module.Finite.of_surjective ((Ideal.Quotient.mkₐ k p).toLinearMap.comp
    (Algebra.linearMap k (inftyRing k))) fun q => ?_
  obtain ⟨f, rfl⟩ := Ideal.Quotient.mk_surjective q
  obtain ⟨c, hc⟩ := sub_algebraMap_mem p (Fact.out) f
  refine ⟨c, ?_⟩
  change Ideal.Quotient.mk p (algebraMap k (inftyRing k) c) = Ideal.Quotient.mk p f
  rw [Ideal.Quotient.eq]
  simpa using p.neg_mem hc

end RatFunc
