import HeckeTemperleyLieb.OcneanuWeightBranching
import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic

/-!
# Backing for `prop:y-lambda-cyclotomic-factorization`

Write `q = ť²` (so `Q = q² = ť⁴` and `z = q³/(q²+1) = ť⁶/(ť⁴+1)`), over a field `K` with `ť`
generic (`ť ≠ 0`, `ť⁴ + 1 ≠ 0`, `ť⁴` not a root of unity). For **every** Young diagram `λ`, of any
size `n` (in particular `n ∈ {2, 3, 4}`), the Jones–Markov weight
`y_λ = ocneanuWeight q z λ` is

  `y_λ = P_λ(ť) / Φ₈(ť)^n`,  `P_λ ∈ ℤ[ť]`,  `Φ₈ = cyclotomic 8 ℤ = ť⁴ + 1`.

`P_λ = 0` when `λ` has three or more rows; on the two-row shape `(a, b)` it is
`ť^{4b}(1 + ť⁴ + ⋯ + ť^{4(a−b)}) = s_λ(1, ť⁴)`.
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

variable {K : Type*} [Field K]

/-- **`prop:y-lambda-cyclotomic-factorization`.** -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/y-lambda-cyclotomic-factorization.md
theorem y_lambda_cyclotomic_factorization (t : K) (ht : t ≠ 0) (hΦ : t ^ 4 + 1 ≠ 0)
    (hgen : ∀ i : ℕ, 0 < i → (t ^ 4) ^ i ≠ 1) (μ : YoungDiagram) :
    ∃ P : Polynomial ℤ,
      ocneanuWeight (t ^ 2) ((t ^ 2) ^ 3 / ((t ^ 2) ^ 2 + 1)) μ =
        aeval t P / (aeval t (cyclotomic 8 ℤ)) ^ μ.cells.card := by
  have hq0 : t ^ 2 ≠ 0 := pow_ne_zero 2 ht
  have hq21 : (t ^ 2) ^ 2 + 1 ≠ 0 := by rw [← pow_mul]; exact hΦ
  rcases Nat.eq_zero_or_pos (μ.rowLen 2) with h2 | h2
  · -- two rows
    set a := μ.rowLen 0
    set b := μ.rowLen 1
    have hba : b ≤ a := μ.rowLen_anti 0 1 (by omega)
    have hμ := eq_twoRow_of_rowLen_two μ h2
    refine ⟨X ^ (4 * b) * ∑ i ∈ Finset.range (a - b + 1), X ^ (4 * i), ?_⟩
    rw [hμ, ocneanuWeight_conventionD_eq_schurPrincipal (t ^ 2) hq0 hq21, card_twoRow,
      schurPrincipal_twoRow _ (fun i hi => by rw [show ((t ^ 2) ^ 2) ^ i = (t ^ 4) ^ i by ring]; exact hgen i hi), cyclotomic_eight]
    simp only [map_mul, map_pow, map_sum, map_add, map_one, aeval_X]
    congr 1
    · rw [Finset.mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      ring
    · ring
  · -- three or more rows: weight zero
    refine ⟨0, ?_⟩
    rw [ocneanuWeight_conventionD_eq_zero_of_three_rows (t ^ 2) hq21 μ h2]
    simp

end QOU.MassTheory.Backing.YLambdaCyclotomicFactorization
