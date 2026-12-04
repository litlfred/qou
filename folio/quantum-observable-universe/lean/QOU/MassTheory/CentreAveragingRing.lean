import Mathlib.Tactic

/-!
# QOU.MassTheory.CentreAveragingRing

The centre projection `E_Z` of the mass tower over a commutative ring (bean qou-nt06, M5 averaging
check; owner ruling 2026-12-04 1:08 PM ET: the averaging must be divided-power friendly).

On one channel block `M_J` (dimension `d`) the centre projection is `E(A) = (tr A / d) · 1`
(`QOU/MassTheory/CentreAveraging.lean`, over a field). This file asks what survives over a
commutative ring `R`, the setting of divided powers, where `d` need not be invertible.

* `tracial_eq_smul_trace`: every `R`-linear functional `φ` on `n × n` matrices with
  `φ (A * B) = φ (B * A)` is `φ (E₁₁) · trace`. So conjugation averaging has no freedom: it is the
  trace, up to one scalar.
* `isUnit_card_of_tracial_state`: if such a `φ` also has `φ 1 = 1`, then `d = card n` is a unit
  of `R`. So a normalised conjugation average (an expectation onto the scalars) exists on a block
  **exactly when** `d` is invertible in `R`; `avgR` below is that average.
* `avgR_conj`, `avgR_one`, `trace_avgR`: the average over `R` with `d` a unit is conjugation
  invariant, unital and trace preserving.
* `avgR_central_smul`: a central element `z • 1` passes through, hence so does every divided
  power `γₘ(z)` that exists in `R` (`R`-linearity); no further condition.
* `chart_cleared`: the chart `x = (Σ w t)² / (Σ w d · Σ w t²/d)` equals a quotient of two
  elements built from `w, t, d` by ring operations only (no division by any `d_J`). So the chart
  is defined over `R[1/D]` for one element `D`, without inverting the block dimensions.

Human statement (lean-semantic-equivalent ruling): *a block average that is invariant under
conjugation and fixes the identity exists on a block of dimension d over R if and only if d is a
unit in R; when it exists it is the normalised trace. Divided powers of the twist always pass
through it. The fidelity chart itself needs only one denominator, D.*

Ref: [ghj1989] F. Goodman, P. de la Harpe, V. F. R. Jones, Coxeter graphs and towers of
algebras, MSRI Publ. 14, Springer (1989), Ch. 2 (conditional expectations onto centres).
-/

namespace QOU.MassTheory.CentreAveragingRing

open Matrix

variable {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]

/-- A tracial linear functional vanishes on off-diagonal matrix units. -/
theorem tracial_single_offdiag (φ : Matrix n n R →ₗ[R] R)
    (hφ : ∀ A B : Matrix n n R, φ (A * B) = φ (B * A)) {i j : n} (hij : i ≠ j) :
    φ (single i j 1) = 0 := by
  have h := hφ (single i j (1 : R)) (single j j 1)
  rw [single_mul_single_same, mul_one] at h
  rw [h, single_mul_single_of_ne (1 : R) j j i (Ne.symm hij) 1, map_zero]

/-- A tracial linear functional takes the same value on every diagonal matrix unit. -/
theorem tracial_single_diag (φ : Matrix n n R →ₗ[R] R)
    (hφ : ∀ A B : Matrix n n R, φ (A * B) = φ (B * A)) (i j : n) :
    φ (single i i 1) = φ (single j j 1) := by
  have h := hφ (single i j (1 : R)) (single j i 1)
  rwa [single_mul_single_same, single_mul_single_same, mul_one] at h

/-- **Uniqueness**: every tracial linear functional is a scalar multiple of the trace. -/
theorem tracial_eq_smul_trace (φ : Matrix n n R →ₗ[R] R)
    (hφ : ∀ A B : Matrix n n R, φ (A * B) = φ (B * A)) (i₀ : n) (A : Matrix n n R) :
    φ A = φ (single i₀ i₀ 1) * A.trace := by
  conv_lhs => rw [matrix_eq_sum_single A]
  rw [map_sum, Matrix.trace, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_sum, Finset.sum_eq_single i]
  · rw [show single i i (A i i) = A i i • single i i (1 : R) by
        rw [smul_single, smul_eq_mul, mul_one], map_smul, smul_eq_mul,
      tracial_single_diag φ hφ i i₀, mul_comm, Matrix.diag_apply]
  · intro j _ hji
    rw [show single i j (A i j) = A i j • single i j (1 : R) by
        rw [smul_single, smul_eq_mul, mul_one], map_smul,
      tracial_single_offdiag φ hφ (Ne.symm hji), smul_zero]
  · intro h; exact absurd (Finset.mem_univ i) h

/-- **Existence forces invertibility**: a tracial state (`φ 1 = 1`) on `n × n` matrices over `R`
exists only if the block dimension `card n` is a unit of `R`. -/
theorem isUnit_card_of_tracial_state [Nonempty n] (φ : Matrix n n R →ₗ[R] R)
    (hφ : ∀ A B : Matrix n n R, φ (A * B) = φ (B * A)) (h1 : φ 1 = 1) :
    IsUnit (Fintype.card n : R) := by
  obtain ⟨i₀⟩ := ‹Nonempty n›
  have h := tracial_eq_smul_trace φ hφ i₀ 1
  rw [h1, trace_one] at h
  exact isUnit_of_mul_eq_one_right _ _ h.symm

/-- The block average over `R`, given an inverse `dinv` of the block dimension. -/
def avgR (dinv : R) (A : Matrix n n R) : Matrix n n R :=
  (A.trace * dinv) • (1 : Matrix n n R)

/-- Conjugate words have the same average, over any commutative ring. -/
theorem avgR_conj (dinv : R) (A P : Matrix n n R) (hP : IsUnit P.det) :
    avgR dinv (P * A * P⁻¹) = avgR dinv A := by
  unfold avgR
  rw [Matrix.trace_mul_cycle, Matrix.nonsing_inv_mul _ hP, Matrix.one_mul]

/-- With `dinv` an inverse of the block dimension, the average fixes the identity. -/
theorem avgR_one (dinv : R) (hd : (Fintype.card n : R) * dinv = 1) :
    avgR dinv (1 : Matrix n n R) = 1 := by
  simp [avgR, trace_one, hd]

/-- With `dinv` an inverse of the block dimension, the average preserves the trace. -/
theorem trace_avgR (dinv : R) (hd : (Fintype.card n : R) * dinv = 1) (A : Matrix n n R) :
    (avgR dinv A).trace = A.trace := by
  simp only [avgR, trace_smul, trace_one, smul_eq_mul]
  rw [mul_assoc, mul_comm dinv, hd, mul_one]

/-- Central elements pass through the average; by `R`-linearity so does every divided power
`γₘ(z) • 1` of the twist that exists in `R`. -/
theorem avgR_central_smul (dinv c : R) (A : Matrix n n R) :
    avgR dinv ((c • (1 : Matrix n n R)) * A) = c • avgR dinv A := by
  simp only [avgR, Matrix.smul_mul, Matrix.one_mul, trace_smul, smul_eq_mul, smul_smul]
  ring_nf

/-- **The chart needs no division by the block dimensions.** For channel data `w, t, d` over a
finite index set, with every `d i` invertible in a field `K`,
`(Σ w t)² / ((Σ w d) · Σ w t²/d)` equals `N / D` with
`N = (Σ w t)² · Π d` and `D = (Σ w d) · Σᵢ wᵢ tᵢ² Π_{j ≠ i} dⱼ`, both ring expressions. -/
theorem chart_cleared {K : Type*} [Field K] {ι : Type*} [DecidableEq ι] (s : Finset ι)
    (w d t : ι → K) (hd : ∀ i ∈ s, d i ≠ 0) :
    (∑ i ∈ s, w i * t i) ^ 2 / ((∑ i ∈ s, w i * d i) * ∑ i ∈ s, w i * t i ^ 2 / d i) =
      ((∑ i ∈ s, w i * t i) ^ 2 * ∏ j ∈ s, d j) /
        ((∑ i ∈ s, w i * d i) * ∑ i ∈ s, w i * t i ^ 2 * ∏ j ∈ s.erase i, d j) := by
  have hP : (∏ j ∈ s, d j) ≠ 0 := Finset.prod_ne_zero_iff.mpr hd
  have key : (∑ i ∈ s, w i * t i ^ 2 / d i) * ∏ j ∈ s, d j =
      ∑ i ∈ s, w i * t i ^ 2 * ∏ j ∈ s.erase i, d j := by
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [← Finset.mul_prod_erase s d hi]
    field_simp [hd i hi]
  rw [← key, ← mul_div_mul_right _ _ hP]
  ring_nf

/-! ### What the bound `x ≤ 1` does to N20 and N25

On the centre chart the fidelity `x_k = 1/R̂_k` satisfies `0 < x_k ≤ 1`
(`CentreAveraging.channel_cauchy_schwarz`). The slot factors are `1 + x q^{-(2m+1)}` (exclusion)
and `(1 - x q^{-(2m+1)})⁻¹` (boson), with `q > 1`. The lemma below shows that on `0 ≤ x ≤ 1` the
bosonic factor is positive too, so positivity of the slot product on the fugacities the chart
actually produces does not single out exclusion: N20 bites only for fugacities `x ≥ q`. -/

/-- For `q > 1`, `x ≤ 1` and every `m`, the bosonic slot factor `1 - x q^{-(2m+1)}` is
positive. -/
theorem boson_slot_factor_pos {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (q x : K) (hq : 1 < q) (hx1 : x ≤ 1) (m : ℕ) :
    0 < 1 - x * (q ^ (2 * m + 1))⁻¹ := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hpow : 1 < q ^ (2 * m + 1) := one_lt_pow₀ hq (by omega)
  have hinv : (q ^ (2 * m + 1))⁻¹ < 1 := inv_lt_one_of_one_lt₀ hpow
  have hinv0 : 0 ≤ (q ^ (2 * m + 1))⁻¹ := inv_nonneg.mpr (pow_pos hq0 _).le
  have : x * (q ^ (2 * m + 1))⁻¹ < 1 :=
    lt_of_le_of_lt (mul_le_of_le_one_left hinv0 hx1) hinv
  linarith

/-- The exclusion slot factor `1 + x q^{-(2m+1)}` is positive on the same range. -/
theorem exclusion_slot_factor_pos {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (q x : K) (hq : 1 < q) (hx0 : 0 ≤ x) (m : ℕ) :
    0 < 1 + x * (q ^ (2 * m + 1))⁻¹ := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have : 0 ≤ x * (q ^ (2 * m + 1))⁻¹ := mul_nonneg hx0 (inv_nonneg.mpr (pow_pos hq0 _).le)
  linarith

end QOU.MassTheory.CentreAveragingRing
