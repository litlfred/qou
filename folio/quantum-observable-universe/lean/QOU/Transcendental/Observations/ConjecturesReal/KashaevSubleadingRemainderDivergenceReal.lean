import QOU.Transcendental.Observations.ConjecturesReal.PolySurrealEvalStandardPartEqClassicalLimit
import QOU.Observations.Conjectures
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Order.Basic

/-!
# `ConjecturesReal`, step 5 of 5: `kashaev_subleading_remainder_divergence_real`

Split from `QOU.Transcendental.Observations.ConjecturesReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaev_subleading_remainder_divergence_real
-/


namespace QOU.AppendixSurreals

open SurrealField Polynomial
universe u

variable (K : Type u) [SurrealField K]


/-- Archimedean specialization of `kashaev_subleading_remainder_divergence` at `Real.pi` and `Real.log 3`. -/
theorem kashaev_subleading_remainder_divergence_real
    (vol41 : ℝ) {logOmega : K}
    (hlog_inf_large : ∀ n : ℕ, (n : K) < logOmega)
    (hlog_over_omega_small : SurrealField.IsInfinitesimal (logOmega / omegaSurreal K)) :
    let δ : K :=
      (3 * SurrealField.ofReal (K := K) Real.pi * logOmega -
        SurrealField.ofReal (K := K) Real.pi * SurrealField.ofReal (K := K) (Real.log 3) / 2) / omegaSurreal K
    SurrealField.IsInfinitesimal δ ∧
    standardPart (SurrealField.ofReal (K := K) vol41 + δ) = vol41 ∧
    (∀ n : ℕ, (n : K) < omegaSurreal K * δ) ∧
    ¬ SurrealField.IsFinite (omegaSurreal K * δ) :=
  kashaev_subleading_remainder_divergence K Real.pi (Real.log 3) vol41 Real.pi_pos
    hlog_inf_large hlog_over_omega_small

/-- Archimedean specialization of `KashaevSurreal` at `piSym := Real.pi`. -/
abbrev KashaevSurrealReal (KnotType : Type) (kashaevLogModulus : KnotType → K)
    (vol : KnotType → ℝ) : Prop :=
  KashaevSurreal K Real.pi KnotType kashaevLogModulus vol


end QOU.AppendixSurreals
