import HeckeTemperleyLieb.OcneanuWeightBranching
import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic

/-!
# Backing for `prop:y-lambda-cyclotomic-factorization`

Write `q = ť²` (so `Q = q² = ť⁴` and `z = q³/(q²+1) = ť⁶/(ť⁴+1)`), over a commutative ring `R`
with `ť` generic: `ť` a unit, `ť⁴ + 1` a unit, and `1 − ť^{4i}` a unit for every `i > 0` (over a
field: `ť ≠ 0`, `ť⁴ + 1 ≠ 0`, `ť⁴` not a root of unity). The Markov parameter is
`z = q³ · (q² + 1)⁻¹` with the inverse taken as a unit (`Ring.inverse`). For **every** Young
diagram `λ`, of any size `n` (in particular `n ∈ {2, 3, 4}`), the Jones–Markov weight
`y_λ = ocneanuWeight q z λ` satisfies

  `Φ₈(ť)^n · y_λ = P_λ(ť)`,  `P_λ ∈ ℤ[ť]`,  `Φ₈ = cyclotomic 8 ℤ = ť⁴ + 1`,

so `y_λ = P_λ(ť) / Φ₈(ť)^n` with `Φ₈(ť)` a unit. `P_λ = 0` when `λ` has three or more rows; on
the two-row shape `(a, b)` it is `ť^{4b}(1 + ť⁴ + ⋯ + ť^{4(a−b)}) = s_λ(1, ť⁴)`.
-/

namespace QOU.MassTheory.Backing.YLambdaCyclotomicFactorization

open QOU.SchurWeyl QOU.QBeta.WenzlWeight Polynomial

/-- A Young diagram with empty third row is the two-row diagram of its first two row lengths. -/
theorem eq_twoRow_of_rowLen_two (μ : YoungDiagram) (h2 : μ.rowLen 2 = 0) :
    μ = twoRow (μ.rowLen 0) (μ.rowLen 1) (μ.rowLen_anti 0 1 (by omega)) := by
  ext ⟨i, j⟩
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, mem_twoRow, YoungDiagram.mem_iff_lt_rowLen]
  constructor
  · intro hj
    rcases Nat.lt_or_ge i 2 with hi | hi
    · interval_cases i <;> simp [hj]
    · have := μ.rowLen_anti 2 i hi; omega
  · rintro (⟨rfl, h⟩ | ⟨rfl, h⟩) <;> exact h

/-- `Φ₈ = X⁴ + 1`. -/
theorem cyclotomic_eight : cyclotomic 8 ℤ = X ^ 4 + 1 := by
  have := cyclotomic_prime_pow_eq_geom_sum (R := ℤ) (p := 2) (n := 2) Nat.prime_two
  norm_num at this
  exact this

variable {K : Type*} [CommRing K]

/-- At `z = q³ (q² + 1)⁻¹`, a Young diagram with a third row has weight `0`: the cell `(2, 0)` has
content `−2` and its numerator factor `(q⁴ − q⁴)(q² + 1)⁻¹` vanishes. Over a commutative ring. -/
theorem weight_eq_zero_of_three_rows (q : K) (hq21 : IsUnit (q ^ 2 + 1)) (mu : YoungDiagram)
    (h : 0 < mu.rowLen 2) : ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) mu = 0 := by
  have hmem : (2, 0) ∈ mu.cells := by
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen]
    exact h
  rw [ocneanuWeight, Finset.prod_eq_zero hmem, zero_mul]
  have h20 := ocneanuNumFactor_conventionD_ring q hq21 2 0
  simp only at h20 ⊢
  rw [h20]
  ring

/-- **`prop:y-lambda-cyclotomic-factorization`.** -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/y-lambda-cyclotomic-factorization.md
theorem y_lambda_cyclotomic_factorization (t : K) (ht : IsUnit t) (hΦ : IsUnit (t ^ 4 + 1))
    (hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (t ^ 4) ^ i)) (μ : YoungDiagram) :
    ∃ P : Polynomial ℤ,
      (aeval t (cyclotomic 8 ℤ)) ^ μ.cells.card *
          ocneanuWeight (t ^ 2) ((t ^ 2) ^ 3 * Ring.inverse ((t ^ 2) ^ 2 + 1)) μ =
        aeval t P := by
  have hq0 : IsUnit (t ^ 2) := ht.pow 2
  have hq4 : (t ^ 2) ^ 2 + 1 = t ^ 4 + 1 := by ring
  have hq21 : IsUnit ((t ^ 2) ^ 2 + 1) := by rw [hq4]; exact hΦ
  have hΦt : aeval t (cyclotomic 8 ℤ) = t ^ 4 + 1 := by
    rw [cyclotomic_eight]; simp
  rcases Nat.eq_zero_or_pos (μ.rowLen 2) with h2 | h2
  · -- two rows
    set a := μ.rowLen 0
    set b := μ.rowLen 1
    have hba : b ≤ a := μ.rowLen_anti 0 1 (by omega)
    have hμ := eq_twoRow_of_rowLen_two μ h2
    refine ⟨X ^ (4 * b) * ∑ i ∈ Finset.range (a - b + 1), X ^ (4 * i), ?_⟩
    have hgen' : ∀ i : ℕ, 0 < i → IsUnit (1 - ((t ^ 2) ^ 2) ^ i) := fun i hi => by
      rw [show ((t ^ 2) ^ 2) ^ i = (t ^ 4) ^ i by ring]; exact hgen i hi
    rw [hμ, ocneanuWeight_conventionD_eq_schurPrincipal_ring (t ^ 2) hq0 hq21, card_twoRow,
      schurPrincipal_twoRow_ring _ hgen' hba, hΦt, ← hq4, QOU.QInteger.inverse_pow]
    have hu : ((t ^ 2) ^ 2 + 1) * Ring.inverse ((t ^ 2) ^ 2 + 1) = 1 :=
      Ring.mul_inverse_cancel _ hq21
    simp only [map_mul, map_pow, map_sum, aeval_X]
    rw [show ∀ x : K, ((t ^ 2) ^ 2 + 1) ^ (a + b) * (x * Ring.inverse ((t ^ 2) ^ 2 + 1) ^ (a + b))
        = x * (((t ^ 2) ^ 2 + 1) * Ring.inverse ((t ^ 2) ^ 2 + 1)) ^ (a + b) from
        fun x => by rw [mul_left_comm, ← mul_pow], hu, one_pow, mul_one]
    congr 1
    · ring
    · refine Finset.sum_congr rfl fun i _ => ?_
      ring
  · -- three or more rows: weight zero
    refine ⟨0, ?_⟩
    rw [weight_eq_zero_of_three_rows (t ^ 2) hq21 μ h2]
    simp

end QOU.MassTheory.Backing.YLambdaCyclotomicFactorization
