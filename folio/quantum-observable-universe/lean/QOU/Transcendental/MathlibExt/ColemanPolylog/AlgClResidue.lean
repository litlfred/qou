/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.NumberTheory.Padics.ProperSpace
import QOU.Transcendental.MathlibExt.ColemanPolylog.PadicComplexField

/-!
# Units of the algebraic closure have a residue in a finite field

Archimedean step: T3 `algCl_residue`

The powers of `w` lie in a finite-dimensional space over `ℚ_p`, whose closed unit ball is compact.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

attribute [-instance] UniformSpace.Completion.instNorm UniformSpace.Completion.instDist
  UniformSpace.Completion.instMetricSpace
  UniformSpace.Completion.instNormedAddCommGroup UniformSpace.Completion.instNormedRing
  UniformSpace.Completion.instNormedCommRing
  UniformSpace.Completion.instNormedFieldOfCompletableTopField

variable {p : ℕ} [hp : Fact p.Prime]

/-- If `w` is algebraic over `ℚ_p` with `‖w‖ = 1`, there are `i < j` with `‖w^{p^i} - w^{p^j}‖ < 1`.
-/
theorem algCl_residue (w : PadicAlgCl p) (hw : ‖w‖ = 1) :
    ∃ i j : ℕ, i < j ∧ ‖w ^ p ^ i - w ^ p ^ j‖ < 1 := by
  haveI : FiniteDimensional ℚ_[p] (Algebra.adjoin ℚ_[p] {w}) :=
    Module.Finite.iff_fg.2 (Algebra.IsIntegral.isIntegral (R := ℚ_[p]) w).fg_adjoin_singleton
  haveI : ProperSpace (Algebra.adjoin ℚ_[p] {w}) := FiniteDimensional.proper ℚ_[p] _
  let u : ℕ → Algebra.adjoin ℚ_[p] {w} := fun i =>
    ⟨w ^ p ^ i, pow_mem (Algebra.self_mem_adjoin_singleton _ w) _⟩
  have hu (i : ℕ) : u i ∈ Metric.closedBall (0 : Algebra.adjoin ℚ_[p] {w}) 1 := by
    rw [mem_closedBall_zero_iff]
    show ‖w ^ p ^ i‖ ≤ 1
    rw [norm_pow, hw, one_pow]
  obtain ⟨a, -, φ, hφ, ha⟩ := (isCompact_closedBall _ _).tendsto_subseq hu
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff'.1 ha.cauchySeq 1 one_pos
  have h1 := hN (N + 1) (by omega)
  refine ⟨φ N, φ (N + 1), hφ (by omega), ?_⟩
  rw [dist_comm, dist_eq_norm] at h1
  exact h1

end MathlibExt.ColemanPolylog
