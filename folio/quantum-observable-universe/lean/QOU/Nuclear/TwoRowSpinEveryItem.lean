import QOU.Nuclear.TwoRowContentSum

/-!
# Contents and spin on two-row shapes: every item in one theorem

`two_row_spin_every_item` states the three parts of the page
"two-row content sum and spin Casimir" together, for a unit `q` of a commutative ring:

* the operators `K`, `F`, `E` on vectors supported on `0, …, m`, and the scalar `C_m` by which
  `(q - q⁻¹)² F E + q K + q⁻¹ K⁻¹` acts;
* the relation between the content sum of a shape with at most two rows and `C_{a-b}`;
* over a domain, when `q` is not a root of unity, two shapes with at most two rows and equally
  many boxes and equal content sums are equal.

The shapes are Young diagrams, and the content sum is a sum over the cells.
-/

namespace QOU.Nuclear.TwoRowSpinDuality

open Finset QOU.Nuclear.TwoRowContentSum QOU.SchurWeyl

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The number of cells of a shape with at most two rows. -/
theorem card_cells_two_rows (μ : YoungDiagram) (h2 : μ.rowLen 2 = 0) :
    μ.cells.card = μ.rowLen 0 + μ.rowLen 1 := by
  rw [cells_eq_twoRow μ rfl rfl h2, card_union_of_disjoint (disjoint_rows _ _), card_map, card_map,
    card_range, card_range]

/-- **Two-row contents and spin.** -/
theorem two_row_spin_every_item :
    (∀ m : ℕ, (qp q 1 - qp q (-1)) * qnum q m = (qp q m - qp q (-(m : ℤ)) : R)) ∧
    (∀ (m : ℕ) (v : ℕ → R), Supported m v →
      (fun i => (qp q 1 - qp q (-1)) ^ 2 * Fop q m (Eop q v) i + qp q 1 * Kop q m v i
        + qp q (-1) * Kinv q m v i) = (qp q ((m : ℤ) + 1) + qp q (-((m : ℤ) + 1)) : R) • v) ∧
    (∀ μ : YoungDiagram, μ.rowLen 2 = 0 →
      (qp q 2 - 1) * ∑ c ∈ μ.cells, qp q (2 * cellContent c) + 1 + qp q (-2) =
        (qp q ((μ.rowLen 0 : ℤ) + μ.rowLen 1 - 1) * cas q (μ.rowLen 0 - μ.rowLen 1) : R)) ∧
    (IsDomain R → (∀ k : ℤ, qp q k = (1 : R) → k = 0) →
      ∀ μ ν : YoungDiagram, μ.rowLen 2 = 0 → ν.rowLen 2 = 0 → μ.cells.card = ν.cells.card →
        ∑ c ∈ μ.cells, qp q (2 * cellContent c) = (∑ c ∈ ν.cells, qp q (2 * cellContent c) : R) →
        μ = ν) := by
  refine ⟨qnum_clear q, fun m v hv => casimir_eq_smul q hv, fun μ h2 => ?_, fun hR hq μ ν h2 h2' hn h => ?_⟩
  · rw [sum_cells_qp_eq_jm q μ rfl rfl h2]
    exact jm_spectral q (μ.rowLen_anti 0 1 zero_le_one)
  · haveI := hR
    rw [sum_cells_qp_eq_jm q μ rfl rfl h2, sum_cells_qp_eq_jm q ν rfl rfl h2'] at h
    rw [card_cells_two_rows μ h2, card_cells_two_rows ν h2'] at hn
    obtain ⟨h0, h1⟩ := jm_injective q hq (μ.rowLen_anti 0 1 zero_le_one)
      (ν.rowLen_anti 0 1 zero_le_one) hn h
    refine YoungDiagram.ext ?_
    rw [cells_eq_twoRow μ h0 h1 h2, cells_eq_twoRow ν rfl rfl h2']

end QOU.Nuclear.TwoRowSpinDuality
