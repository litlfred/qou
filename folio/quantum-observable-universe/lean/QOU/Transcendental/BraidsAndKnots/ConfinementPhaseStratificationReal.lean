import QOU.BraidsAndKnots.ConfinementPhaseStratification
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `ConfinementPhaseStratificationReal` — `Continuous`-Hypothesis Companion (`qou-c9n8` / `qou-dk7p`)

Order-topological and real-axis `Continuous`-hypothesis companion of
`QOU.BraidsAndKnots.ConfinementPhaseStratification`, placed inside `QOU/Transcendental/` per the
transcendental/analytic boundary (`qou-dk7p`).

Derives openness of `{ p | 0 < g i p }` and `{ q | 0 < y i q }` from `Continuous` via
`isOpen_lt continuous_const` and discharges `isOpen_strictLocus`, `pos_dichotomy_of_isPreconnected`,
`activeSupport_eq_of_isPreconnected`, `mu_eq_of_isPreconnected`, `phase_stratification_of_strictSDP`,
and `ConfinementPhaseStratification_of_continuous` (`0 sorry`).
-/

namespace QOU.BraidKnot

open Set QOU.Archimedean

/-- **Claim (1) — Openness of `strictLocus g` from `Continuous (g i)` (`0 sorry`):** -/
theorem isOpen_strictLocus {Q E S ι : Type*}
    [TopologicalSpace Q] [TopologicalSpace E]
    [Zero S] [LinearOrder S] [TopologicalSpace S] [OrderTopology S]
    [Finite ι] (g : ι → Q × E → S) (hg : ∀ i, Continuous (g i)) :
    IsOpen (strictLocus g) :=
  isOpen_strictLocus_of_isOpen g (fun i => isOpen_lt continuous_const (hg i))

/-- **Sign dichotomy on preconnected sets from `Continuous y` and `Continuous s` (`0 sorry`):** -/
theorem pos_dichotomy_of_isPreconnected {Q R : Type*}
    [TopologicalSpace Q]
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [TopologicalSpace R] [OrderTopology R]
    {y s : Q → R} (hy : Continuous y) (hs : Continuous s)
    {C : Set Q} (hC : IsPreconnected C)
    (hstrict : ∀ q ∈ C, 0 < y q ∨ 0 < s q)
    (hcomp : ∀ q ∈ C, y q * s q = 0) :
    (∀ q ∈ C, 0 < y q) ∨ (∀ q ∈ C, ¬ 0 < y q) :=
  pos_dichotomy_of_isOpen
    (isOpen_lt continuous_const hy) (isOpen_lt continuous_const hs)
    hC hstrict hcomp

/-- **Claim (2a) — Constancy of `activeSupport y` from `Continuous (y i)` and `Continuous (s i)` (`0 sorry`):** -/
theorem activeSupport_eq_of_isPreconnected {Q R κ : Type*}
    [TopologicalSpace Q]
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [TopologicalSpace R] [OrderTopology R]
    [Fintype κ]
    (y s : κ → Q → R) (hy : ∀ i, Continuous (y i)) (hs : ∀ i, Continuous (s i))
    {C : Set Q} (hC : IsPreconnected C)
    (hstrict : ∀ i, ∀ q ∈ C, 0 < y i q ∨ 0 < s i q)
    (hcomp : ∀ i, ∀ q ∈ C, y i q * s i q = 0)
    {q₁ q₂ : Q} (h₁ : q₁ ∈ C) (h₂ : q₂ ∈ C) :
    activeSupport y q₁ = activeSupport y q₂ :=
  activeSupport_eq_of_isOpen y s
    (fun i => isOpen_lt continuous_const (hy i))
    (fun i => isOpen_lt continuous_const (hs i))
    hC hstrict hcomp h₁ h₂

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

/-- **Derived `ConfinedParticle` Phase Stratification for Continuous SDP Data (`0 sorry`):** -/
theorem phase_stratification_of_strictSDP
    {P : ConfinedParticle} {E ι κ : Type*}
    [TopologicalSpace E] [Finite ι] [Fintype κ]
    (M : StrictSDPAxisModel P E ι κ) :
    letI := M.toOpenModel.toHasRealAxisData
    IsOpen (confinementLocus P) ∧
    ContinuousOn (sigmaFReal P) (confinementLocus P) ∧
    (∀ C ⊆ confinementLocus P, IsPreconnected C →
      (∀ i, ∀ q ∈ C, 0 < M.y i q ∨ 0 < M.s i q) →
      (∀ i, ∀ q ∈ C, M.y i q * M.s i q = 0) →
      ∀ q₁ ∈ C, ∀ q₂ ∈ C,
        activeSupport M.y q₁ = activeSupport M.y q₂ ∧
        muReal P q₁ = muReal P q₂) :=
  phase_stratification_of_open_strictSDP M.toOpenModel

/-- **Continuous-Hypothesis Headline (`prop:confinement-phase-stratification`, `0 sorry`):** -/
theorem ConfinementPhaseStratification_of_continuous
    {Q E R ι κ : Type*}
    [TopologicalSpace Q] [TopologicalSpace E]
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [TopologicalSpace R] [OrderTopology R]
    [Finite ι] [Fintype κ]
    (g : ι → Q × E → R) (hg : ∀ i, Continuous (g i))
    (y s : κ → Q → R) (hy : ∀ i, Continuous (y i)) (hs : ∀ i, Continuous (s i)) :
    IsOpen (strictLocus g) ∧
    ∀ C ⊆ strictLocus g, IsPreconnected C →
      (∀ i, ∀ q ∈ C, 0 < y i q ∨ 0 < s i q) →
      (∀ i, ∀ q ∈ C, y i q * s i q = 0) →
      ∀ q₁ ∈ C, ∀ q₂ ∈ C,
        activeSupport y q₁ = activeSupport y q₂ ∧
        (activeSupport y q₁).card = (activeSupport y q₂).card :=
  ConfinementPhaseStratification g
    (fun i => isOpen_lt continuous_const (hg i))
    y s
    (fun i => isOpen_lt continuous_const (hy i))
    (fun i => isOpen_lt continuous_const (hs i))

end QOU.BraidKnot
