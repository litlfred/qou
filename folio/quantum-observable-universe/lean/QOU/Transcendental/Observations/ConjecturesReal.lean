import QOU.Observations.Conjectures
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Order.Basic

/-!
# Archimedean & Topological Limit Companion to `QOU.AppendixSurreals.Conjectures`

Provides the punctured-neighbourhood limit operator `classicalLimit`, the proved standard-part
bridge `ClassicalLimitIsStandardPart`, `surrealExp` / `surrealLog`, and the `Real.pi` / `Real.log 3`
specializations of `kashaev_subleading_remainder_divergence` and `KashaevSurreal`.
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

theorem classicalLimit_const (c x : ℝ) :
    classicalLimit (fun _ => c) x = c :=
  classicalLimit_of_tendsto (tendsto_const_nhds (α := ℝ))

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

theorem polySurrealEval_standardPart_eq_classicalLimit (p : ℝ[X]) :
    standardPart (polySurrealEval (K := K) p (1 + epsilonSurreal K))
      = classicalLimit (fun r => p.eval r) 1 :=
  ClassicalLimitIsStandardPart.limit_eq_standardPart
    (fun r => p.eval r) (polySurrealEval p)
    ((p.continuous.tendsto 1).mono_left nhdsWithin_le_nhds)
    (polySurrealEval_witness p (epsilonSurreal_isInfinitesimal K))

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
