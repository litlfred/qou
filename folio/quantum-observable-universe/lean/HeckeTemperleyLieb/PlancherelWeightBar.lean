import HeckeTemperleyLieb.OcneanuDualTrace
import Mathlib.Algebra.Ring.GeomSum

/-!
# Bar invariance and transpose symmetry of the Plancherel weight, ring-first

For a Young diagram `μ` with `n` cells, the `q`-Plancherel weight is
`w_μ(q) = [n]_q! / (∏_{c ∈ μ} [h(c)]_q)²`. Over any commutative ring `R`, with `q` and its
inverse given as a pair `u, v` (`u * v = 1` in the folio), the balanced quantum integer is the
two-variable geometric sum `[k] = Σ_{i<k} u^i v^{k-1-i}`; `qInt_mul_sub` checks that it is the
usual `(q^k − q^{−k})/(q − q^{−1})`: `[k] · (u − v) = u^k − v^k`. This file proves:

1. bar invariance: exchanging `u` and `v` (the bar involution `q ↦ q⁻¹`) fixes every `[k]`,
   hence the numerator `[n]!` and the hook product `∏ [h(c)]`;
2. transpose symmetry: transposition is a bijection of cells that preserves hook lengths
   (`hookLength_transpose`), so `μ` and `μᵀ` have the same `[n]!` and hook product.

The weight is their quotient, so it is bar invariant and transpose invariant wherever the hook
product is invertible. These are items (1) and (2) of `prop:bar-involution-plancherel`.

Base ring: generic `[CommRing R]`. No division.

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/bar-involution-plancherel.md
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.PlancherelWeightBar

open YoungDiagram

variable {R : Type*} [CommRing R]

/-- The balanced quantum integer `[k] = Σ_{i<k} u^i v^{k-1-i}` (with `v = u⁻¹`:
`q^{k-1} + q^{k-3} + ⋯ + q^{1-k}`). -/
def qInt (u v : R) (k : ℕ) : R := ∑ i ∈ Finset.range k, u ^ i * v ^ (k - 1 - i)

/-- `[k] · (u − v) = u^k − v^k`: with `v = u⁻¹` this is `[k]_q = (q^k − q^{−k})/(q − q^{−1})`. -/
theorem qInt_mul_sub (u v : R) (k : ℕ) : qInt u v k * (u - v) = u ^ k - v ^ k :=
  geom_sum₂_mul u v k

/-- **Bar invariance of `[k]`**: exchanging `u` and `v` fixes it. -/
theorem qInt_swap (u v : R) (k : ℕ) : qInt v u k = qInt u v k := by
  unfold qInt
  rw [← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi' := Finset.mem_range.mp hi
  rw [show k - 1 - (k - 1 - i) = i by omega, mul_comm]

/-- The quantum factorial `[n]! = ∏_{k=1}^{n} [k]`. -/
def qFact (u v : R) (n : ℕ) : R := ∏ k ∈ Finset.range n, qInt u v (k + 1)

/-- The hook product `∏_{c ∈ μ} [h(c)]`. -/
def hookProd (u v : R) (μ : YoungDiagram) : R :=
  ∏ c ∈ μ.cells, qInt u v (hookLength μ c)

/-- **Item (1)**: `[n]!` and the hook product are bar invariant. -/
theorem bar_qFact_hookProd (u v : R) (μ : YoungDiagram) :
    qFact v u μ.cells.card = qFact u v μ.cells.card ∧ hookProd v u μ = hookProd u v μ := by
  simp only [qFact, hookProd, qInt_swap, and_self]

/-- Transposition preserves the hook product. -/
theorem hookProd_transpose (u v : R) (μ : YoungDiagram) :
    hookProd u v μ.transpose = hookProd u v μ := by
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

/-- **Item (2)**: `μ` and `μᵀ` have the same `[n]!` and hook product. -/
theorem transpose_qFact_hookProd (u v : R) (μ : YoungDiagram) :
    qFact u v μ.transpose.cells.card = qFact u v μ.cells.card ∧
      hookProd u v μ.transpose = hookProd u v μ := by
  rw [card_cells_transpose, hookProd_transpose]
  exact ⟨rfl, rfl⟩

/-- Items (1) and (2) together. -/
theorem bar_involution_plancherel (u v : R) (μ : YoungDiagram) :
    (qFact v u μ.cells.card = qFact u v μ.cells.card ∧ hookProd v u μ = hookProd u v μ) ∧
      (qFact u v μ.transpose.cells.card = qFact u v μ.cells.card ∧
        hookProd u v μ.transpose = hookProd u v μ) :=
  ⟨bar_qFact_hookProd u v μ, transpose_qFact_hookProd u v μ⟩

end QOU.SchurWeyl.PlancherelWeightBar
