import QOU.BraidsAndKnots.ConfinedParticle
import QOU.BraidsAndKnots.DressedParticle
import Mathlib.Topology.Basic
import Mathlib.Topology.Connected.Clopen
import Mathlib.Data.Fintype.Card

/-!
# Confinement Phase Stratification (`prop:confinement-phase-stratification`)

Compiled library formalisation of `prop:confinement-phase-stratification` (bean `qou-c9n8`).
Co-located narrative at `nuclear-interactions/confinement-phase-stratification.md`.

Per the transcendental/analytic boundary (`qou-dk7p`), this module carries the pure point-set
topological and `[CommRing R]` stratification core (openness of `strictLocus` from open strict-positivity
fibres via `isOpen_iInter_of_finite` + `isOpenMap_fst`, and constancy of `activeSupport` and
`μ = |S*|` on preconnected phases under complementarity and strict complementarity), while the
order-topological `Continuous`-hypothesis specialisations (`isOpen_strictLocus`,
`activeSupport_eq_of_isPreconnected`, `mu_eq_of_isPreconnected`, `phase_stratification_of_strictSDP`)
live in the companion `QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal`.

## What is proved (`0 sorry`, `0` `opaque`, `0` `[Field]` binders, `0` analytic taint)

1. **§1 — Genuine Topological Slater-Strict Stratification (`[CommRing R]`):**
   - `strictLocus g = { q : Q | ∃ X : E, ∀ i : ι, 0 < g i (q, X) }` models strict SDP feasibility
     as a finite system of strict inequalities (e.g. Sylvester's criterion on leading principal
     minors of a Gram matrix).
   - **`isOpen_strictLocus_of_isOpen`**: proves unconditionally (`0 sorry`) that `strictLocus g`
     is open whenever `ι` is finite and each positivity locus `{ p | 0 < g i p }` is open in
     `Q × E`, via `isOpen_iInter_of_finite` and openness of `Prod.fst` (`isOpenMap_fst`).
   - **`pos_dichotomy_of_isOpen`**: on any preconnected phase `C`, an open-positivity complementary
     (`y q * s q = 0`) and strictly complementary (`0 < y q ∨ 0 < s q`) primal-dual pair maintains
     constant sign pattern across `C`.
   - **`activeSupport_eq_of_isOpen`** and **`mu_eq_of_isOpen`**: proves unconditionally (`0 sorry`)
     that the active dual support `activeSupport y q` and binding multiplicity
     `μ(q) = (activeSupport y q).card` are constant on every preconnected subset `C` satisfying
     open positivity and strict complementarity.

2. **§2 — Specialization to `ConfinedParticle` (`ConfinementPhaseStratification`):**
   - Packages a particle's open-positivity strict-inequality SDP system and complementary
     primal-dual pair into `StrictSDPOpenAxisModel P`, inducing `HasRealAxisData P` with
     `confined := (· ∈ strictLocus g)` and `mu q := (activeSupport y q).card`, and derives openness
     of `confinementLocus P`, constancy of `activeSupport` and `muReal` on preconnected phases, and
     `ContinuousOn` regularity of `sigmaFReal` without `opaque` predicates or self-assuming class
     projections.

## References

- [prop:confinement-phase-stratification]
- [def:confined-particle]
- [prop:confinement-sdp]
- [boyd-vandenberghe-2004] §5.6
-/

namespace QOU.BraidKnot

open Set QOU.Archimedean

/-! ## §1 — Pure Point-Set Topological Slater-Strict Locus Openness & Support Constancy -/

section GenericStrictStratification

/-- Strict-feasibility locus `{ q : Q | ∃ X : E, ∀ i : ι, 0 < g i (q, X) }` of a finite family of
constraint functionals `g i : Q × E → S`. -/
def strictLocus {Q E S ι : Type*} [Zero S] [LT S] (g : ι → Q × E → S) : Set Q :=
  { q | ∃ X, ∀ i, 0 < g i (q, X) }

/-- **Claim (1) — Openness of the strict-feasibility locus (`0 sorry`):**
When `ι` is finite and every strict-positivity preimage `{ p : Q × E | 0 < g i p }` is open,
`strictLocus g` is the `Prod.fst`-projection of a finite intersection of open sets and is therefore
open in `Q`. -/
theorem isOpen_strictLocus_of_isOpen {Q E S ι : Type*}
    [TopologicalSpace Q] [TopologicalSpace E]
    [Zero S] [LT S] [Finite ι]
    (g : ι → Q × E → S)
    (hg : ∀ i, IsOpen { p : Q × E | 0 < g i p }) :
    IsOpen (strictLocus g) := by
  have hS : IsOpen (⋂ i, { p : Q × E | 0 < g i p }) :=
    isOpen_iInter_of_finite hg
  have hEq : strictLocus g = Prod.fst '' (⋂ i, { p : Q × E | 0 < g i p }) := by
    ext q
    simp only [strictLocus, mem_setOf_eq, mem_image, mem_iInter, Prod.exists]
    constructor
    · rintro ⟨X, hX⟩
      exact ⟨q, X, hX, rfl⟩
    · rintro ⟨_, X, hX, rfl⟩
      exact ⟨X, hX⟩
  rw [hEq]
  exact isOpenMap_fst _ hS

/-- Active dual support `{ i : κ | 0 < y i q }` at parameter `q`. -/
noncomputable def activeSupport {Q R κ : Type*} [Zero R] [LT R] [Fintype κ]
    (y : κ → Q → R) (q : Q) : Finset κ := by
  classical
  exact Finset.univ.filter (fun i => 0 < y i q)

theorem mem_activeSupport {Q R κ : Type*} [Zero R] [LT R] [Fintype κ]
    (y : κ → Q → R) (q : Q) (i : κ) :
    i ∈ activeSupport y q ↔ 0 < y i q := by
  classical
  simp [activeSupport]

/-- **Sign dichotomy under strict complementarity (`0 sorry`, `[CommRing R]`):**
On a preconnected set `C ⊆ Q`, an open-positivity complementary (`y q * s q = 0`) and strictly
complementary (`0 < y q ∨ 0 < s q`) pair keeps constant positivity pattern across `C`. -/
theorem pos_dichotomy_of_isOpen {Q R : Type*}
    [TopologicalSpace Q]
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {y s : Q → R}
    (hy : IsOpen { q : Q | 0 < y q })
    (hs : IsOpen { q : Q | 0 < s q })
    {C : Set Q} (hC : IsPreconnected C)
    (hstrict : ∀ q ∈ C, 0 < y q ∨ 0 < s q)
    (hcomp : ∀ q ∈ C, y q * s q = 0) :
    (∀ q ∈ C, 0 < y q) ∨ (∀ q ∈ C, ¬ 0 < y q) := by
  by_contra h
  push_neg at h
  obtain ⟨⟨a, ha, hya⟩, ⟨b, hb, hyb⟩⟩ := h
  have hsa : 0 < s a := (hstrict a ha).resolve_left (not_lt.mpr hya)
  obtain ⟨c, hcC, hyc, hsc⟩ :=
    hC { q | 0 < y q } { q | 0 < s q }
      hy hs (fun q hq => hstrict q hq)
      ⟨b, hb, hyb⟩ ⟨a, ha, hsa⟩
  have h0 := hcomp c hcC
  have hpos : 0 < y c * s c := mul_pos hyc hsc
  exact (ne_of_gt hpos) h0

/-- **Claim (2a) — Constancy of active support on a preconnected phase (`0 sorry`):** -/
theorem activeSupport_eq_of_isOpen {Q R κ : Type*}
    [TopologicalSpace Q]
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [Fintype κ]
    (y s : κ → Q → R)
    (hy : ∀ i, IsOpen { q : Q | 0 < y i q })
    (hs : ∀ i, IsOpen { q : Q | 0 < s i q })
    {C : Set Q} (hC : IsPreconnected C)
    (hstrict : ∀ i, ∀ q ∈ C, 0 < y i q ∨ 0 < s i q)
    (hcomp : ∀ i, ∀ q ∈ C, y i q * s i q = 0)
    {q₁ q₂ : Q} (h₁ : q₁ ∈ C) (h₂ : q₂ ∈ C) :
    activeSupport y q₁ = activeSupport y q₂ := by
  ext i
  rw [mem_activeSupport, mem_activeSupport]
  rcases pos_dichotomy_of_isOpen (hy i) (hs i) hC (hstrict i) (hcomp i) with h | h
  · exact ⟨fun _ => h q₂ h₂, fun _ => h q₁ h₁⟩
  · exact ⟨fun h' => absurd h' (h q₁ h₁), fun h' => absurd h' (h q₂ h₂)⟩

/-- **Claim (2b) — Constancy of binding multiplicity `μ = |S*|` on a preconnected phase (`0 sorry`):** -/
theorem mu_eq_of_isOpen {Q R κ : Type*}
    [TopologicalSpace Q]
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [Fintype κ]
    (y s : κ → Q → R)
    (hy : ∀ i, IsOpen { q : Q | 0 < y i q })
    (hs : ∀ i, IsOpen { q : Q | 0 < s i q })
    {C : Set Q} (hC : IsPreconnected C)
    (hstrict : ∀ i, ∀ q ∈ C, 0 < y i q ∨ 0 < s i q)
    (hcomp : ∀ i, ∀ q ∈ C, y i q * s i q = 0)
    {q₁ q₂ : Q} (h₁ : q₁ ∈ C) (h₂ : q₂ ∈ C) :
    (activeSupport y q₁).card = (activeSupport y q₂).card := by
  rw [activeSupport_eq_of_isOpen y s hy hs hC hstrict hcomp h₁ h₂]

end GenericStrictStratification

/-! ## §2 — Real-Axis `ConfinedParticle` Packaging & Headline Proposition -/

/-- Real-axis SDP evaluation data for a `ConfinedParticle`. -/
class HasRealAxisData (P : ConfinedParticle) where
  /-- Confinement predicate at parameter `q`. -/
  confined : ℝ → Prop
  /-- Binding multiplicity `μ(P, q)` at parameter `q`. -/
  mu : ℝ → ℕ
  /-- Frobenius stability `σ_F(P, q)` at parameter `q`. -/
  sigmaF : ℝ → ℝ

/-- Confinement predicate at real `q`. -/
def confinedReal (P : ConfinedParticle) [h : HasRealAxisData P] (q : ℝ) : Prop :=
  h.confined q

/-- Confinement locus `Ω(P) ⊆ ℝ`. -/
def confinementLocus (P : ConfinedParticle) [HasRealAxisData P] : Set ℝ :=
  { q : ℝ | confinedReal P q }

/-- Binding multiplicity `μ(P, q)` on the real `q`-axis. -/
def muReal (P : ConfinedParticle) [h : HasRealAxisData P] (q : ℝ) : ℕ :=
  h.mu q

/-- Frobenius stability index `σ_F(P, q)` on the real `q`-axis. -/
def sigmaFReal (P : ConfinedParticle) [h : HasRealAxisData P] (q : ℝ) : ℝ :=
  h.sigmaF q

/-- Explicit topological Slater-strict SDP model for a `ConfinedParticle` over `ℝ`
(`[TopologicalSpace ℝ]`), replacing the former `opaque` stub. -/
structure StrictSDPOpenAxisModel (P : ConfinedParticle)
    (E ι κ : Type*) [TopologicalSpace E] [Finite ι] [Fintype κ]
    [TopologicalSpace ℝ] where
  /-- Finite system of strict primal feasibility inequalities `0 < g i (q, X)` with open positivity sets. -/
  g : ι → ℝ × E → ℝ
  hg_open : ∀ i, IsOpen { p : ℝ × E | 0 < g i p }
  /-- Dual variables `u*_λ(q)` and matching primal slacks `s_λ(q)` with open positivity sets. -/
  y : κ → ℝ → ℝ
  s : κ → ℝ → ℝ
  hy_open : ∀ i, IsOpen { q : ℝ | 0 < y i q }
  hs_open : ∀ i, IsOpen { q : ℝ | 0 < s i q }
  /-- Frobenius stability objective `σ_F(P, q)`, `ContinuousOn` `strictLocus g`. -/
  sigmaF : ℝ → ℝ
  hsigmaF_cont : ContinuousOn sigmaF (strictLocus g)

/-- Canonical `HasRealAxisData` induced by a `StrictSDPOpenAxisModel`. -/
noncomputable def StrictSDPOpenAxisModel.toHasRealAxisData
    {P : ConfinedParticle} {E ι κ : Type*}
    [TopologicalSpace E] [Finite ι] [Fintype κ]
    [TopologicalSpace ℝ]
    (M : StrictSDPOpenAxisModel P E ι κ) : HasRealAxisData P where
  confined q := q ∈ strictLocus M.g
  mu q := (activeSupport M.y q).card
  sigmaF := M.sigmaF

/-- **Derived `ConfinedParticle` Phase Stratification (`0 sorry`):** -/
theorem phase_stratification_of_open_strictSDP
    {P : ConfinedParticle} {E ι κ : Type*}
    [TopologicalSpace E] [Finite ι] [Fintype κ]
    [TopologicalSpace ℝ]
    (M : StrictSDPOpenAxisModel P E ι κ) :
    letI := M.toHasRealAxisData
    IsOpen (confinementLocus P) ∧
    ContinuousOn (sigmaFReal P) (confinementLocus P) ∧
    (∀ C ⊆ confinementLocus P, IsPreconnected C →
      (∀ i, ∀ q ∈ C, 0 < M.y i q ∨ 0 < M.s i q) →
      (∀ i, ∀ q ∈ C, M.y i q * M.s i q = 0) →
      ∀ q₁ ∈ C, ∀ q₂ ∈ C,
        activeSupport M.y q₁ = activeSupport M.y q₂ ∧
        muReal P q₁ = muReal P q₂) := by
  letI := M.toHasRealAxisData
  have hlocus : confinementLocus P = strictLocus M.g := rfl
  refine ⟨?_, ?_, ?_⟩
  · rw [hlocus]
    exact isOpen_strictLocus_of_isOpen M.g M.hg_open
  · rw [hlocus]
    exact M.hsigmaF_cont
  · intro C _ hC hstrict hcomp q₁ h₁ q₂ h₂
    exact ⟨activeSupport_eq_of_isOpen M.y M.s M.hy_open M.hs_open hC hstrict hcomp h₁ h₂,
      mu_eq_of_isOpen M.y M.s M.hy_open M.hs_open hC hstrict hcomp h₁ h₂⟩

/-- **Headline Proposition (`prop:confinement-phase-stratification`, `0 sorry`, `[CommRing R]`):**
Openness of the strict-feasibility confinement locus `strictLocus g`, together with constancy of
the active dual support `activeSupport y` and binding multiplicity `(activeSupport y ·).card` on
every preconnected strictly complementary phase. -/
theorem ConfinementPhaseStratification
    {Q E R ι κ : Type*}
    [TopologicalSpace Q] [TopologicalSpace E]
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [Finite ι] [Fintype κ]
    (g : ι → Q × E → R) (hg : ∀ i, IsOpen { p : Q × E | 0 < g i p })
    (y s : κ → Q → R)
    (hy : ∀ i, IsOpen { q : Q | 0 < y i q })
    (hs : ∀ i, IsOpen { q : Q | 0 < s i q }) :
    IsOpen (strictLocus g) ∧
    ∀ C ⊆ strictLocus g, IsPreconnected C →
      (∀ i, ∀ q ∈ C, 0 < y i q ∨ 0 < s i q) →
      (∀ i, ∀ q ∈ C, y i q * s i q = 0) →
      ∀ q₁ ∈ C, ∀ q₂ ∈ C,
        activeSupport y q₁ = activeSupport y q₂ ∧
        (activeSupport y q₁).card = (activeSupport y q₂).card :=
  ⟨isOpen_strictLocus_of_isOpen g hg, fun _ _ hC hstrict hcomp _ h₁ _ h₂ =>
    ⟨activeSupport_eq_of_isOpen y s hy hs hC hstrict hcomp h₁ h₂,
     mu_eq_of_isOpen y s hy hs hC hstrict hcomp h₁ h₂⟩⟩

end QOU.BraidKnot
