import HeckeTemperleyLieb.OcneanuWeight
import MathlibContrib.QuantumAlgebra.YoungDiagramCells

/-!
# The Ocneanu weight is the Wenzl Schur element in hook-content form

Work item `qou-68e1`. `ocneanuWeight q z μ` is defined cell by cell, with numerator factor
`q^{2i}(q² − 1 − qz) + q^{2j+1} z` at the cell `(i, j)`. Writing `Q = q²`, `A = q² − 1 − qz`,
`B = qz` and `c(i, j) = j − i` for the content, each factor is `Q^i (A + B·Q^{c})`, so for a unit
`q` of any commutative ring and for **every** `z`,

  `ocneanuWeight q z μ = Q^{n(μ)} · ∏_{x ∈ μ} (A + B·Q^{c(x)}) · (∏_{x ∈ μ} (Q^{h(x)} − 1))⁻¹`,

with `n(μ) = Σ_{(i,j) ∈ μ} i`, `h` the hook length and `⁻¹` the ring inverse used by
`ocneanuWeight`. When `A` is a unit this is
`A^{|μ|} · Q^{n(μ)} ∏_x (1 − X·Q^{c(x)}) · (∏_x (Q^{h(x)} − 1))⁻¹` with `X = −B·A⁻¹`: Wenzl's
Schur element `s_{μ,X}(Q)` (Wenzl 1988; Macdonald 1995 §I.3 ex. 1), up to the factor
`(−A)^{|μ|}` that turns `1 − Q^h` into `Q^h − 1`.

* `ocneanuNumerator_eq_hookContent`: the numerator identity, cell by cell.
* `ocneanuWeight_eq_hookContent`: the weight in hook-content form.
* `ocneanuWeight_eq_wenzlSchur`: the `X`-form, for a unit `A`.

Ring-first: `[CommRing R]`, `q` a unit (the content exponent `c = j − i` can be negative, so
`Q^{c}` is a power of the unit `u²`). No field, no ordering, no `ℝ`.
-/

namespace QOU.SchurWeyl

open YoungDiagram

variable {R : Type*} [CommRing R]

/-- `n(μ) = Σ_{(i, j) ∈ μ} i`. -/
def rowIndexSum (μ : YoungDiagram) : ℕ := ∑ c ∈ μ.cells, c.1

/-- The content `c(i, j) = j − i` of a cell. -/
@[deprecated QOU.MathlibExt.YoungDiagramCells.content (since := "2026-12-30")]
def cellContentZ (c : ℕ × ℕ) : ℤ := (c.2 : ℤ) - (c.1 : ℤ)

/-- `Q^{c} = (u²)^{c}` for an integer content `c`, as an element of `R`. -/
def qPowContent (u : Rˣ) (c : ℕ × ℕ) : R := ((u ^ 2 : Rˣ) ^ cellContentZ c : Rˣ)

theorem qPow_row_mul_content (u : Rˣ) (c : ℕ × ℕ) :
    ((u : R) ^ 2) ^ c.1 * qPowContent u c = ((u : R) ^ 2) ^ c.2 := by
  have h : (u ^ 2 : Rˣ) ^ (c.1 : ℤ) * (u ^ 2 : Rˣ) ^ cellContentZ c = (u ^ 2 : Rˣ) ^ (c.2 : ℤ) := by
    rw [← zpow_add, cellContentZ]
    congr 1
    ring
  have h' := congrArg (fun v : Rˣ => (v : R)) h
  simpa [qPowContent, zpow_natCast, Units.val_mul, Units.val_pow_eq_pow_val] using h'

theorem cell_factor (u : Rˣ) (z : R) (c : ℕ × ℕ) :
    (u : R) ^ (2 * c.1) * ((u : R) ^ 2 - 1 - u * z) + (u : R) ^ (2 * c.2 + 1) * z
      = ((u : R) ^ 2) ^ c.1 * (((u : R) ^ 2 - 1 - u * z) + u * z * qPowContent u c) := by
  have hz := qPow_row_mul_content u c
  calc (u : R) ^ (2 * c.1) * ((u : R) ^ 2 - 1 - u * z) + (u : R) ^ (2 * c.2 + 1) * z
      = ((u : R) ^ 2) ^ c.1 * ((u : R) ^ 2 - 1 - u * z) + u * z * ((u : R) ^ 2) ^ c.2 := by
        ring
    _ = ((u : R) ^ 2) ^ c.1 * ((u : R) ^ 2 - 1 - u * z)
          + u * z * (((u : R) ^ 2) ^ c.1 * qPowContent u c) := by rw [hz]
    _ = _ := by ring

/-- **The numerator in hook-content form.** -/
theorem ocneanuNumerator_eq_hookContent (u : Rˣ) (z : R) (μ : YoungDiagram) :
    ∏ c ∈ μ.cells, ((u : R) ^ (2 * c.1) * ((u : R) ^ 2 - 1 - u * z) + (u : R) ^ (2 * c.2 + 1) * z)
      = ((u : R) ^ 2) ^ rowIndexSum μ
          * ∏ c ∈ μ.cells, (((u : R) ^ 2 - 1 - u * z) + u * z * qPowContent u c) := by
  rw [Finset.prod_congr rfl fun c _ => cell_factor u z c, Finset.prod_mul_distrib,
    Finset.prod_pow_eq_pow_sum, rowIndexSum]

/-- **The Ocneanu weight in hook-content form**, at every `z`. -/
theorem ocneanuWeight_eq_hookContent (u : Rˣ) (z : R) (μ : YoungDiagram) :
    ocneanuWeight (u : R) z μ
      = ((u : R) ^ 2) ^ rowIndexSum μ
          * (∏ c ∈ μ.cells, (((u : R) ^ 2 - 1 - u * z) + u * z * qPowContent u c))
          * Ring.inverse (∏ c ∈ μ.cells, (((u : R) ^ 2) ^ hookLength μ c - 1)) := by
  rw [ocneanuWeight, ocneanuNumerator_eq_hookContent u z]
  congr 2
  exact Finset.prod_congr rfl fun c _ => by rw [pow_mul]

/-- **Wenzl's Schur element.** For `A = q² − 1 − qz` a unit and `X = −qz·A⁻¹`, the weight is
`A^{|μ|} Q^{n(μ)} ∏ (1 − X Q^{c}) · (∏ (Q^{h} − 1))⁻¹`. -/
theorem ocneanuWeight_eq_wenzlSchur (u : Rˣ) (z : R) (A : Rˣ)
    (hA : (A : R) = (u : R) ^ 2 - 1 - u * z) (μ : YoungDiagram) :
    ocneanuWeight (u : R) z μ
      = (A : R) ^ μ.cells.card * ((u : R) ^ 2) ^ rowIndexSum μ
          * (∏ c ∈ μ.cells, (1 - (-(u * z) * (A⁻¹ : Rˣ)) * qPowContent u c))
          * Ring.inverse (∏ c ∈ μ.cells, (((u : R) ^ 2) ^ hookLength μ c - 1)) := by
  rw [ocneanuWeight_eq_hookContent u z]
  have hinv : (A : R) * (A⁻¹ : Rˣ) = 1 := by rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  have hcell : ∀ c ∈ μ.cells, ((u : R) ^ 2 - 1 - u * z) + u * z * qPowContent u c
      = (A : R) * (1 - (-(u * z) * (A⁻¹ : Rˣ)) * qPowContent u c) := by
    intro c _
    rw [← hA]
    linear_combination (-(u * z) * qPowContent u c) * hinv
  rw [Finset.prod_congr rfl hcell, Finset.prod_mul_distrib, Finset.prod_const]
  ring

end QOU.SchurWeyl
