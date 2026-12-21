import QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal.ActiveSupportEqOfIsPreconnected
import QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal
import QOU.BraidsAndKnots.ConfinementPhaseStratification
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `ConfinementPhaseStratificationReal`, step 4 of 6: `mu_eq_of_isPreconnected`

Split from `QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mu_eq_of_isPreconnected
-/


namespace QOU.BraidKnot

open Set QOU.Archimedean


/-- **Claim (2b) — Constancy of `μ = (activeSupport y ·).card` from continuity (`0 sorry`):** -/
theorem mu_eq_of_isPreconnected {Q R κ : Type*}
    [TopologicalSpace Q]
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [TopologicalSpace R] [OrderTopology R]
    [Fintype κ]
    (y s : κ → Q → R) (hy : ∀ i, Continuous (y i)) (hs : ∀ i, Continuous (s i))
    {C : Set Q} (hC : IsPreconnected C)
    (hstrict : ∀ i, ∀ q ∈ C, 0 < y i q ∨ 0 < s i q)
    (hcomp : ∀ i, ∀ q ∈ C, y i q * s i q = 0)
    {q₁ q₂ : Q} (h₁ : q₁ ∈ C) (h₂ : q₂ ∈ C) :
    (activeSupport y q₁).card = (activeSupport y q₂).card :=
  mu_eq_of_isOpen y s
    (fun i => isOpen_lt continuous_const (hy i))
    (fun i => isOpen_lt continuous_const (hs i))
    hC hstrict hcomp h₁ h₂

/-- Continuous real-axis Slater-strict SDP model for a `ConfinedParticle`. -/
structure StrictSDPAxisModel (P : ConfinedParticle)
    (E ι κ : Type*) [TopologicalSpace E] [Finite ι] [Fintype κ] where
  g : ι → ℝ × E → ℝ
  hg_cont : ∀ i, Continuous (g i)
  y : κ → ℝ → ℝ
  s : κ → ℝ → ℝ
  hy_cont : ∀ i, Continuous (y i)
  hs_cont : ∀ i, Continuous (s i)
  sigmaF : ℝ → ℝ
  hsigmaF_cont : ContinuousOn sigmaF (strictLocus g)

/-- Canonical topological `StrictSDPOpenAxisModel` induced by a continuous `StrictSDPAxisModel`. -/
def StrictSDPAxisModel.toOpenModel
    {P : ConfinedParticle} {E ι κ : Type*}
    [TopologicalSpace E] [Finite ι] [Fintype κ]
    (M : StrictSDPAxisModel P E ι κ) : StrictSDPOpenAxisModel P E ι κ where
  g := M.g
  hg_open i := isOpen_lt continuous_const (M.hg_cont i)
  y := M.y
  s := M.s
  hy_open i := isOpen_lt continuous_const (M.hy_cont i)
  hs_open i := isOpen_lt continuous_const (M.hs_cont i)
  sigmaF := M.sigmaF
  hsigmaF_cont := M.hsigmaF_cont


end QOU.BraidKnot
