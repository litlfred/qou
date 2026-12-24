import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Module

/-!
# Graph forms of the Hecke quadratic relation

Two exact identities behind reading Gröbner–Shirshov steps as graph moves.

* **Panels are cliques.** In the flag graph of `F_qⁿ` (Iwahori 1964), each
  `i`-panel is a clique on `q + 1` flags, and `σ_i` acts as its adjacency operator
  `A = J − I`. `clique_adj_sq` proves `A² = (m − 2)A + (m − 1)I` for a clique on
  `m` vertices; with `m = q + 1` this is the Iwahori relation `A² = (q − 1)A + q`.
* **Twist-region edge label.** In the convention `σ ↦ q·1 − e` with `e² = δe`,
  `δ = q + q⁻¹`, right multiplication of `a·1 + b·e` by a crossing sends `(a, b)` to
  `(q a, −a − q⁻¹ b)`. `twistEdge_sq` proves that its matrix satisfies the balanced
  Hecke relation `M² = (q − q⁻¹)M + 1`, and `twistEdge_mul` that it is the update.

-- Ref: [iwahori1964]
-/

namespace QOU.GrobnerShirshov.FlagPanel

open Matrix

/-- Adjacency matrix of the complete graph on `α`. -/
def cliqueAdj (α : Type*) [Fintype α] [DecidableEq α] : Matrix α α ℤ :=
  Matrix.of fun i j => if i = j then 0 else 1

/-- A clique on `m` vertices: `A² = (m − 2) A + (m − 1) I`. -/
theorem clique_adj_sq (α : Type*) [Fintype α] [DecidableEq α] :
    cliqueAdj α * cliqueAdj α =
      ((Fintype.card α : ℤ) - 2) • cliqueAdj α + ((Fintype.card α : ℤ) - 1) • (1 : Matrix α α ℤ) := by
  ext i j
  simp only [cliqueAdj, mul_apply, of_apply, add_apply, smul_apply, one_apply, smul_eq_mul]
  have key : ∀ k : α, ((if i = k then (0 : ℤ) else 1) * (if k = j then 0 else 1)) =
      1 - (if k = i then 1 else 0) - (if k = j then 1 else 0) + (if i = j ∧ k = i then 1 else 0) := by
    intro k
    by_cases h1 : k = i <;> by_cases h2 : k = j <;> by_cases h3 : i = j <;> simp_all <;> tauto
  rw [Finset.sum_congr rfl (fun k _ => key k)]
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ,
    Finset.sum_ite_eq', Finset.mem_univ, if_true, nsmul_eq_mul, mul_one]
  by_cases h : i = j
  · subst h; simp
  · have : ∀ k : α, ¬ (i = j ∧ k = i) := fun k hk => h hk.1
    simp [h]; ring

/-- The Iwahori form: a panel of `q + 1` flags gives `A² = (q − 1)A + q`. -/
theorem panel_quadratic (α : Type*) [Fintype α] [DecidableEq α] (q : ℕ)
    (hq : Fintype.card α = q + 1) :
    cliqueAdj α * cliqueAdj α = ((q : ℤ) - 1) • cliqueAdj α + (q : ℤ) • (1 : Matrix α α ℤ) := by
  rw [clique_adj_sq, hq]; push_cast; congr 1 <;> congr 1 <;> ring

variable {K : Type*} [CommRing K]

/-- The edge-label update matrix of one crossing, convention `σ ↦ q·1 − e`. -/
def twistEdge (q : Kˣ) : Matrix (Fin 2) (Fin 2) K := !![(q : K), 0; -1, -((q⁻¹ : Kˣ) : K)]

/-- The twist-region label obeys the balanced Hecke relation. -/
theorem twistEdge_sq (q : Kˣ) :
    twistEdge q * twistEdge q = ((q : K) - ((q⁻¹ : Kˣ) : K)) • twistEdge q + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [twistEdge, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first | ring1 | linear_combination Units.mul_inv q

/-- `(a + b e)(q − e) = (q a) + (−a − q⁻¹ b) e` when `e² = (q + q⁻¹) e`: the update is exact. -/
theorem twistEdge_mul {A : Type*} [Ring A] [Algebra K A] (q : Kˣ) (e : A)
    (he : e * e = ((q : K) + ((q⁻¹ : Kˣ) : K)) • e) (a b : K) :
    (algebraMap K A a + b • e) * (algebraMap K A (q : K) - e) =
      algebraMap K A ((q : K) * a) + (-a - ((q⁻¹ : Kˣ) : K) * b) • e := by
  have h1 : (b • e) * e = (b * ((q : K) + ((q⁻¹ : Kˣ) : K))) • e := by rw [smul_mul_assoc, he, smul_smul]
  simp only [add_mul, mul_sub, h1, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul,
    mul_smul_comm, mul_one, map_mul]
  module

end QOU.GrobnerShirshov.FlagPanel
