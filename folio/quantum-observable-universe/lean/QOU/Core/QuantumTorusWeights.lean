import Mathlib.RingTheory.GradedAlgebra.Basic

/-!
# QOU.Core.QuantumTorusWeights — the torus weights of the contact chart are forced by the q-determinant

`prop:reeb-u1-chart-swap` uses the torus weights `x : +½`, `y : −½` of the fundamental coordinates
"without deriving them for the quantum group", and `QOU.Core.ReebStepReadings.chart_coordinate_thermal`
takes the resulting weight `−1` of the chart coordinate `Z = y x⁻¹` as a premise.  This file derives
the weights from the q-determinant, for any `ℤ`-grading of an algebra carrying the generators of
`O_q(SL₂)`.

Let `a, b, c, d` be elements of a `ℤ`-graded `R`-algebra `A` (the Reeb weight grading of
`def:categorical-reeb-derivation`) with the q-determinant relation `a d − ρ (b c) = 1` for some
`ρ` of weight `0` (for `O_q(SL₂)`, `ρ = q`).  Let the two rows be homogeneous: `a, b` of weight `m` and `c, d` of weight `n` (the left
torus acts on the row index, which is what descends to `ℙ(V) = G_q / T_q`).  Then

1. `qdet_weights`: `m + n = 0`, so the rows have opposite weights.  Nothing about `q` or the other
   relations of `O_q(SL₂)` is used, only that the determinant is the unit.
2. `inv_mem_neg`: the inverse of an invertible homogeneous element of weight `m` has weight `−m`.
3. `chart_coordinate_weight`: if `a` is invertible, the chart coordinate `Z = c a⁻¹` has weight
   `−2m`.
4. `chart_coordinate_weight_doubled`: in doubled units (`m = 1`, the Cartan generator `ξ` of the
   torus normalised to weight `1` on `x = a`) `c` and `a⁻¹` have weight `−1` each, which are exactly
   the hypotheses of `QOU.Core.ReebStepReadings.chart_coordinate_thermal`; so the thermal step
   multiplies `Z` by `q²` with no weight premise.  The grading here is the left torus weight `ℓ`.
   The thermal step reads `(ℓ + r)/2` (`def:reeb-thermal-circle`), and `Z` has right weight `r = 0`,
   so its thermal weight is `ℓ/2 = −1`.
5. `qdet_weight_zero`: if `m = 0` then `c, d` have weight `0` too, so the whole chart has weight `0`
   and the Reeb flow fixes it; a nontrivial flow needs `m ≠ 0`, and `m = ±1` is the choice of
   generator and of orientation (the orientation is the retired gauge N29).

The grading is any `GradedRing` by subgroups (so it covers the Reeb weight grading of
`QOU.Core.ReebWeightGrading` by `R`-submodules); the q-determinant is the volume form `Λ²V ≅ 𝟙`
of the axioms (`prop:transcription-fibre-rank-two`).

What stays a premise: that the Coulomb exchange is carried by `Z`.
-/

set_option autoImplicit false

namespace QOU.Core.QuantumTorusWeights

open DirectSum

variable {A σ : Type*} [Ring A] [SetLike σ A] [AddSubgroupClass σ A]
variable (𝒜 : ℤ → σ) [GradedRing 𝒜]

/-- The unit lies in weight `0` only: if `1 ∈ 𝒜 i` then `i = 0`. -/
theorem one_mem_iff_zero [Nontrivial A] {i : ℤ} (h : (1 : A) ∈ 𝒜 i) : i = 0 := by
  by_contra hi
  have h1 : (decompose 𝒜 (1 : A) i : A) = 1 := decompose_of_mem_same 𝒜 h
  have h0 : (decompose 𝒜 (1 : A) i : A) = 0 :=
    decompose_of_mem_ne 𝒜 SetLike.GradedOne.one_mem (Ne.symm hi)
  exact one_ne_zero (h1.symm.trans h0)

/-- **The rows have opposite weights.** If `a, b ∈ 𝒜 m`, `c, d ∈ 𝒜 n` and
`a d − ρ (b c) = 1` with `ρ` of weight `0`, then `m + n = 0`. -/
theorem qdet_weights [Nontrivial A] {m n : ℤ} {a b c d : A} (ρ : A) (hρ : ρ ∈ 𝒜 0)
    (ha : a ∈ 𝒜 m) (hb : b ∈ 𝒜 m) (hc : c ∈ 𝒜 n) (hd : d ∈ 𝒜 n)
    (hdet : a * d - ρ * (b * c) = 1) : m + n = 0 := by
  have had : a * d ∈ 𝒜 (m + n) := SetLike.GradedMul.mul_mem ha hd
  have hbc : b * c ∈ 𝒜 (m + n) := SetLike.GradedMul.mul_mem hb hc
  have h1 : (1 : A) ∈ 𝒜 (m + n) := by
    rw [← hdet]
    have hr : ρ * (b * c) ∈ 𝒜 (m + n) := by
      have := SetLike.GradedMul.mul_mem hρ hbc
      simpa using this
    exact sub_mem had hr
  exact one_mem_iff_zero 𝒜 h1

/-- The inverse of an invertible element of weight `m` has weight `−m`. -/
theorem inv_mem_neg {m : ℤ} {a a' : A} (ha : a ∈ 𝒜 m) (h1 : a * a' = 1) (h2 : a' * a = 1) :
    a' ∈ 𝒜 (-m) := by
  -- the weight `−m` component `b` of `a'` already inverts `a`
  set b : A := (decompose 𝒜 a' (-m) : A)
  have hab : a * b = 1 := by
    have h := DirectSum.coe_decompose_mul_add_of_left_mem 𝒜 (b := a') (j := -m) ha
    rw [h1, add_neg_cancel] at h
    rw [← h]; exact decompose_of_mem_same 𝒜 SetLike.GradedOne.one_mem
  have : a' = b := by rw [← mul_one a', ← hab, ← mul_assoc, h2, one_mul]
  rw [this]; exact SetLike.coe_mem _

/-- **The chart coordinate has weight `−2m`.** -/
theorem chart_coordinate_weight [Nontrivial A] {m n : ℤ} {a b c d a' : A} (ρ : A) (hρ : ρ ∈ 𝒜 0)
    (ha : a ∈ 𝒜 m) (hb : b ∈ 𝒜 m) (hc : c ∈ 𝒜 n) (hd : d ∈ 𝒜 n)
    (hdet : a * d - ρ * (b * c) = 1) (h1 : a * a' = 1) (h2 : a' * a = 1) :
    c * a' ∈ 𝒜 (-2 * m) := by
  have hmn := qdet_weights 𝒜 ρ hρ ha hb hc hd hdet
  have hn : n = -m := by omega
  have := SetLike.GradedMul.mul_mem hc (inv_mem_neg 𝒜 ha h1 h2)
  convert this using 2; omega

/-- **Doubled units.**  With the torus generator of weight `1` on `a`, the two factors of the chart
coordinate `Z = c a⁻¹` have weight `−1` each: the hypotheses of
`QOU.Core.ReebStepReadings.chart_coordinate_thermal`, which then gives `φ_{q⁻¹} Z = q² Z`. -/
theorem chart_coordinate_weight_doubled [Nontrivial A] {n : ℤ} {a b c d a' : A} (ρ : A) (hρ : ρ ∈ 𝒜 0)
    (ha : a ∈ 𝒜 1) (hb : b ∈ 𝒜 1) (hc : c ∈ 𝒜 n) (hd : d ∈ 𝒜 n)
    (hdet : a * d - ρ * (b * c) = 1) (h1 : a * a' = 1) (h2 : a' * a = 1) :
    c ∈ 𝒜 (-1) ∧ a' ∈ 𝒜 (-1) := by
  have hmn := qdet_weights 𝒜 ρ hρ ha hb hc hd hdet
  have hn : n = -1 := by omega
  exact ⟨hn ▸ hc, inv_mem_neg 𝒜 ha h1 h2⟩

/-- With `m = 0` the other row has weight `0` too. -/
theorem qdet_weight_zero [Nontrivial A] {n : ℤ} {a b c d : A} (ρ : A) (hρ : ρ ∈ 𝒜 0)
    (ha : a ∈ 𝒜 0) (hb : b ∈ 𝒜 0) (hc : c ∈ 𝒜 n) (hd : d ∈ 𝒜 n)
    (hdet : a * d - ρ * (b * c) = 1) : n = 0 := by
  have := qdet_weights 𝒜 ρ hρ ha hb hc hd hdet
  omega

end QOU.Core.QuantumTorusWeights

#print axioms QOU.Core.QuantumTorusWeights.one_mem_iff_zero
#print axioms QOU.Core.QuantumTorusWeights.qdet_weights
#print axioms QOU.Core.QuantumTorusWeights.inv_mem_neg
#print axioms QOU.Core.QuantumTorusWeights.chart_coordinate_weight
#print axioms QOU.Core.QuantumTorusWeights.chart_coordinate_weight_doubled
#print axioms QOU.Core.QuantumTorusWeights.qdet_weight_zero
