import Mathlib.Tactic
import QOU.BringsSurface.FillInNoGo

/-!
# The block cone is the Gram test in the idempotent basis; one edge split is never Kron-exact

Bean `qou-g2ph`, polish after the global symmetrizer. Pure algebra; no physical reading.

**Block cone vs Gram cone.** Let a trace be a weighted sum of block traces,
`tr(y) = Σ_λ w_λ · Tr ρ_λ(y)`, over ring maps `ρ_λ` into matrix blocks. If `p_λ` acts as the
identity on block `λ` and as zero on every other block (a central idempotent), then
`tr(p_λ x) = w_λ χ_λ(x)` (`trace_idempotent_mul`). So testing `tr(b · x) ≥ 0` against the
idempotents `b = p_λ` is the same as asking `χ_λ(x) ≥ 0` on every block with `w_λ > 0`
(`idempotent_rows_iff`): the block cone is the Gram-row test taken in the idempotent basis,
where the paper's operator-selection LP takes it in the word basis.

**One edge split.** If the two apexes `a`, `b` are not joined (`N a b = 0`) and a new vertex `p`
is joined to both, eliminating `p` joins them (`edge_split_not_exact`), so the reduced network
is not the coarse one. This is the one-step case of the refinement no-go, with the path
`a – p – b` given; that a general shape-regular refinement contains such a path is not proved.
-/

namespace QOU.Brings.BlockConeIdempotents

open Matrix

variable {A : Type*} [Ring A] {ι : Type*} [Fintype ι] [DecidableEq ι]
  {m : ι → Type*} [∀ i, Fintype (m i)] [∀ i, DecidableEq (m i)]

/-- A weighted sum of block traces. -/
noncomputable def wtrace (ρ : ∀ i, A →+* Matrix (m i) (m i) ℝ) (w : ι → ℝ) (y : A) : ℝ :=
  ∑ i, w i * (ρ i y).trace

/-- **The trace against a central idempotent is one weighted character.** -/
theorem trace_idempotent_mul (ρ : ∀ i, A →+* Matrix (m i) (m i) ℝ) (w : ι → ℝ) (l : ι)
    (p : A) (hp : ∀ i, ρ i p = if i = l then 1 else 0) (x : A) :
    wtrace ρ w (p * x) = w l * (ρ l x).trace := by
  unfold wtrace
  rw [Finset.sum_eq_single l]
  · rw [map_mul, hp l, if_pos rfl, Matrix.one_mul]
  · intro i _ hi
    rw [map_mul, hp i, if_neg hi, Matrix.zero_mul, trace_zero, mul_zero]
  · simp

/-- **Idempotent rows are the block cone** on the blocks of positive weight. -/
theorem idempotent_rows_iff (ρ : ∀ i, A →+* Matrix (m i) (m i) ℝ) (w : ι → ℝ)
    (hw : ∀ i, 0 < w i) (p : ι → A) (hp : ∀ l i, ρ i (p l) = if i = l then 1 else 0) (x : A) :
    (∀ l, 0 ≤ wtrace ρ w (p l * x)) ↔ ∀ l, 0 ≤ (ρ l x).trace := by
  simp only [trace_idempotent_mul ρ w _ (p _) (hp _)]
  exact forall_congr' fun l => ⟨fun h => nonneg_of_mul_nonneg_right (by linarith) (hw l),
    fun h => mul_nonneg (hw l).le h⟩

/-- A block of weight `0` is invisible to every trace row: its idempotent row vanishes. -/
theorem zero_weight_row (ρ : ∀ i, A →+* Matrix (m i) (m i) ℝ) (w : ι → ℝ) (l : ι)
    (hl : w l = 0) (p : A) (hp : ∀ i, ρ i p = if i = l then 1 else 0) (x : A) :
    wtrace ρ w (p * x) = 0 := by
  rw [trace_idempotent_mul ρ w l p hp, hl, zero_mul]

/-! ## One edge split -/

open QOU.Brings.FillIn

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- **A single split vertex joined to both apexes makes the reduction differ from the coarse
network.** -/
theorem edge_split_not_exact {N : V → V → ℝ} (h : Nonneg N) {a b p : V} (ha : a ≠ p)
    (hb : b ≠ p) (h0 : N a b = 0) (hpa : 0 < N p a) (hpb : 0 < N p b) :
    elim p N a b ≠ N a b := by
  rw [h0]; exact (elim_pos h ha hb hpa hpb).ne'

end QOU.Brings.BlockConeIdempotents
