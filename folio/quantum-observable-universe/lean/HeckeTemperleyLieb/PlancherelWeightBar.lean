import HeckeTemperleyLieb.OcneanuDualTrace

/-!
# Bar invariance and transpose symmetry of the Plancherel weight

For a Young diagram `μ` with `n` cells, the `q`-Plancherel weight is
`w_μ(q) = [n]_q! / (∏_{c ∈ μ} [h(c)]_q)²`, with the balanced quantum integer
`[k]_q = (q^k − q^{−k})/(q − q^{−1})`. This file proves, over any field and for every `q`:

1. `w_μ(q⁻¹) = w_μ(q)`: each `[k]_q` is fixed by `q ↦ q⁻¹`, because numerator and
   denominator both change sign;
2. `w_{μᵀ}(q) = w_μ(q)`: transposition is a bijection of cells that preserves hook lengths
   (`hookLength_transpose`).

These are items (1) and (2) of `conj:bar-involution-invariance`, with the `[n]_q!` factor
of the narrative included and with no hypothesis class.

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/bar-involution-invariance.md
-/

namespace QOU.SchurWeyl.PlancherelWeightBar

open YoungDiagram

variable {K : Type*} [Field K]

/-- The balanced quantum integer `[k]_q = (q^k − q⁻¹^k)/(q − q⁻¹)`. -/
noncomputable def qInt (q : K) (k : ℕ) : K := (q ^ k - q⁻¹ ^ k) / (q - q⁻¹)

/-- `[k]_{q⁻¹} = [k]_q`, for every `q` in a field (at `q = 0` or `q² = 1` both sides are
computed with the field convention `x / 0 = 0`). -/
theorem qInt_inv (q : K) (k : ℕ) : qInt q⁻¹ k = qInt q k := by
  unfold qInt
  rw [inv_inv, show q⁻¹ ^ k - q ^ k = -(q ^ k - q⁻¹ ^ k) by ring,
    show q⁻¹ - q = -(q - q⁻¹) by ring, neg_div_neg_eq]

/-- The quantum factorial `[n]_q! = ∏_{k=1}^{n} [k]_q`. -/
noncomputable def qFact (q : K) (n : ℕ) : K := ∏ k ∈ Finset.range n, qInt q (k + 1)

/-- The hook product `∏_{c ∈ μ} [h(c)]_q`. -/
noncomputable def hookProd (q : K) (μ : YoungDiagram) : K :=
  ∏ c ∈ μ.cells, qInt q (hookLength μ c)

/-- The `q`-Plancherel weight `w_μ(q) = [n]_q! / (∏_{c ∈ μ} [h(c)]_q)²`, `n = |μ|`. -/
noncomputable def plancherelWeight (q : K) (μ : YoungDiagram) : K :=
  qFact q μ.cells.card / hookProd q μ ^ 2

/-- **Item (1)**: the Plancherel weight is bar-invariant, `w_μ(q⁻¹) = w_μ(q)`. -/
theorem plancherelWeight_inv (q : K) (μ : YoungDiagram) :
    plancherelWeight q⁻¹ μ = plancherelWeight q μ := by
  simp only [plancherelWeight, qFact, hookProd, qInt_inv]

/-- Transposition preserves the hook product. -/
theorem hookProd_transpose (q : K) (μ : YoungDiagram) :
    hookProd q μ.transpose = hookProd q μ := by
  unfold hookProd
  refine Finset.prod_nbij' Prod.swap Prod.swap ?_ ?_ ?_ ?_ ?_
  · intro c hc
    simpa [mem_cells, mem_transpose] using hc
  · intro c hc
    simpa [mem_cells, mem_transpose] using hc
  · intro c _; simp
  · intro c _; simp
  · intro c hc
    have hc' : c.swap ∈ μ := by simpa [mem_cells, mem_transpose] using hc
    have := hookLength_transpose μ c.swap hc'
    rw [Prod.swap_swap] at this
    rw [this]

/-- Transposition preserves the number of cells. -/
theorem card_cells_transpose (μ : YoungDiagram) :
    μ.transpose.cells.card = μ.cells.card := by
  refine Finset.card_nbij' Prod.swap Prod.swap ?_ ?_ ?_ ?_
  · intro c hc; simpa [mem_cells, mem_transpose] using hc
  · intro c hc; simpa [mem_cells, mem_transpose] using hc
  · intro c _; simp
  · intro c _; simp

/-- **Item (2)**: transpose pairs have equal weight, `w_{μᵀ}(q) = w_μ(q)`. -/
theorem plancherelWeight_transpose (q : K) (μ : YoungDiagram) :
    plancherelWeight q μ.transpose = plancherelWeight q μ := by
  simp only [plancherelWeight, hookProd_transpose, card_cells_transpose]

/-- Items (1) and (2) together. -/
theorem bar_involution_plancherel (q : K) (μ : YoungDiagram) :
    plancherelWeight q⁻¹ μ = plancherelWeight q μ ∧
      plancherelWeight q μ.transpose = plancherelWeight q μ :=
  ⟨plancherelWeight_inv q μ, plancherelWeight_transpose q μ⟩

end QOU.SchurWeyl.PlancherelWeightBar
