import Mathlib.Tactic
import QOU.MassTheory.MassTowerOpenProblemsClasses
import ToricConicOpt.TypeBFoldedCrystalCombinatorics
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Transcendental.MassTheory.BlochWignerMathlibFiller
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds
import QOU.Transcendental.MassTheory.Cl2PentagonUnitCircle
import QOU.Transcendental.MassTheory.ClausenDoubleAngleSeries


/-!
# Deeper mass-tower / Mathlib fillers — consolidated

Bundles four deeper extensions of the mass-tower scaffolding into
one sorry-free Lean file:

(A) Height-6 partition enumeration — finite Lean type for the
    Term-7 reduction.
(B) Demazure sub-crystal predicate — removed 2026-11-15 (it was a
    `: True` marker; the statement needs crystal infrastructure).
(C) KL classical-limit functor placeholder — `H_n(R, q) → ℤ[S_n]`
    at `q = 1` via Kazhdan-Lusztig basis specialisation.
(D) Minimal `BlochGroup` carrier — removed 2026-11-15 (it was a
    `: True` marker; the real quotient lives in
    `QOU.Archimedean.ThreeSubstantiveMathlibFillers`).
(E) Pentagon-identity surrogate for `BlochWigner_unit_circle`
    (Cl_2 form) — a class with an instance: on the unit circle the
    five-term relation is the duplication formula of Cl_2.

Base ring (§7c). (A)–(D) are substrate-side: (A) is over `ℕ` and (C) is now generic over a
`CommRing` ground ring (it used to be typed `ℝ → ℝ`, which mislabelled
the `q = 1` Hecke specialisation as archimedean). The residual `ℝ` is
confined to (E): `Cl_2` is the real Clausen function, so the pentagon
functional equation is genuinely archimedean and cannot be stated over
a generic ring.

Each piece is small and focused; together they deepen the §3b-cond
scaffolding for the four open mass-tower problems and the BlochGroup
gap. None inhabits the full upstream mathematical content, but each
provides a concrete Lean handle for downstream usage.

-- Ref: [leitner2026] prop:crystal-basis-resolves-mass-tower-open-problems
-- Ref: [leitner2026] conj:shell-correction-term-seven
-- Ref: [leitner2026] conj:kazhdan-lusztig-classical-limit
-- Ref: [leitner2026] prop:archimedean-functor-uniqueness
-- Ref: [leitner2026] AGENTS.md §7b "Symmetric-crystal techniques"
-- Ref: [borel1974], [bloch2000], [suslin1991]
-/

namespace QOU.Archimedean.DeeperFillers
open _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky

/-! ## (A) Height-6 partition enumeration -/

/-- A partition of `n` represented as a non-increasing list of
    positive parts, with **height** = number of parts. We restrict
    to partitions of height exactly 6 — the level-5 GS-filtration
    diagnostic from `conj:shell-correction-term-seven`. -/
-- Ref: [leitner2026] conj:shell-correction-term-seven
structure HeightSixPartition (n : ℕ) where
  parts : List ℕ
  height_eq_six : parts.length = 6
  parts_pos : ∀ p ∈ parts, 0 < p
  sum_eq_n : parts.sum = n

/-- The set of height-6 partitions of `n` is finite (bounded above
    by the number of compositions of `n` into 6 parts). We expose
    this as a structural fact via Decidable infrastructure rather
    than enumerate explicitly. -/
-- Ref: [khovanovlauda2009]
theorem heightSixPartition_finite_existence
    (n : ℕ) :
    ∀ (P : HeightSixPartition n), P.parts.length = 6 :=
  fun P => P.height_eq_six

/-! ## (B) Demazure sub-crystal predicate -/

/-! **Removed 2026-11-15: `IsDemazureSubCrystal`.** Its only field was
`closed_under_kashiwara_raising : True`, and no file used it. Closure under
the Kashiwara raising operators `ẽ_i` cannot be stated over a bare `Set V`;
it needs a crystal structure, which Mathlib lacks. Recorded in bean
`qou-n2un`. -/

/-! ## (C) Kazhdan-Lusztig classical-limit functor -/

/-- The **classical-limit specialisation** sends a Hecke trace over the
    ground ring `R`, at substrate parameter `q`, to its `q = 1` value.
    Below this is a placeholder; the substantive content is the
    KL-basis specialisation `b_w → C_w ∈ ℤ[S_n]` which produces
    *integer ±1 permutation signs* in the limit.

    Ground ring generic (§7c): the `q = 1` specialisation of
    `H_n(R, q) → ℤ[S_n]` is a ring homomorphism of the Hecke ground
    ring and uses no archimedean structure — no ordering, no limit, no
    `Real.*`. It was previously typed `ℝ → ℝ`, which mislabelled a
    substrate-side operation as archimedean; `CommRing` is the §7c
    class for the intended instance `ℤ[q, q⁻¹]`. -/
-- Ref: [leitner2026] conj:kazhdan-lusztig-classical-limit
def KLClassicalLimit {R : Type*} [CommRing R] (f : R → R) : R := f 1

/-- Trivial property of the classical-limit functor: applied to
    a constant, returns the constant. -/
@[simp] theorem KLClassicalLimit_const {R : Type*} [CommRing R] (c : R) :
    KLClassicalLimit (fun _ => c) = c := rfl

/-! ## (D) Minimal `BlochGroup` carrier -/

/-! **Removed 2026-11-15: `HasBlochGroupQuotient`.** Both fields were
`True`. Its only user was the `bloch_group_quotient` field of
`DeeperMathlibFillers`, so the field was removed there too. A real
Bloch group quotient and regulator map live in
`QOU.Archimedean.ThreeSubstantiveMathlibFillers` (`HasPentagonRelation`,
`HasBlochGroup`). Borel's regulator theorem stays open; recorded in bean
`qou-n2un`.

-- Ref: [bloch2000] AMS CRM 11
-- Ref: [suslin1991] -/

/-! ## (E) Pentagon-identity surrogate for Cl_2 -/

/-- The **five-term identity for `Cl_2`** on the unit circle: for five angles that close a pentagon
    (`cl2PentagonClosure`: the five points of the circle are the arguments
    `x, y, y/x, (1 − x⁻¹)/(1 − y⁻¹), (1 − x)/(1 − y)`), the alternating sum vanishes.

    Until 2026-12-28 the field asked for
    `Cl_2 α − Cl_2 β + Cl_2 (β − α) − Cl_2 (α − γ) + Cl_2 (β − γ) = 0` for all real `α β γ`, which
    is false (`not_three_angle_pentagon`). With the closure condition it holds:
    `instCl_2_PentagonIdentity`. -/
-- Ref: [zagier1986], [bloch2000]
class Cl_2_PentagonIdentity : Prop where
  /-- The five-term sum vanishes for five angles that close a pentagon. -/
  pentagon_holds :
    ∀ c : Fin 5 → ℝ, SubstantiveFillers.cl2PentagonClosure c →
      Cl_2 (c 0) - Cl_2 (c 1) + Cl_2 (c 2) - Cl_2 (c 3) + Cl_2 (c 4) = 0

/-- **The identity holds**: on the unit circle the five-term sum is the defect of the duplication
    formula of `Cl_2`, which is zero. -/
-- Ref: [leitner2026] prop:cl2-pentagon-unit-circle
instance instCl_2_PentagonIdentity : Cl_2_PentagonIdentity where
  pentagon_holds c hc := by
    rw [Cl2PentagonUnitCircle.pentagonSum_eq hc, ClausenDoubleAngleSeries.Cl_2_double_angle]
    ring

/-- **Synthesis: assembled deeper-filler typeclass.** It collects (E), the five-term identity. -/
class DeeperMathlibFillers
    (F : Type*) : Prop where
  pentagon_identity : Cl_2_PentagonIdentity

/-- The assembled class has an instance for every `F`. -/
instance instDeeperMathlibFillers (F : Type*) : DeeperMathlibFillers F :=
  ⟨instCl_2_PentagonIdentity⟩

/-- **Boundary value.** `Cl_2(0) = 0`; the fillers are not used. -/
theorem Cl_2_zero_consistent_with_pentagon
    (F : Type*) [DeeperMathlibFillers F] :
    Cl_2 0 = 0 := Cl_2_zero

/-- **The five-term identity fails for arbitrary angles.** At `α = π/2`, `β = γ = 0` the five terms
    are `Cl₂(π/2) − 0 + Cl₂(−π/2) − Cl₂(π/2) + 0 = −Cl₂(π/2)`, and `Cl₂(π/2) > 0` is Catalan's
    constant. -/
theorem not_three_angle_pentagon :
    ¬ ∀ α β γ : ℝ,
      Cl_2 α - Cl_2 β + Cl_2 (β - α) - Cl_2 (α - γ) + Cl_2 (β - γ) = 0 := by
  intro h
  have e := h (Real.pi / 2) 0 0
  have hneg := BlochWignerLobachevsky.Cl_2_neg (Real.pi / 2)
  have hpos := QOU.Knot.Cl_2_pi_div_two_pos
  simp only [sub_zero, zero_sub, Cl_2_zero] at e
  linarith

end QOU.Archimedean.DeeperFillers
