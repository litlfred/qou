import QOU.Core.ReebStepReadings

/-!
# QOU.Core.QuantumTorusWeights — the torus weights of the contact chart are forced by the q-determinant

`conj:reeb-u1-chart-swap` uses the torus weights `x : +½`, `y : −½` of the fundamental coordinates
"without deriving them for the quantum group", and `QOU.Core.ReebStepReadings.chart_coordinate_thermal`
takes the resulting weight `−1` of the chart coordinate `Z = y x⁻¹` as a premise.  This file derives
the weights from the q-determinant, for any `ℤ`-grading of an algebra carrying the generators of
`O_q(SL₂)`.

Let `a, b, c, d` be elements of a `ℤ`-graded `R`-algebra `A` (the Reeb weight grading of
`def:categorical-reeb-derivation`) with the q-determinant relation `a d − r (b c) = 1` for some
`r ∈ R`.  Let the two rows be homogeneous: `a, b` of weight `m` and `c, d` of weight `n` (the left
torus acts on the row index, which is what descends to `ℙ(V) = G_q / T_q`).  Then

1. `qdet_weights`: `m + n = 0`, so the rows have opposite weights.  Nothing about `q` or the other
   relations of `O_q(SL₂)` is used, only that the determinant is the unit.
2. `inv_mem_neg`: the inverse of an invertible homogeneous element of weight `m` has weight `−m`.
3. `chart_coordinate_weight`: if `a` is invertible, the chart coordinate `Z = c a⁻¹` has weight
   `−2m`.
4. `chart_coordinate_thermal_of_qdet`: in doubled units (`m = 1`, the generator `ξ` of the torus
   normalised to weight `1` on `x = a`) `Z` has doubled weight `−2`, true weight `−1`, and the
   thermal step multiplies it by `q²` with no further premise.
5. `qdet_weight_zero_trivial`: if `m = 0` then every generator has weight `0`, so the Reeb flow
   fixes the chart; a nontrivial flow needs `m ≠ 0`, and `m = ±1` is the choice of generator and of
   orientation (the orientation is the retired gauge N29).

What stays a premise: that the Coulomb exchange is carried by `Z`.
-/

set_option autoImplicit false

namespace QOU.Core.QuantumTorusWeights

open QOU.Core.ReebWeightGrading QOU.Core.ReebStepReadings DirectSum

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜]

/-- The unit lies in weight `0` only: if `1 ∈ 𝒜 i` then `i = 0`. -/
theorem one_mem_iff_zero [Nontrivial A] {i : ℤ} (h : (1 : A) ∈ 𝒜 i) : i = 0 := by
  by_contra hi
  have h1 : (decompose 𝒜 (1 : A) i : A) = 1 := decompose_of_mem_same 𝒜 h
  have h0 : (decompose 𝒜 (1 : A) i : A) = 0 :=
    decompose_of_mem_ne 𝒜 SetLike.GradedOne.one_mem (Ne.symm hi)
  exact one_ne_zero (h1.symm.trans h0)

/-- **The rows have opposite weights.** If `a, b ∈ 𝒜 m`, `c, d ∈ 𝒜 n` and
`a d − r (b c) = 1`, then `m + n = 0`. -/
theorem qdet_weights [Nontrivial A] {m n : ℤ} {a b c d : A} (r : R)
    (ha : a ∈ 𝒜 m) (hb : b ∈ 𝒜 m) (hc : c ∈ 𝒜 n) (hd : d ∈ 𝒜 n)
    (hdet : a * d - r • (b * c) = 1) : m + n = 0 := by
  have had : a * d ∈ 𝒜 (m + n) := SetLike.GradedMul.mul_mem ha hd
  have hbc : b * c ∈ 𝒜 (m + n) := SetLike.GradedMul.mul_mem hb hc
  have h1 : (1 : A) ∈ 𝒜 (m + n) := by
    rw [← hdet]; exact Submodule.sub_mem _ had (Submodule.smul_mem _ r hbc)
  exact one_mem_iff_zero 𝒜 h1

/-- The inverse of an invertible element of weight `m` has weight `−m`. -/
theorem inv_mem_neg {m : ℤ} {a a' : A} (ha : a ∈ 𝒜 m) (h1 : a * a' = 1) (h2 : a' * a = 1) :
    a' ∈ 𝒜 (-m) := by
  classical
  -- every component of `a'` outside weight `−m` is killed by `a`, and `a` is invertible
  have hcomp : ∀ k : ℤ, k ≠ -m → (decompose 𝒜 a' k : A) = 0 := by
    intro k hk
    have hk' : m + k ≠ 0 := by omega
    -- the weight `m + k` part of `a * a' = 1` is `a * a'_k`
    have hmul : (decompose 𝒜 (a * a') (m + k) : A) = a * (decompose 𝒜 a' k : A) := by
      exact DirectSum.coe_decompose_mul_add_of_left_mem 𝒜 ha
    have hzero : (decompose 𝒜 (a * a') (m + k) : A) = 0 := by
      rw [h1]; exact decompose_of_mem_ne 𝒜 SetLike.GradedOne.one_mem (Ne.symm hk')
    have : a * (decompose 𝒜 a' k : A) = 0 := hmul.symm.trans hzero
    calc (decompose 𝒜 a' k : A) = a' * (a * (decompose 𝒜 a' k : A)) := by
          rw [← mul_assoc, h2, one_mul]
      _ = 0 := by rw [this, mul_zero]
  have : a' = (decompose 𝒜 a' (-m) : A) := by
    conv_lhs => rw [← DirectSum.sum_support_decompose 𝒜 a']
    rw [Finset.sum_eq_single (-m)]
    · intro k _ hk; exact hcomp k hk
    · intro h; simp only [DFinsupp.mem_support_toFun, ne_eq, not_not] at h
      rw [h]; rfl
  rw [this]; exact SetLike.coe_mem _

/-- **The chart coordinate has weight `−2m`.** -/
theorem chart_coordinate_weight [Nontrivial A] {m n : ℤ} {a b c d a' : A} (r : R)
    (ha : a ∈ 𝒜 m) (hb : b ∈ 𝒜 m) (hc : c ∈ 𝒜 n) (hd : d ∈ 𝒜 n)
    (hdet : a * d - r • (b * c) = 1) (h1 : a * a' = 1) (h2 : a' * a = 1) :
    c * a' ∈ 𝒜 (-2 * m) := by
  have hmn := qdet_weights 𝒜 r ha hb hc hd hdet
  have hn : n = -m := by omega
  have := SetLike.GradedMul.mul_mem hc (inv_mem_neg 𝒜 ha h1 h2)
  convert this using 2; omega

/-- **The thermal step on the chart coordinate, from the q-determinant alone.**  With the torus
generator normalised to doubled weight `1` on `a`, the chart coordinate `Z = c a⁻¹` satisfies
`φ_{q⁻¹} Z = q² Z`, the weight `wick_return_eq_thermal` needs. -/
theorem chart_coordinate_thermal_of_qdet [Nontrivial A] {n : ℤ} {a b c d a' : A} (r : R)
    (qU : Rˣ) (ha : a ∈ 𝒜 1) (hb : b ∈ 𝒜 1) (hc : c ∈ 𝒜 n) (hd : d ∈ 𝒜 n)
    (hdet : a * d - r • (b * c) = 1) (h1 : a * a' = 1) (h2 : a' * a = 1) :
    step 𝒜 qU⁻¹ (c * a') = ((qU : R) ^ 2) • (c * a') := by
  have hmn := qdet_weights 𝒜 r ha hb hc hd hdet
  have hc' : c ∈ 𝒜 (-1) := by convert hc using 2; omega
  exact chart_coordinate_thermal 𝒜 qU hc' (by simpa using inv_mem_neg 𝒜 ha h1 h2)

/-- With `m = 0` every generator has weight `0`: the Reeb flow fixes them. -/
theorem qdet_weight_zero_trivial [Nontrivial A] {n : ℤ} {a b c d : A} (r : R)
    (ha : a ∈ 𝒜 0) (hb : b ∈ 𝒜 0) (hc : c ∈ 𝒜 n) (hd : d ∈ 𝒜 n)
    (hdet : a * d - r • (b * c) = 1) (u : Rˣ) :
    step 𝒜 u c = c ∧ step 𝒜 u d = d := by
  have hmn := qdet_weights 𝒜 r ha hb hc hd hdet
  have hn : n = 0 := by omega
  subst hn
  constructor <;>
  · rw [step_apply, stepMap_of_mem 𝒜 _ ‹_›]; simp

end QOU.Core.QuantumTorusWeights

#print axioms QOU.Core.QuantumTorusWeights.one_mem_iff_zero
#print axioms QOU.Core.QuantumTorusWeights.qdet_weights
#print axioms QOU.Core.QuantumTorusWeights.inv_mem_neg
#print axioms QOU.Core.QuantumTorusWeights.chart_coordinate_weight
#print axioms QOU.Core.QuantumTorusWeights.chart_coordinate_thermal_of_qdet
#print axioms QOU.Core.QuantumTorusWeights.qdet_weight_zero_trivial
