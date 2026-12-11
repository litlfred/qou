import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Data.Real.StarOrdered
import QOU.BringsSurface.SeminormalHermitian

/-!
# Character positivity is a sound outer relaxation of block positivity

Bean `qou-g2ph`, owner 22:08Z. Pure linear algebra over `ℝ`; the physical readings (bond counts,
waist pairing) are not formalised here.

* `paired_sum_nonneg`: a non-negative combination `Σ nₐ Xₐ Xₐ†` has non-negative trace, so
  every paired state satisfies the character inequality (necessity).
* `twisted_pair_nonneg`: the same with a positive diagonal twist `Θ` inserted, `X Θ X†`.
* `psd_trace_nonneg`: a positive semidefinite block has non-negative trace.
* `trace_not_psd`: the converse fails, `diag(5, 5, −1)` has trace `9` and is not PSD.
* `central_iff`: on a scalar block `c • 1` of size `d ≥ 1`, trace `≥ 0` iff `c ≥ 0` iff PSD.
-/

namespace QOU.Brings.TraceRelaxation

open Matrix QOU.Brings.SeminormalHermitian

variable {n : Type*} [Fintype n] [DecidableEq n]

theorem paired_sum_nonneg (g : n → ℝ) (hg : ∀ i, 0 < g i)
    (l : List (ℝ × Matrix n n ℝ)) (hl : ∀ p ∈ l, 0 ≤ p.1) :
    0 ≤ ((l.map fun p : ℝ × Matrix n n ℝ => p.1 • (p.2 * dag g p.2)).sum).trace := by
  induction l with
  | nil => simp
  | cons p l ih =>
    simp only [List.map_cons, List.sum_cons, trace_add, trace_smul, smul_eq_mul]
    exact add_nonneg (mul_nonneg (hl p List.mem_cons_self) (trace_mul_dag_nonneg g hg _))
      (ih fun r hr => hl r (List.mem_cons_of_mem p hr))

theorem twisted_pair_nonneg (g θ : n → ℝ) (hg : ∀ i, 0 < g i) (hθ : ∀ i, 0 < θ i)
    (X : Matrix n n ℝ) : 0 ≤ (X * diagonal θ * dag g X).trace := by
  have hM : ∀ k i, dag g X k i = (g k)⁻¹ * X i k * g i := by
    intro k i; simp [dag, mul_diagonal, diagonal_mul]
  have : (X * diagonal θ * dag g X).trace = ∑ i, ∑ j, X i j ^ 2 * θ j * g i / g j := by
    simp only [trace, diag, mul_apply, hM, diagonal_apply, mul_ite, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, if_true]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    field_simp [(hg i).ne', (hg j).ne']
  rw [this]
  exact Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
    div_nonneg (mul_nonneg (mul_nonneg (sq_nonneg _) (hθ j).le) (hg i).le) (hg j).le

omit [DecidableEq n] in
theorem psd_trace_nonneg (M : Matrix n n ℝ) (h : M.PosSemidef) : 0 ≤ M.trace :=
  h.trace_nonneg

/-- **Trace positivity does not give block positivity.** -/
theorem trace_not_psd :
    0 < (diagonal ![(5 : ℝ), 5, -1]).trace ∧ ¬ (diagonal ![(5 : ℝ), 5, -1]).PosSemidef := by
  refine ⟨by simp [trace, Fin.sum_univ_three]; norm_num, fun h => ?_⟩
  have := h.2 (Pi.single 2 1)
  simp [dotProduct, Pi.single_apply, mulVec, diagonal] at this
  linarith

/-- **On a scalar (central) block the three conditions agree.** -/
theorem central_iff (d : ℕ) (hd : 1 ≤ d) (c : ℝ) :
    (0 ≤ (c • (1 : Matrix (Fin d) (Fin d) ℝ)).trace ↔ 0 ≤ c) ∧
    ((c • (1 : Matrix (Fin d) (Fin d) ℝ)).PosSemidef ↔ 0 ≤ c) := by
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  refine ⟨?_, ?_⟩
  · simp only [trace_smul, trace_one, Fintype.card_fin, smul_eq_mul]
    constructor
    · intro h; by_contra hc; push_neg at hc; nlinarith
    · intro h; positivity
  · constructor
    · intro h
      have := h.trace_nonneg
      simp only [trace_smul, trace_one, Fintype.card_fin, smul_eq_mul] at this
      by_contra hc; push_neg at hc; nlinarith
    · intro h; exact Matrix.PosSemidef.one.smul h

end QOU.Brings.TraceRelaxation
