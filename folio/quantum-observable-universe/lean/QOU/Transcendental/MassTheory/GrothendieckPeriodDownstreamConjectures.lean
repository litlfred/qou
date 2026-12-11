import QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures.KashaevSurrealVolumeTranscendentalOfGpc

/-!
# `QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures` — Downstream QOU Conjectures Contingent on GPC & Schanuel (`qou-cv7z`): the archimedean step

The algebraic part of this module lives in `QOU.Core.GrothendieckPeriodDownstreamConjectures` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `gpc_all_three_qou_volumes_transcendental` (kept with it, because their statements or proofs are analytic or use it: `hyperbolicVolumeIndependenceOfGPC`, `singleVolumeIrrationalOfGPC`, `borelZagierQOUOfGPC`, `singleVolumeIrrationalityOfGPC`, `borelZagierQouVolumesOfGPC`, `gpc_four_periods_qLinearIndependent`, `bringFigureEightDepth2_grouplike_transcendental_of_gpc`, `kashaevSurreal_volume_transcendental_of_gpc`, `schanuel_torsion_log_transcendental`). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `GrothendieckPeriodDownstreamConjectures/`, one
archimedean step each (issue #12834).

Archimedean step: T1 schanuel_torsion_log_transcendental
-/

namespace QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures

open MotivicPeriodFiltration
open QOU.Core.GrothendieckPeriod
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky
open QOU.BraidKnot
open QOU.AppendixSurreals
open scoped BigOperators

/-- **Conditional Transcendence of the $4_1$ Reidemeister Torsion Logarithm under `SchanuelConjecture` (`0 sorry`):**
Under `[SchanuelConjecture ℂ Complex.exp]`, any nonzero `z₀ : ℂ` (`z₀ ≠ 0`) whose exponential
satisfies `4 * (Complex.exp z₀) ^ 2 = 3` (modeling `z₀ = ln|τ_DG(4₁)| = ½ ln(3/4)`) is
transcendental over `ℚ`. -/
theorem schanuel_torsion_log_transcendental
    [SchanuelConjecture ℂ Complex.exp]
    {z₀ : ℂ} (hz0 : z₀ ≠ 0) (htors : 4 * (Complex.exp z₀) ^ 2 = 3) :
    Transcendental ℚ z₀ := by
  have hlin : LinearIndependent ℚ ![z₀] := by
    rw [linearIndependent_iff']
    intro s c hc i₀ hi₀
    have hi0_eq : i₀ = 0 := Fin.eq_zero i₀
    subst hi0_eq
    have hs : s = {0} := by
      ext j
      have hj : j = 0 := Fin.eq_zero j
      subst hj
      simp [hi₀]
    rw [hs, Finset.sum_singleton] at hc
    simp only [Matrix.cons_val_zero, Algebra.smul_def] at hc
    have hmap0 : algebraMap ℚ ℂ (c 0) = 0 := (mul_eq_zero.mp hc).resolve_right hz0
    exact (algebraMap ℚ ℂ).injective (by rwa [map_zero])
  have hexp_alg : IsAlgebraic ℚ (Complex.exp z₀) := by
    refine ⟨Polynomial.C 4 * Polynomial.X ^ 2 - Polynomial.C 3, ?_, ?_⟩
    · intro h0
      have hev := congrArg (Polynomial.eval (0 : ℚ)) h0
      norm_num at hev
    · have h4 : (algebraMap ℚ ℂ) 4 = 4 := map_ofNat (algebraMap ℚ ℂ) 4
      have h3 : (algebraMap ℚ ℂ) 3 = 3 := map_ofNat (algebraMap ℚ ℂ) 3
      simp only [map_sub, map_mul, map_pow, Polynomial.aeval_C, Polynomial.aeval_X, h4, h3]
      rw [htors, sub_self]
  exact (schanuel_implies_hermite_lindemann (expMap := Complex.exp) hlin).2.2 hexp_alg

end QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures
