import QOU.Observations.Conjectures
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Order.Basic

/-!
# Archimedean & Topological Limit Companion to `QOU.AppendixSurreals.Conjectures`

Provides the punctured-neighbourhood limit operator `classicalLimit`, the proved standard-part
bridge `ClassicalLimitIsStandardPart`, `surrealExp` / `surrealLog`, and the `Real.pi` / `Real.log 3`
specializations of `kashaev_subleading_remainder_divergence` and `KashaevSurreal`.

Archimedean step: T3 `classicalLimit_of_tendsto`. The remaining 4 statement(s) of this file are one per module in the `ConjecturesReal/` chain; import `QOU.Transcendental.Observations.ConjecturesReal.KashaevSubleadingRemainderDivergenceReal` for all of them.

-/

namespace QOU.AppendixSurreals

open SurrealField Polynomial

universe u

variable (K : Type u) [SurrealField K]

/-- Surreal exponential via standard-part projection (`ofReal (Real.exp (st x))`). -/
noncomputable def surrealExp {K : Type u} [SurrealField K] (x : K) : K :=
  SurrealField.ofReal (K := K) (Real.exp (standardPart x))

/-- Surreal logarithm via standard-part projection (`ofReal (Real.log (st x))`). -/
noncomputable def surrealLog {K : Type u} [SurrealField K] (x : K) : K :=
  SurrealField.ofReal (K := K) (Real.log (standardPart x))

/-- Punctured-neighbourhood real-analytic limit at `x : ℝ`. -/
noncomputable def classicalLimit (f : ℝ → ℝ) (x : ℝ) : ℝ :=
  letI := Classical.propDecidable (∃ L, Filter.Tendsto f (nhdsWithin x {x}ᶜ) (nhds L))
  if h : ∃ L, Filter.Tendsto f (nhdsWithin x {x}ᶜ) (nhds L)
    then h.choose else 0

theorem classicalLimit_of_tendsto {f : ℝ → ℝ} {x L : ℝ}
    (h : Filter.Tendsto f (nhdsWithin x {x}ᶜ) (nhds L)) :
    classicalLimit f x = L := by
  unfold classicalLimit
  have h_exists : ∃ L, Filter.Tendsto f (nhdsWithin x {x}ᶜ) (nhds L) := ⟨L, h⟩
  rw [dif_pos h_exists]
  exact tendsto_nhds_unique h_exists.choose_spec h


end QOU.AppendixSurreals
