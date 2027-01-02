import QOU.Transcendental.Observations.ConjecturesReal.ClassicalLimitConst
import QOU.Observations.Conjectures
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Order.Basic

/-!
# `ConjecturesReal`, step 3 of 5: `classicalLimit_id`

Split from `QOU.Transcendental.Observations.ConjecturesReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 classicalLimit_id
-/


namespace QOU.AppendixSurreals

open SurrealField Polynomial
universe u

variable (K : Type u) [SurrealField K]


theorem classicalLimit_id (x : ℝ) :
    classicalLimit (fun y => y) x = x :=
  classicalLimit_of_tendsto <|
    (continuous_id.tendsto x).mono_left nhdsWithin_le_nhds

/-- **Classical limit = standard-part of evaluation at `1 + ε` (`qou-g4x1` §A — genuinely proved).** -/
-- Ref: [robinson1966] §3.2
-- Ref: [berarducci-mantova2018] §§2.2–2.3
class ClassicalLimitIsStandardPart where
  limit_eq_standardPart :
    ∀ (f : ℝ → ℝ) (F : K → K),
      Filter.Tendsto f (nhdsWithin 1 {1}ᶜ) (nhds (f 1)) →
      SurrealField.IsInfinitesimal
        (F (1 + epsilonSurreal K) - SurrealField.ofReal (K := K) (f 1)) →
      standardPart (F (1 + epsilonSurreal K)) = classicalLimit f 1

instance ClassicalLimitIsStandardPart.instProvable :
    ClassicalLimitIsStandardPart K := by
  refine ⟨fun f F htends hinf => ?_⟩
  have hfin_ofReal : SurrealField.IsFinite (SurrealField.ofReal (K := K) (f 1)) :=
    ofReal_isFinite (f 1)
  have hfin_diff : SurrealField.IsFinite
      (F (1 + epsilonSurreal K) - SurrealField.ofReal (K := K) (f 1)) :=
    hinf.isFinite
  have hfin_F : SurrealField.IsFinite (F (1 + epsilonSurreal K)) := by
    have hsum := hfin_ofReal.add hfin_diff
    have heq : SurrealField.ofReal (K := K) (f 1)
                + (F (1 + epsilonSurreal K) - SurrealField.ofReal (K := K) (f 1))
                = F (1 + epsilonSurreal K) := by ring
    rwa [heq] at hsum
  have hsp : standardPart (F (1 + epsilonSurreal K)) = f 1 := by
    have hspec := standardPart_spec hfin_F
    exact (isFinite_decomposition hfin_F).unique hspec hinf
  rw [hsp, classicalLimit_of_tendsto htends]


end QOU.AppendixSurreals
