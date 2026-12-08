import MathlibExt.QBesselContiguityRecurrence
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Data.Nat.Choose.Basic

/-!
# The Hahn–Exton second-order `q`-difference equation, at the level of power series

`prop:hahn-exton-second-order-qdifference`. With `b = q^ν`, the generating function
`g(w) = ∑ c_k w^k` satisfies

    b·g(q²w) − (1 + b − w)·g(qw) + g(w) = 0                                   (⋆⋆)

as a formal power series exactly when its coefficients satisfy the first-order relation
`c_{k+1}(1 − q^{k+1})(1 − b q^{k+1}) = −q^k c_k`; and the Hahn–Exton coefficients
`c_k = (−1)^k q^{k(k−1)/2} / ((q;q)_k (bq;q)_k)` satisfy it. The coefficients are given
fraction-free, by `c_k · (q;q)_k (bq;q)_k = (−1)^k q^{k(k−1)/2}` with the Pochhammer
products units. Everything is over a commutative ring; `g(q w)` is `PowerSeries.rescale q g`.
-/

namespace QOU.Mass.HahnExton

open PowerSeries QBesselContiguityRecurrence

variable {K : Type*} [CommRing K]

/-- The left side of `(⋆⋆)` as a power series in `w`. -/
noncomputable def hahnExtonOp (b q : K) (g : K⟦X⟧) : K⟦X⟧ :=
  C b * rescale (q ^ 2) g - (C (1 + b) - X) * rescale q g + g

/-- The `w^{k+1}` coefficient of `(⋆⋆)`. -/
theorem coeff_succ_hahnExtonOp (b q : K) (c : ℕ → K) (k : ℕ) :
    coeff (k + 1) (hahnExtonOp b q (mk c))
      = ((1 - q ^ (k + 1)) * (1 - b * q * q ^ k)) * c (k + 1) + q ^ k * c k := by
  simp [hahnExtonOp, sub_mul, add_mul, coeff_rescale, coeff_succ_X_mul]
  ring

/-- The constant coefficient of `(⋆⋆)` vanishes identically. -/
theorem coeff_zero_hahnExtonOp (b q : K) (c : ℕ → K) :
    coeff 0 (hahnExtonOp b q (mk c)) = 0 := by
  have h0 : ∀ a : K, constantCoeff (rescale a (mk c)) = c 0 := by
    intro a
    rw [← coeff_zero_eq_constantCoeff_apply, coeff_rescale, coeff_mk]; simp
  simp [hahnExtonOp, sub_mul, add_mul, h0]

/-- **`(⋆⋆)` is equivalent to the first-order coefficient relation.** -/
theorem hahnExton_iff_first_order (b q : K) (c : ℕ → K) :
    hahnExtonOp b q (mk c) = 0 ↔
      ∀ k, c (k + 1) * ((1 - q ^ (k + 1)) * (1 - b * q * q ^ k)) = -q ^ k * c k := by
  constructor
  · intro h k
    have := coeff_succ_hahnExtonOp b q c k
    rw [h, map_zero] at this
    linear_combination -this
  · intro h
    ext n
    rcases n with _ | k
    · rw [coeff_zero_hahnExtonOp, map_zero]
    · rw [coeff_succ_hahnExtonOp, map_zero]
      linear_combination h k

/-- The Hahn–Exton coefficients satisfy the first-order relation. The coefficients are
    characterised fraction-free by `c_k · (q;q)_k (bq;q)_k = (−1)^k q^{k(k−1)/2}`. -/
theorem hahnExton_coeff_first_order (b q : K) (c : ℕ → K)
    (hunit : ∀ k, IsUnit (qPochhammer q q k * qPochhammer (b * q) q k))
    (hc : ∀ k, c k * (qPochhammer q q k * qPochhammer (b * q) q k)
      = (-1) ^ k * q ^ (k * (k - 1) / 2)) (k : ℕ) :
    c (k + 1) * ((1 - q ^ (k + 1)) * (1 - b * q * q ^ k)) = -q ^ k * c k := by
  have hk1 := hc (k + 1)
  have hk := hc k
  rw [qPochhammer_succ, qPochhammer_succ, Nat.triangle_succ] at hk1
  apply (hunit k).mul_right_cancel
  have e : q * q ^ k = q ^ (k + 1) := by ring
  rw [pow_add] at hk1
  linear_combination hk1 + q ^ k * hk

/-- **`prop:hahn-exton-second-order-qdifference`.** The Hahn–Exton generating function
    `g = ∑ c_k w^k` satisfies `(⋆⋆)`, and `(⋆⋆)` is equivalent to the first-order relation. -/
theorem hahn_exton_second_order (b q : K) (c : ℕ → K)
    (hunit : ∀ k, IsUnit (qPochhammer q q k * qPochhammer (b * q) q k))
    (hc : ∀ k, c k * (qPochhammer q q k * qPochhammer (b * q) q k)
      = (-1) ^ k * q ^ (k * (k - 1) / 2)) :
    hahnExtonOp b q (mk c) = 0 ∧
      (hahnExtonOp b q (mk c) = 0 ↔
        ∀ k, c (k + 1) * ((1 - q ^ (k + 1)) * (1 - b * q * q ^ k)) = -q ^ k * c k) :=
  ⟨(hahnExton_iff_first_order b q c).mpr (hahnExton_coeff_first_order b q c hunit hc),
    hahnExton_iff_first_order b q c⟩

end QOU.Mass.HahnExton
