import HeckeTemperleyLieb.OcneanuWeight

/-!
# The Ocneanu weight is the Wenzl Schur element in hook-content form

Work item `qou-68e1`. `ocneanuWeight q z μ` is defined cell by cell, with numerator factor
`q^{2i}(q² − 1 − qz) + q^{2j+1} z` at the cell `(i, j)`. Writing `Q = q²`, `A = q² − 1 − qz`,
`B = qz` and `c(i, j) = j − i` for the content, each factor is `Q^i (A + B·Q^{c})`, so over any
field with `q ≠ 0`, for **every** `z`,

  `ocneanuWeight q z μ = Q^{n(μ)} · ∏_{x ∈ μ} (A + B·Q^{c(x)}) / ∏_{x ∈ μ} (Q^{h(x)} − 1)`,

with `n(μ) = Σ_{(i,j) ∈ μ} i` and `h` the hook length. When `A ≠ 0` this is
`A^{|μ|} · Q^{n(μ)} ∏_x (1 − X·Q^{c(x)}) / ∏_x (Q^{h(x)} − 1)` with `X = −B/A`: Wenzl's Schur
element `s_{μ,X}(Q)` (Wenzl 1988; Macdonald 1995 §I.3 ex. 1), up to the factor `(−A)^{|μ|}` that
turns `1 − Q^h` into `Q^h − 1`.

* `ocneanuNumerator_eq_hookContent`: the numerator identity, cell by cell.
* `ocneanuWeight_eq_hookContent`: the weight in hook-content form.
* `ocneanuWeight_eq_wenzlSchur`: the `X`-form, for `A ≠ 0`.

Generic `[Field F]`; no ordering, no `ℝ`.
-/

namespace QOU.SchurWeyl

open YoungDiagram

variable {F : Type*} [Field F]

/-- `n(μ) = Σ_{(i, j) ∈ μ} i`. -/
def rowIndexSum (μ : YoungDiagram) : ℕ := ∑ c ∈ μ.cells, c.1

/-- The content `c(i, j) = j − i` of a cell. -/
def cellContentZ (c : ℕ × ℕ) : ℤ := (c.2 : ℤ) - (c.1 : ℤ)

theorem cell_factor (q z : F) (hq : q ≠ 0) (c : ℕ × ℕ) :
    q ^ (2 * c.1) * (q ^ 2 - 1 - q * z) + q ^ (2 * c.2 + 1) * z
      = (q ^ 2) ^ c.1 * ((q ^ 2 - 1 - q * z) + q * z * (q ^ 2) ^ cellContentZ c) := by
  have hQ : (q ^ 2 : F) ≠ 0 := pow_ne_zero 2 hq
  have hz : (q ^ 2) ^ c.1 * (q ^ 2) ^ cellContentZ c = (q ^ 2) ^ c.2 := by
    rw [← zpow_natCast, ← zpow_add₀ hQ, cellContentZ]
    rw [show ((c.1 : ℕ) : ℤ) + ((c.2 : ℤ) - (c.1 : ℤ)) = (c.2 : ℤ) by ring, zpow_natCast]
  calc q ^ (2 * c.1) * (q ^ 2 - 1 - q * z) + q ^ (2 * c.2 + 1) * z
      = (q ^ 2) ^ c.1 * (q ^ 2 - 1 - q * z) + q * z * (q ^ 2) ^ c.2 := by
        ring
    _ = (q ^ 2) ^ c.1 * (q ^ 2 - 1 - q * z)
          + q * z * ((q ^ 2) ^ c.1 * (q ^ 2) ^ cellContentZ c) := by rw [hz]
    _ = _ := by ring

/-- **The numerator in hook-content form.** -/
theorem ocneanuNumerator_eq_hookContent (q z : F) (hq : q ≠ 0) (μ : YoungDiagram) :
    ∏ c ∈ μ.cells, (q ^ (2 * c.1) * (q ^ 2 - 1 - q * z) + q ^ (2 * c.2 + 1) * z)
      = (q ^ 2) ^ rowIndexSum μ
          * ∏ c ∈ μ.cells, ((q ^ 2 - 1 - q * z) + q * z * (q ^ 2) ^ cellContentZ c) := by
  rw [Finset.prod_congr rfl fun c _ => cell_factor q z hq c, Finset.prod_mul_distrib,
    Finset.prod_pow_eq_pow_sum, rowIndexSum]

/-- **The Ocneanu weight in hook-content form**, at every `z`. -/
theorem ocneanuWeight_eq_hookContent (q z : F) (hq : q ≠ 0) (μ : YoungDiagram) :
    ocneanuWeight q z μ
      = (q ^ 2) ^ rowIndexSum μ
          * (∏ c ∈ μ.cells, ((q ^ 2 - 1 - q * z) + q * z * (q ^ 2) ^ cellContentZ c))
          / ∏ c ∈ μ.cells, ((q ^ 2) ^ hookLength μ c - 1) := by
  rw [ocneanuWeight_eq_div, ocneanuNumerator_eq_hookContent q z hq]
  congr 1
  exact Finset.prod_congr rfl fun c _ => by rw [pow_mul]

/-- **Wenzl's Schur element.** For `A = q² − 1 − qz ≠ 0` and `X = −qz/A`, the weight is
`A^{|μ|} Q^{n(μ)} ∏ (1 − X Q^{c}) / ∏ (Q^{h} − 1)`. -/
theorem ocneanuWeight_eq_wenzlSchur (q z : F) (hq : q ≠ 0) (hA : q ^ 2 - 1 - q * z ≠ 0)
    (μ : YoungDiagram) :
    ocneanuWeight q z μ
      = (q ^ 2 - 1 - q * z) ^ μ.cells.card * (q ^ 2) ^ rowIndexSum μ
          * (∏ c ∈ μ.cells, (1 - (-(q * z) / (q ^ 2 - 1 - q * z)) * (q ^ 2) ^ cellContentZ c))
          / ∏ c ∈ μ.cells, ((q ^ 2) ^ hookLength μ c - 1) := by
  rw [ocneanuWeight_eq_hookContent q z hq]
  have hcell : ∀ c ∈ μ.cells, (q ^ 2 - 1 - q * z) + q * z * (q ^ 2) ^ cellContentZ c
      = (q ^ 2 - 1 - q * z)
          * (1 - (-(q * z) / (q ^ 2 - 1 - q * z)) * (q ^ 2) ^ cellContentZ c) := by
    intro c _
    field_simp
    ring
  rw [Finset.prod_congr rfl hcell, Finset.prod_mul_distrib, Finset.prod_const]
  ring

end QOU.SchurWeyl
