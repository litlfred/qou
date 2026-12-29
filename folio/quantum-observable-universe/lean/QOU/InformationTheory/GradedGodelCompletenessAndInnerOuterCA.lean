/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.InformationTheory.BoundedObservationalCompleteness
import QOU.InformationTheory.QGameOfLife
import QOU.InformationTheory.GeometryOfIncompleteness
import QOU.InformationTheory.JetHorizon
import QOU.Core.LawvereCut
import QOU.Core.LawvereFixedPoint
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Finset.Image
import Mathlib.Data.ZMod.Basic

/-!
# `QOU.Information.GradedGodelCompletenessAndInnerOuterCA` — Inner vs Outer Cellular Automata, Intent Back-Action, Counting-Ring Accuracy Towers, & Graded Gödel Completeness

Formalisation of `thm:graded-observational-completeness-and-inner-outer-ca` (`Bean qou-ggdl`,
`0 sorry`, `0` custom `axiom`, `0 Real.*`, `0` `native_decide`, `0` self-assuming projections):

1. **§1 — Inner vs Outer Cellular Automaton & Intent/Actuation Back-Action (Lawvere 1969, Wolpert 2008):**
   - `CellularUniverse S` (instantiable directly from `QOU.Information.qGameOfLife`) and
     `OuterObserver U Obs`: a read-only external observer (`observe : S → Obs`) exerts **zero
     back-action** on `S`; whenever `observe` intertwines `U.step` with `outerStep`, iterating
     `outerStep` for `N` ticks exactly predicts every `N`-step trajectory property
     (`outer_observer_exact_trajectory`, `outer_observer_decides_every_property`).
   - `lawvere_diagonal_obstruction` & `inner_intent_cannot_self_decide`: when an inner observer
     both observes and actuates back on the coupled cellular universe `S_in × S_env` with a
     fixed-point-free counter-action `neg : Ω → Ω` (`∀ ω, neg ω ≠ ω`, concretely `Bool.not`),
     no internal predictor `predict : S_in → (S_in → Ω)` is surjective; moreover, for **any**
     type `Code` of candidate self-predictors `evalPred : Code → Code → Bool`, we construct an
     explicit **reversible two-sided-invertible `qGameOfLife` cellular automaton** on `Code × Bool`
     (`counterIntentGate`, proved bijective via `qGameOfLife_reversible_of_gate_inverses`)
     whose single tick defeats every predictor `c : Code` on `(c, false)`.
   - Connects directly to `QOU.Information.Inaccessible` (`GeometryOfIncompleteness.lean`): every
     unguarded diagonal counter-intent specification defines an inaccessible degree-0 datum
     (`diagonal_datum_inaccessible`).

2. **§2 — Observational Accuracy Tower, Ontological Counting-Ring Tower, & Guarded Fixed-Point Resolution (Birkedal et al. 2012, Löb 1955):**
   - `AccuracyTower` (`Stage : ℕ → Type*`, `restrict : ∀ N, Stage (N + 1) → Stage N`) and
     `CountingRingTower` (`R : ℕ → Type*` with `[∀ N, CommRing (R N)]` and coherent ring
     homomorphisms `proj : ∀ N, R (N + 1) →+* R N`, where transcribing the aether `Aether` via
     `τ : ∀ N, Aether → R N` with `proj N (τ (N + 1) a) = τ N a` monotonically shrinks
     observational indistinguishability `indistinguishableAt_antitone`, concretely instantiated by
     the dyadic counting tower `ZMod (2 ^ (N + 1))`).
   - `GuardedFeedbackOp T` & **`guarded_feedback_unique_consistent_jet` (Banach–Lawvere–Löb
     Guarded Fixed-Point Theorem):** Every 1-tick guarded self-referential intent-observation
     operator admits a **unique** globally coherent jet section `x* : ∀ N, T.Stage N`
     (`G.apply x* = x*` and `∀ N, T.restrict N (x* (N + 1)) = x* N`) with **zero contradiction at
     every finite accuracy order `N`**.
   - **`horizon_degree_zero_obstruction` & `guardedCounterIntentJetHorizon`:** Instantiating on
     `boolJetTower` (`Stage N = Fin (N + 1) → Bool`) with negated diagonal feedback (`Bool.not` of
     the top bit) produces a unique coherent jet across all `N : ℕ`, yet its frontier bit
     `N ↦ x* N (Fin.last N)` alternates `(Bool.not^[N]) b₀` and admits **no** stabilizing degree-0
     limit `L : Bool` (`¬ ∃ L N₀, ∀ N ≥ N₀, x* N (Fin.last N) = L`), furnishing a concrete
     inhabited `QOU.JetHorizon` (`Γ(𝓗, A₀) = 0` with non-vanishing degree-1 and degree-2 jets).

3. **§3 — Graded Gödel Completeness & Stratified Consistency Reflection (`N` vs `N + 1`, Gödel 1930/1931, Pudlák 1986):**
   - `ObsFormula S`: order-`N` observational logic with atomic predicates, `⊥`, `⇒`, derived
     `¬, ∧, ∨`, and bounded stage quantifiers `∀_N` (`forallObs`) and `∃_N` (`existsObs`).
   - Genuine mutual inductive signed analytic tableau (`VerifiableAt`, `RefutableAt`) + Hilbert
     stage calculus (`ProvableOn` with `stage_exhaustion`, `modus_ponens`, `ex_falso`).
   - **`graded_soundness_and_completeness`**: `ProvableOn adm φ ↔ SemanticallyValidOn adm φ`.
   - **`graded_conservative_extension`**: Pullback (`ObsFormula.comap`) along `T.restrict N`
     preserves truth and provability whenever `(adm (N + 1)).image (T.restrict N) = adm N`
     (satisfied unconditionally by `boolJetTower` on `Finset.univ`).
   - **`outer_order_proves_inner_consistency`**: Any inhabited stage-`(N + 1)` state space whose
     restriction lands in `adm N` both refutes `ProvableOn (adm N) .bot` (`¬ ProvableOn (adm N) .bot`)
     and syntactically proves the pulled-back consistency reflection sentence inside order `N + 1`,
     while unguarded self-decidability within a single unstratified stage remains blocked by §1.

-- Ref: [leitner2026] thm:graded-observational-completeness-and-inner-outer-ca
-- Ref: [goedel1930] Kurt Gödel, Monatshefte für Math. Phys. 37 (1930), 349-360, doi:10.1007/BF01696781
-- Ref: [goedel1931] Kurt Gödel, Monatshefte für Math. Phys. 38 (1931), 173-198, doi:10.1007/BF01700692
-- Ref: [turing1936] Alan M. Turing, Proc. London Math. Soc. (2) 42 (1936), 230-265
-- Ref: [loeb1955] M. H. Löb, J. Symbolic Logic 20 (1955), 115-118, doi:10.2307/2266895
-- Ref: [lawvere1969] F. William Lawvere, Lecture Notes in Math. 92 (1969), 134-145, doi:10.1007/BFb0080769
-- Ref: [lawvere1973] F. William Lawvere, Rend. Sem. Mat. Fis. Milano 43 (1973), 135-166
-- Ref: [pudlak1986] Pavel Pudlák, Studies in Logic and the Foundations of Math. 120 (1986), 165-196, doi:10.1016/S0049-237X(08)70462-2
-- Ref: [wolpert2008] David H. Wolpert, Physica D 237 (2008), 1257-1281, doi:10.1016/j.physd.2008.03.040
-- Ref: [birkedal2012] L. Birkedal, R. E. Møgelberg, J. Schwinghammer, K. Støvring, LMCS 8(4:1) (2012), doi:10.2168/LMCS-8(4:1)2012
-/

set_option autoImplicit false

namespace QOU.Information

universe u v

/-! ## §1 — Inner vs Outer Cellular Automata & Intent/Actuation Back-Action -/

section InnerVsOuterCA

/-- A discrete-tick cellular universe on carrier state space `S`. -/
structure CellularUniverse (S : Type u) where
  /-- Single Planck-tick deterministic evolution map. -/
  step : S → S

/-- Canonical instantiation of `CellularUniverse` from a `QOU.Information.qGameOfLife` local gate
schedule (`QGameOfLife.lean`). -/
def CellularUniverse.ofQGameOfLife {L : Type u} (localGates : List (L → L)) : CellularUniverse L where
  step := qGameOfLife localGates

/-- Reversibility transfers directly from paired inverse gate schedules to
`CellularUniverse.ofQGameOfLife`. -/
theorem CellularUniverse.ofQGameOfLife_bijective {L : Type u}
    (localGates invGates : List (L → L))
    (hlen : localGates.length = invGates.length)
    (hpair : ∀ p ∈ List.zip localGates invGates,
      Function.LeftInverse p.2 p.1 ∧ Function.RightInverse p.2 p.1) :
    Function.Bijective (CellularUniverse.ofQGameOfLife localGates).step :=
  (qGameOfLife_reversible_of_gate_inverses localGates invGates hlen hpair).2.2

/-- **Outer Observer (`OuterObserver`):**
An external read-only observer of `U : CellularUniverse S` with observation map `observe : S → Obs`
exerting **zero back-action** on `S`, equipped with a tracking transition `outerStep : Obs → Obs`
intertwining `U.step`. -/
structure OuterObserver {S : Type u} (U : CellularUniverse S) (Obs : Type v) where
  /-- Read-only coarse or exact observation functor (`S` evolves via `U.step` unperturbed). -/
  observe : S → Obs
  /-- Outer simulation step on `Obs`. -/
  outerStep : Obs → Obs
  /-- Dynamical intertwining (`observe ∘ U.step = outerStep ∘ observe`). -/
  equivariant : ∀ s : S, observe (U.step s) = outerStep (observe s)

/-- **Exact `N`-Tick Trajectory Prediction for an Outer Observer (`0 sorry`):**
Because an outer observer does not actuate back into `S`, iterating `outerStep` `N` times agrees
identically with observing `S` after `N` cellular ticks. -/
theorem outer_observer_exact_trajectory {S : Type u} {Obs : Type v}
    {U : CellularUniverse S} (O : OuterObserver U Obs) (N : ℕ) (s : S) :
    (O.outerStep^[N]) (O.observe s) = O.observe ((U.step^[N]) s) := by
  induction N with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih, O.equivariant]

/-- **Sound & Complete Decidability of All `N`-Tick Outer Trajectory Properties (`0 sorry`):**
Every boolean observable predicate `P : Obs → Bool` at tick `N` is decided without contradiction
from the initial outer observation `O.observe s` alone. -/
theorem outer_observer_decides_every_property {S : Type u} {Obs : Type v}
    {U : CellularUniverse S} (O : OuterObserver U Obs)
    (P : Obs → Bool) (N : ℕ) (s : S) :
    P ((O.outerStep^[N]) (O.observe s)) = P (O.observe ((U.step^[N]) s)) := by
  rw [outer_observer_exact_trajectory O N s]

/-- Boolean negation has no fixed point (`!b ≠ b`). -/
theorem bool_not_no_fixed_point (b : Bool) : (!b) ≠ b := by
  cases b <;> decide

/-- **Lawvere's Fixed-Point / Diagonal Obstruction (`lawvere_diagonal_obstruction`, Lawvere 1969):**
Whenever the outcome/truth object `Ω` admits a fixed-point-free counter-action `neg : Ω → Ω`
(`∀ ω, neg ω ≠ ω`), **no** internal parameterization `predict : S_in → (S_in → Ω)` is surjective:
the diagonal counter-intent profile `fun s => neg (predict s s)` disagrees with `predict p` at the
self-referential input `p` for every `p : S_in`. -/
theorem lawvere_diagonal_obstruction {S_in : Type u} {Ω : Type v}
    (neg : Ω → Ω) (hno_fp : ∀ ω : Ω, neg ω ≠ ω)
    (predict : S_in → (S_in → Ω)) :
    (∀ p : S_in, predict p p ≠ neg (predict p p)) ∧
    ¬ Function.Surjective predict := by
  have hdiag : ∀ p : S_in, predict p p ≠ neg (predict p p) :=
    fun p heq => hno_fp (predict p p) heq.symm
  refine ⟨hdiag, ?_⟩
  intro hsurj
  obtain ⟨p, hp⟩ := hsurj (fun s => neg (predict s s))
  exact hdiag p (congrFun hp p)

/-- **Reversible Counter-Intent Cellular Gate (`counterIntentGate`):**
Given any repertoire `Code` of candidate self-predictors `evalPred : Code → Code → Bool`, the
coupled inner-state + ancilla space `Code × Bool` carries the local gate
`(c, b) ↦ (c, xor b (!(evalPred c c)))`, where inner program `c` actuates its negated self-forecast
into the environment bit `b`. -/
def counterIntentGate {Code : Type u} (evalPred : Code → Code → Bool)
    (state : Code × Bool) : Code × Bool :=
  (state.1, Bool.xor state.2 (!(evalPred state.1 state.1)))

/-- `counterIntentGate` is a strict involution (`LeftInverse` and `RightInverse` to itself),
so `[counterIntentGate evalPred]` forms a reversible `qGameOfLife` circuit. -/
theorem counterIntentGate_involutive {Code : Type u} (evalPred : Code → Code → Bool) :
    Function.Involutive (counterIntentGate evalPred) := by
  rintro ⟨c, b⟩
  unfold counterIntentGate
  simp only [Prod.mk.injEq, true_and]
  cases b <;> cases evalPred c c <;> rfl

/-- **Inhabited Reversible Counter-Intent `qGameOfLife` Automaton (`inner_intent_cannot_self_decide`,
Wolpert 2008 + Lawvere 1969, `0 sorry`):**
For **any** repertoire `Code` of candidate inner predictors `evalPred : Code → Code → Bool`:
1. The single-gate `qGameOfLife` cellular automaton `[counterIntentGate evalPred]` on `Code × Bool`
   is **bijective / reversible** (discharged via `qGameOfLife_reversible_of_gate_inverses`);
2. Starting from the blank environment ancilla `false`, **every** inner predictor `c : Code` fails
   to predict the post-actuation environment bit `(qGameOfLife [counterIntentGate evalPred] (c, false)).2`
   on its own configuration `c`. -/
theorem inner_intent_cannot_self_decide {Code : Type u}
    (evalPred : Code → Code → Bool) :
    Function.Bijective (qGameOfLife [counterIntentGate evalPred]) ∧
    ∀ c : Code,
      evalPred c c ≠ (qGameOfLife [counterIntentGate evalPred] (c, false)).2 := by
  have hinv := counterIntentGate_involutive evalPred
  have hbij : Function.Bijective (qGameOfLife [counterIntentGate evalPred]) := by
    refine (qGameOfLife_reversible_of_gate_inverses
      [counterIntentGate evalPred] [counterIntentGate evalPred] rfl ?_).2.2
    intro p hp
    simp only [List.zip_cons_cons, List.zip_nil_right, List.mem_singleton] at hp
    subst hp
    exact ⟨hinv, hinv⟩
  refine ⟨hbij, fun c => ?_⟩
  simp only [qGameOfLife, List.foldl_cons, List.foldl_nil, counterIntentGate, Bool.false_xor]
  exact fun heq => bool_not_no_fixed_point (evalPred c c) heq.symm

/-- **Bridge to `GeometryOfIncompleteness.Inaccessible` (`diagonal_datum_inaccessible`):**
Whenever `FormallyProvable : (S_in → Bool) → Prop` is sound with respect to an internal enumeration
`predict : S_in → (S_in → Bool)` (`FormallyProvable f → ∃ p, predict p = f`), the Lawvere diagonal
counter-intent function `fun s => !(predict s s)` defines a `DegreeZeroDatum` that is formally
`Inaccessible` behind the degree-0 horizon (`Γ(𝓗, A₀) = 0`), regardless of physical step budget. -/
theorem diagonal_datum_inaccessible {S_in : Type u}
    (predict : S_in → (S_in → Bool))
    (FormallyProvable : (S_in → Bool) → Prop)
    (hsound : ∀ f : S_in → Bool, FormallyProvable f → ∃ p : S_in, predict p = f)
    (steps : ℕ → ℕ) :
    Inaccessible FormallyProvable
      ⟨fun s => !(predict s s), steps⟩ := by
  apply inaccessible_of_unprovable
  intro hprov
  obtain ⟨p, hp⟩ := hsound _ hprov
  exact (lawvere_diagonal_obstruction Bool.not bool_not_no_fixed_point predict).1 p
    (congrFun hp p)

end InnerVsOuterCA

/-! ## §2 — Observational Accuracy Tower, Counting-Ring Transcription, & Guarded Resolution -/

section GuardedAccuracyTower

/-- **Observational Accuracy Tower (`AccuracyTower`, Topos of Trees `Set^{ℕᵒᵖ}`):**
A projective system of finite-accuracy observational state spaces `Stage N` linked by coarse-graining
restriction maps `restrict N : Stage (N + 1) → Stage N` (truncating order-`(N + 1)` jets / light-cone
shells to order `N`). -/
structure AccuracyTower where
  /-- Observable state space resolved up to accuracy order `N`. -/
  Stage : ℕ → Type u
  /-- Forgetful restriction from accuracy order `N + 1` to accuracy order `N`. -/
  restrict : ∀ N : ℕ, Stage (N + 1) → Stage N

/-- A sequence `x : ∀ N, T.Stage N` is a **projectively coherent jet section** if truncating
`x (N + 1)` recovers `x N` at every accuracy order `N`. -/
def AccuracyTower.IsCoherentSection (T : AccuracyTower.{u}) (x : ∀ N : ℕ, T.Stage N) : Prop :=
  ∀ N : ℕ, T.restrict N (x (N + 1)) = x N

/-- **Constructive Counting-Ring Accuracy Tower (`CountingRingTower`):**
Models the staged transcription of the physical aether `Aether` into a projective tower of
commutative counting rings `R N` (`[CommRing (R N)]`) linked by ring homomorphisms
`proj N : R (N + 1) →+* R N`, so every counting-ring tower canonically induces an `AccuracyTower`. -/
structure CountingRingTower where
  /-- Order-`N` commutative counting ring `R_N`. -/
  RingAt : ℕ → Type u
  commRingAt : ∀ N : ℕ, CommRing (RingAt N)
  /-- Coarse-graining ring homomorphism `π_N : R_{N+1} →+* R_N`. -/
  proj : ∀ N : ℕ, @RingHom (RingAt (N + 1)) (RingAt N)
    (commRingAt (N + 1)).toNonAssocSemiring (commRingAt N).toNonAssocSemiring

attribute [instance] CountingRingTower.commRingAt

/-- Underlying `AccuracyTower` of a `CountingRingTower`. -/
def CountingRingTower.toAccuracyTower (C : CountingRingTower.{u}) : AccuracyTower.{u} where
  Stage := C.RingAt
  restrict N r := C.proj N r

/-- Coherent transcription `τ_N : Aether → R_N` of an unknown aether `Aether` into `C : CountingRingTower`. -/
structure AetherTranscription (Aether : Type v) (C : CountingRingTower.{u}) where
  /-- Order-`N` transcription map into the counting ring `C.RingAt N`. -/
  transcribe : ∀ N : ℕ, Aether → C.RingAt N
  /-- Coarse-graining a stage-`(N + 1)` transcription recovers the stage-`N` transcription. -/
  coherent : ∀ (N : ℕ) (a : Aether), C.proj N (transcribe (N + 1) a) = transcribe N a

/-- Observational indistinguishability of two aether states `a₁, a₂` at counting order `N`. -/
def AetherTranscription.IndistinguishableAt {Aether : Type v} {C : CountingRingTower.{u}}
    (τ : AetherTranscription Aether C) (N : ℕ) (a₁ a₂ : Aether) : Prop :=
  τ.transcribe N a₁ = τ.transcribe N a₂

/-- **Monotonicity of Observational Resolution (`indistinguishableAt_antitone`, `0 sorry`):**
Learning to count at finer ring stages `M ≤ N` monotonically shrinks observational
indistinguishability (`IndistinguishableAt N a₁ a₂ → IndistinguishableAt M a₁ a₂`). -/
theorem AetherTranscription.indistinguishableAt_antitone {Aether : Type v}
    {C : CountingRingTower.{u}} (τ : AetherTranscription Aether C)
    {M N : ℕ} (hMN : M ≤ N) {a₁ a₂ : Aether}
    (hN : τ.IndistinguishableAt N a₁ a₂) :
    τ.IndistinguishableAt M a₁ a₂ := by
  induction N, hMN using Nat.le_induction with
  | base => exact hN
  | succ k _ ih =>
    apply ih
    unfold IndistinguishableAt at hN ⊢
    rw [← τ.coherent k a₁, ← τ.coherent k a₂, hN]

/-- Concrete dyadic `[CommRing]` counting tower `R_N = ZMod (2 ^ (N + 1))` with canonical
surjective ring homomorphisms `ZMod.castHom : ZMod (2 ^ (N + 2)) →+* ZMod (2 ^ (N + 1))`. -/
def dyadicCountingRingTower : CountingRingTower.{0} where
  RingAt N := ZMod (2 ^ (N + 1))
  commRingAt _ := inferInstance
  proj N := ZMod.castHom (pow_dvd_pow 2 (Nat.le_succ (N + 1))) (ZMod (2 ^ (N + 1)))

/-- **1-Tick Guarded / Stage-Contractive Feedback Operator (`GuardedFeedbackOp`, Birkedal et al. 2012):**
An inner intent-observation feedback law where:
- order `0` is initialized by `init0 : T.Stage 0`, and
- the order-`(N + 1)` post-actuation state `nextStage N s` depends **only** on the order-`N`
  observation `s : T.Stage N` (causal 1-tick / `▹` guardedness) and refines `s` coherently
  (`T.restrict N (nextStage N s) = s`). -/
structure GuardedFeedbackOp (T : AccuracyTower.{u}) where
  /-- Coarse order-`0` seed observation. -/
  init0 : T.Stage 0
  /-- Causal stage-`(N + 1)` refinement incorporating back-action from stage `N`. -/
  nextStage : ∀ N : ℕ, T.Stage N → T.Stage (N + 1)
  /-- Refinement compatibility: truncating the stage-`(N + 1)` state back to order `N` leaves the
  already-settled order-`N` record intact. -/
  coherent_step : ∀ (N : ℕ) (s : T.Stage N), T.restrict N (nextStage N s) = s

namespace GuardedFeedbackOp

variable {T : AccuracyTower.{u}}

/-- Induced endomorphism on tower sections `∀ N, T.Stage N`. -/
def apply (G : GuardedFeedbackOp T) (x : ∀ N : ℕ, T.Stage N) : ∀ N : ℕ, T.Stage N
  | 0 => G.init0
  | N + 1 => G.nextStage N (x N)

/-- Constructive canonical jet section built recursively across accuracy orders `N = 0, 1, 2, ...`. -/
def fixedPoint (G : GuardedFeedbackOp T) : ∀ N : ℕ, T.Stage N
  | 0 => G.init0
  | N + 1 => G.nextStage N (G.fixedPoint N)

/-- `G.fixedPoint` is an exact fixed point of `G.apply`. -/
theorem fixedPoint_apply_eq (G : GuardedFeedbackOp T) :
    G.apply G.fixedPoint = G.fixedPoint := by
  funext N
  cases N <;> rfl

/-- `G.fixedPoint` is projectively coherent across all accuracy orders `N : ℕ`. -/
theorem fixedPoint_coherent (G : GuardedFeedbackOp T) :
    T.IsCoherentSection G.fixedPoint := by
  intro N
  exact G.coherent_step N (G.fixedPoint N)

/-- **Banach–Lawvere–Löb Guarded Fixed-Point Theorem (`guarded_feedback_unique_consistent_jet`, `0 sorry`):**
Every guarded self-referential intent-observation operator `G : GuardedFeedbackOp T` admits a
**unique** fixed point `G.fixedPoint`, and that unique fixed point is globally coherent across all
finite accuracy orders `N : ℕ` — completely dissolving the ungraded Lawvere diagonal paradox. -/
theorem guarded_feedback_unique_consistent_jet (G : GuardedFeedbackOp T) :
    G.apply G.fixedPoint = G.fixedPoint ∧
    T.IsCoherentSection G.fixedPoint ∧
    ∀ y : (∀ N : ℕ, T.Stage N), G.apply y = y ↔ y = G.fixedPoint := by
  refine ⟨G.fixedPoint_apply_eq, G.fixedPoint_coherent, fun y => ⟨?_, ?_⟩⟩
  · intro hy
    funext N
    induction N with
    | zero =>
      have h0 := (congrFun hy 0).symm
      simpa [apply, fixedPoint] using h0
    | succ n ih =>
      have hn := (congrFun hy (n + 1)).symm
      simp only [apply, fixedPoint] at hn ⊢
      rw [hn, ih]
  · rintro rfl
    exact G.fixedPoint_apply_eq

end GuardedFeedbackOp

/-- Stage carrier `Fin (N + 1) → Bool` of finite boolean jets up to order `N`. -/
abbrev BoolJetStage (N : ℕ) : Type := Fin (N + 1) → Bool

/-- **Concrete Boolean Jet Tower (`boolJetTower`):**
At accuracy order `N`, an observable jet is a bit-tuple `Fin (N + 1) → Bool` recording ticks
`0, 1, ..., N`, with `restrict N` forgetting the newly resolved bit at `Fin.last (N + 1)`. -/
def boolJetTower : AccuracyTower.{0} where
  Stage := BoolJetStage
  restrict _ f i := f i.castSucc

instance instFintypeBoolJetStage (N : ℕ) : Fintype (boolJetTower.Stage N) :=
  inferInstanceAs (Fintype (Fin (N + 1) → Bool))

instance instDecidableEqBoolJetStage (N : ℕ) : DecidableEq (boolJetTower.Stage N) :=
  inferInstanceAs (DecidableEq (Fin (N + 1) → Bool))

/-- **Negated Diagonal Feedback Operator on `boolJetTower` (`negatedDiagonalFeedback`):**
At order `0` the bit is `b₀`; at each order `N + 1`, the inner observer reads its settled order-`N`
frontier bit `f (Fin.last N)` and actuates the **logical negation** `!(f (Fin.last N))` at the new
slot `Fin.last (N + 1)` via `Fin.snoc`. -/
def negatedDiagonalFeedback (b₀ : Bool) : GuardedFeedbackOp boolJetTower where
  init0 := fun _ => b₀
  nextStage N f := @Fin.snoc (N + 1) (fun _ => Bool) f (!(f (Fin.last N)))
  coherent_step N f := by
    funext i
    exact Fin.snoc_castSucc (α := fun _ => Bool) ..

/-- At accuracy order `N + 1`, the frontier bit of `(negatedDiagonalFeedback b₀).fixedPoint` is the
exact negation of the order-`N` frontier bit. -/
theorem negatedDiagonalFeedback_frontier_step (b₀ : Bool) (N : ℕ) :
    (negatedDiagonalFeedback b₀).fixedPoint (N + 1) (Fin.last (N + 1)) =
      !((negatedDiagonalFeedback b₀).fixedPoint N (Fin.last N)) := by
  change @Fin.snoc (N + 1) (fun _ => Bool) ((negatedDiagonalFeedback b₀).fixedPoint N)
      (!((negatedDiagonalFeedback b₀).fixedPoint N (Fin.last N))) (Fin.last (N + 1)) = _
  exact Fin.snoc_last (α := fun _ => Bool) ..

/-- Closed-form alternation `(Bool.not^[N]) b₀` of the frontier bit across all accuracy orders `N`. -/
theorem negatedDiagonalFeedback_frontier_closed_form (b₀ : Bool) (N : ℕ) :
    (negatedDiagonalFeedback b₀).fixedPoint N (Fin.last N) = (Bool.not^[N]) b₀ := by
  induction N with
  | zero => rfl
  | succ n ih =>
    rw [negatedDiagonalFeedback_frontier_step, ih, Function.iterate_succ_apply']

/-- **Degree-0 Horizon Obstruction vs Finite-Order Jet Consistency (`horizon_degree_zero_obstruction`, `0 sorry`):**
For the negated diagonal feedback system on `boolJetTower`:
1. Every finite accuracy order `N : ℕ` is **100% consistent and projectively coherent**
   (`boolJetTower.IsCoherentSection (negatedDiagonalFeedback b₀).fixedPoint`);
2. Yet **no** static degree-0 boolean truth value `L : Bool` ever stabilizes along the frontier
   `N ↦ fixedPoint N (Fin.last N)` (`¬ ∃ L N₀, ∀ N ≥ N₀, fixedPoint N (Fin.last N) = L`).
This formalizes why collapsing the accuracy tower to an ungraded degree-0 horizon value produces a
vanishing degree-0 invariant (`Γ(𝓗, A₀) = 0`), while finite-order jets (`k ≥ 1`) propagate cleanly. -/
theorem horizon_degree_zero_obstruction (b₀ : Bool) :
    boolJetTower.IsCoherentSection (negatedDiagonalFeedback b₀).fixedPoint ∧
    ¬ ∃ (L : Bool) (N₀ : ℕ),
      ∀ N : ℕ, N₀ ≤ N →
        (negatedDiagonalFeedback b₀).fixedPoint N (Fin.last N) = L := by
  refine ⟨(negatedDiagonalFeedback b₀).fixedPoint_coherent, ?_⟩
  rintro ⟨L, N₀, hstab⟩
  have h0 : (negatedDiagonalFeedback b₀).fixedPoint N₀ (Fin.last N₀) = L :=
    hstab N₀ (le_refl N₀)
  have h1 : (negatedDiagonalFeedback b₀).fixedPoint (N₀ + 1) (Fin.last (N₀ + 1)) = L :=
    hstab (N₀ + 1) (Nat.le_succ N₀)
  rw [negatedDiagonalFeedback_frontier_step, h0] at h1
  exact bool_not_no_fixed_point L h1

/-- Graded jet algebra induced by guarded counter-intent jets: degree `0` carries only the unique
`Bool.not`-invariant constant section (`Unit`), while degree `k + 1` carries full `(k + 2)`-bit
finite-accuracy jet truncations `Fin (k + 2) → Bool`. -/
def guardedCounterIntentAlgebra : QOU.GradedJetAlgebra where
  sections
    | 0 => Unit
    | k + 1 => Fin (k + 2) → Bool
  zero
    | 0 => ()
    | _ + 1 => fun _ => false
  inclusion
    | 0, () => fun _ => false
    | k + 1, f => @Fin.snoc (k + 2) (fun _ => Bool) f false

/-- **Concrete `QOU.JetHorizon` Realization (`guardedCounterIntentJetHorizon`):**
Exhibits an inhabited `QOU.JetHorizon` built directly from `(negatedDiagonalFeedback true).fixedPoint`:
every degree-0 section vanishes (`Γ(𝓗, A₀) = 0`), while the order-1 jet `(true, false)` and order-2
jet `(true, false, true)` are non-zero higher-degree sections leaking across the horizon (`qou_is_ccc`). -/
def guardedCounterIntentJetHorizon : QOU.JetHorizon where
  algebra := guardedCounterIntentAlgebra
  degree_zero_vanishes := fun s => by cases s; rfl
  degree_one_leaks := by
    refine ⟨(negatedDiagonalFeedback true).fixedPoint 1, ?_⟩
    intro heq
    have h0 := congrFun heq 0
    simp [negatedDiagonalFeedback, GuardedFeedbackOp.fixedPoint,
      guardedCounterIntentAlgebra, Fin.snoc] at h0
  degree_two_leaks := by
    refine ⟨(negatedDiagonalFeedback true).fixedPoint 2, ?_⟩
    intro heq
    have h0 := congrFun heq 0
    simp [negatedDiagonalFeedback, GuardedFeedbackOp.fixedPoint,
      guardedCounterIntentAlgebra, Fin.snoc] at h0

end GuardedAccuracyTower

/-! ## §3 — Graded Gödel Completeness & Stratified Consistency Reflection (`N` vs `N + 1`) -/

section GradedGodelCompleteness

/-- **Order-`N` Observational Formula Language (`ObsFormula S`):**
First-order bounded observational formulas over a stage space `S`, supporting arbitrary observable
predicates (`atom`), absurdity (`bot`), implication (`imp`), and stage-bounded universal
quantification (`forallObs`, denoted `∀_N`). -/
inductive ObsFormula (S : Type u) : Type u where
  | atom (pred : S → Bool) : ObsFormula S
  | bot : ObsFormula S
  | imp (φ ψ : ObsFormula S) : ObsFormula S
  | forallObs (body : S → ObsFormula S) : ObsFormula S

namespace ObsFormula

variable {S : Type u} {S' : Type v}

/-- Derived negation `¬φ := φ ⇒ ⊥`. -/
def neg (φ : ObsFormula S) : ObsFormula S := ObsFormula.imp φ ObsFormula.bot

/-- Derived disjunction `φ ∨ ψ := (¬φ) ⇒ ψ`. -/
def disj (φ ψ : ObsFormula S) : ObsFormula S := ObsFormula.imp φ.neg ψ

/-- Derived conjunction `φ ∧ ψ := ¬(φ ⇒ ¬ψ)`. -/
def conj (φ ψ : ObsFormula S) : ObsFormula S := (ObsFormula.imp φ ψ.neg).neg

/-- Derived stage-bounded existential quantifier `∃_N t, body t := ¬(∀_N t, ¬body t)`. -/
def existsObs (body : S → ObsFormula S) : ObsFormula S :=
  (ObsFormula.forallObs (fun t => (body t).neg)).neg

/-- Pullback (`comap`) of an order-`N` formula `φ : ObsFormula S` along a coarse-graining map
`π : S' → S` (such as `T.restrict N : T.Stage (N + 1) → T.Stage N`), lifting `φ` into the
higher-accuracy language `ObsFormula S'`. -/
def comap (π : S' → S) : ObsFormula S → ObsFormula S'
  | .atom p => .atom (fun s' => p (π s'))
  | .bot => .bot
  | .imp φ ψ => .imp (φ.comap π) (ψ.comap π)
  | .forallObs body => .forallObs (fun s' => (body (π s')).comap π)

/-- Truth evaluation of `φ : ObsFormula S` at state `s : S` relative to the finite admissible
observational configuration set `adm : Finset S`. -/
noncomputable def eval (adm : Finset S) : S → ObsFormula S → Bool
  | s, .atom p => p s
  | _, .bot => false
  | s, .imp φ ψ => (!(eval adm s φ)) || eval adm s ψ
  | _, .forallObs body =>
    decide (∀ t ∈ adm, eval adm t (body t) = true)

@[simp] theorem eval_neg (adm : Finset S) (s : S) (φ : ObsFormula S) :
    eval adm s φ.neg = !(eval adm s φ) := by
  simp [neg, eval]

/-- **Pullback Truth-Invariance Lemma (`eval_comap_eq`, `0 sorry`):**
Whenever `π : S' → S` maps `adm'` surjectively onto `adm` (`adm'.image π = adm`), evaluating the
pulled-back formula `φ.comap π` at `s' : S'` over `adm'` agrees **identically** with evaluating `φ`
at `π s'` over `adm` — including across nested bounded quantifiers `∀_N` and `∃_N`. -/
theorem eval_comap_eq [DecidableEq S]
    (π : S' → S) (adm' : Finset S') (adm : Finset S)
    (himg : adm'.image π = adm) :
    ∀ (φ : ObsFormula S) (s' : S'),
      eval adm' s' (φ.comap π) = eval adm (π s') φ
  | .atom _, _ => rfl
  | .bot, _ => rfl
  | .imp φ ψ, s' => by
    simp only [comap, eval, eval_comap_eq π adm' adm himg φ s',
      eval_comap_eq π adm' adm himg ψ s']
  | .forallObs body, _ => by
    simp only [comap, eval]
    apply decide_eq_decide.mpr
    constructor
    · intro h1 t ht
      rw [← himg, Finset.mem_image] at ht
      obtain ⟨t', ht', rfl⟩ := ht
      rw [← eval_comap_eq π adm' adm himg (body (π t')) t']
      exact h1 t' ht'
    · intro h0 t' ht'
      rw [eval_comap_eq π adm' adm himg (body (π t')) t']
      apply h0
      rw [← himg]
      exact Finset.mem_image_of_mem π ht'

end ObsFormula

/-- Semantic validity of `φ` across all admissible states in `adm : Finset S`. -/
def SemanticallyValidOn {S : Type u} (adm : Finset S) (φ : ObsFormula S) : Prop :=
  ∀ s ∈ adm, ObsFormula.eval adm s φ = true

mutual
  /-- **Syntactic Signed-Tableau Verification (`VerifiableAt`):**
  Constructive proof rules certifying `φ` at an observational point `s : S` over `adm`. -/
  inductive VerifiableAt {S : Type u} (adm : Finset S) : S → ObsFormula S → Prop where
    | atom_pos {s : S} {p : S → Bool} (hp : p s = true) :
        VerifiableAt adm s (.atom p)
    | imp_left_refuted {s : S} {φ ψ : ObsFormula S}
        (hφ : RefutableAt adm s φ) :
        VerifiableAt adm s (.imp φ ψ)
    | imp_right_verified {s : S} {φ ψ : ObsFormula S}
        (hψ : VerifiableAt adm s ψ) :
        VerifiableAt adm s (.imp φ ψ)
    | forall_intro {s : S} {body : S → ObsFormula S}
        (hall : ∀ t ∈ adm, VerifiableAt adm t (body t)) :
        VerifiableAt adm s (.forallObs body)

  /-- **Syntactic Signed-Tableau Refutation (`RefutableAt`):**
  Constructive refutation rules certifying a counterexample to `φ` at `s : S` over `adm`. -/
  inductive RefutableAt {S : Type u} (adm : Finset S) : S → ObsFormula S → Prop where
    | atom_neg {s : S} {p : S → Bool} (hp : p s = false) :
        RefutableAt adm s (.atom p)
    | bot_refuted {s : S} :
        RefutableAt adm s .bot
    | imp_counter {s : S} {φ ψ : ObsFormula S}
        (hφ : VerifiableAt adm s φ) (hψ : RefutableAt adm s ψ) :
        RefutableAt adm s (.imp φ ψ)
    | forall_counter {s t : S} {body : S → ObsFormula S}
        (ht : t ∈ adm) (href : RefutableAt adm t (body t)) :
        RefutableAt adm s (.forallObs body)
end

/-- **Order-`N` Syntactic Proof System (`ProvableOn`):**
Combines point-level analytic tableau derivations (`stage_exhaustion`, the finitary `ω`-rule over
`adm : Finset S`) with global Hilbert inference (`modus_ponens` and `ex_falso`). -/
inductive ProvableOn {S : Type u} (adm : Finset S) : ObsFormula S → Prop where
  | stage_exhaustion {φ : ObsFormula S}
      (hpts : ∀ s ∈ adm, VerifiableAt adm s φ) :
      ProvableOn adm φ
  | modus_ponens {φ ψ : ObsFormula S}
      (himp : ProvableOn adm (.imp φ ψ))
      (hφ : ProvableOn adm φ) :
      ProvableOn adm ψ
  | ex_falso {φ : ObsFormula S}
      (hbot : ProvableOn adm .bot) :
      ProvableOn adm φ

/-- **Analytic Tableau Soundness & Adequacy Lemma (`tableau_adequacy`, `0 sorry`):**
By structural induction on `φ : ObsFormula S`, `VerifiableAt adm s φ` and `RefutableAt adm s φ`
are sound and complete for boolean truth and falsity at every state `s : S`. -/
theorem tableau_adequacy {S : Type u} (adm : Finset S) :
    ∀ (φ : ObsFormula S) (s : S),
      (VerifiableAt adm s φ ↔ ObsFormula.eval adm s φ = true) ∧
      (RefutableAt adm s φ ↔ ObsFormula.eval adm s φ = false)
  | .atom p, s => by
    refine ⟨⟨fun h => ?_, fun hp => .atom_pos hp⟩,
            ⟨fun h => ?_, fun hp => .atom_neg hp⟩⟩
    · cases h with | atom_pos hp => exact hp
    · cases h with | atom_neg hp => exact hp
  | .bot, _ =>
    ⟨⟨(fun h => by cases h), (fun h => Bool.noConfusion h)⟩,
     ⟨(fun _ => rfl), (fun _ => .bot_refuted)⟩⟩
  | .imp φ ψ, s => by
    have ihφ := tableau_adequacy adm φ s
    have ihψ := tableau_adequacy adm ψ s
    refine ⟨⟨fun h => ?_, fun hev => ?_⟩, ⟨fun h => ?_, fun hev => ?_⟩⟩
    · cases h with
      | imp_left_refuted hφ =>
        have hf := ihφ.2.mp hφ
        simp [ObsFormula.eval, hf]
      | imp_right_verified hψ =>
        have ht := ihψ.1.mp hψ
        simp [ObsFormula.eval, ht]
    · simp only [ObsFormula.eval, Bool.or_eq_true, Bool.not_eq_true'] at hev
      rcases hev with hf | ht
      · exact .imp_left_refuted (ihφ.2.mpr hf)
      · exact .imp_right_verified (ihψ.1.mpr ht)
    · cases h with
      | imp_counter hφ hψ =>
        have ht := ihφ.1.mp hφ
        have hf := ihψ.2.mp hψ
        simp [ObsFormula.eval, ht, hf]
    · simp only [ObsFormula.eval, Bool.or_eq_false_iff, Bool.not_eq_false'] at hev
      exact .imp_counter (ihφ.1.mpr hev.1) (ihψ.2.mpr hev.2)
  | .forallObs body, s => by
    refine ⟨⟨fun h => ?_, fun hev => ?_⟩, ⟨fun h => ?_, fun hev => ?_⟩⟩
    · cases h with
      | forall_intro hall =>
        simp only [ObsFormula.eval, decide_eq_true_eq]
        intro t ht
        exact (tableau_adequacy adm (body t) t).1.mp (hall t ht)
    · simp only [ObsFormula.eval, decide_eq_true_eq] at hev
      exact .forall_intro fun t ht => (tableau_adequacy adm (body t) t).1.mpr (hev t ht)
    · cases h with
      | forall_counter ht href =>
        have hf : ObsFormula.eval adm _ (body _) = false :=
          (tableau_adequacy adm _ _).2.mp href
        simp only [ObsFormula.eval, decide_eq_false_iff_not]
        intro hall
        exact Bool.noConfusion (hf.symm.trans (hall _ ht))
    · simp only [ObsFormula.eval, decide_eq_false_iff_not] at hev
      push_neg at hev
      obtain ⟨t, ht, hne⟩ := hev
      have hf : ObsFormula.eval adm t (body t) = false := Bool.eq_false_iff.mpr hne
      exact .forall_counter ht ((tableau_adequacy adm (body t) t).2.mpr hf)

/-- **Soundness of `ProvableOn` (`provableOn_sound`, `0 sorry`):**
Every derivation in `ProvableOn adm φ` (including arbitrary chains of `modus_ponens` and `ex_falso`)
is semantically valid on `adm`. -/
theorem provableOn_sound {S : Type u} {adm : Finset S} {φ : ObsFormula S}
    (hprov : ProvableOn adm φ) :
    SemanticallyValidOn adm φ := by
  induction hprov with
  | stage_exhaustion hpts =>
    intro s hs
    exact (tableau_adequacy adm _ s).1.mp (hpts s hs)
  | modus_ponens _ _ ih_imp ih_φ =>
    intro s hs
    have himp_s := ih_imp s hs
    have hφ_s := ih_φ s hs
    simp [ObsFormula.eval, hφ_s] at himp_s
    exact himp_s
  | ex_falso _ ih_bot =>
    intro s hs
    have hbot_s := ih_bot s hs
    simp [ObsFormula.eval] at hbot_s

/-- **Completeness of `ProvableOn` (`semanticallyValidOn_complete`, `0 sorry`):**
Every formula `φ` valid across the finite accuracy stage `adm` admits a constructive proof in
`ProvableOn adm φ`. -/
theorem semanticallyValidOn_complete {S : Type u} {adm : Finset S} {φ : ObsFormula S}
    (hval : SemanticallyValidOn adm φ) :
    ProvableOn adm φ :=
  .stage_exhaustion fun s hs => (tableau_adequacy adm φ s).1.mpr (hval s hs)

/-- **Graded Gödel Soundness & Completeness Theorem (`graded_soundness_and_completeness`, Gödel 1930):**
At every finite observational accuracy stage `adm : Finset S`, syntactic derivability `ProvableOn adm φ`
coincides **if and only if** with semantic validity `SemanticallyValidOn adm φ`, and every formula is
constructively either provable on `adm` or refuted at an explicit admissible configuration `s ∈ adm`. -/
theorem graded_soundness_and_completeness {S : Type u} (adm : Finset S) (φ : ObsFormula S) :
    (ProvableOn adm φ ↔ SemanticallyValidOn adm φ) ∧
    (ProvableOn adm φ ∨ ∃ s ∈ adm, RefutableAt adm s φ) := by
  have hiff : ProvableOn adm φ ↔ SemanticallyValidOn adm φ :=
    ⟨provableOn_sound, semanticallyValidOn_complete⟩
  refine ⟨hiff, ?_⟩
  by_cases hval : SemanticallyValidOn adm φ
  · exact Or.inl (semanticallyValidOn_complete hval)
  · unfold SemanticallyValidOn at hval
    push_neg at hval
    obtain ⟨s, hs, hne⟩ := hval
    have hf : ObsFormula.eval adm s φ = false := Bool.eq_false_iff.mpr hne
    exact Or.inr ⟨s, hs, (tableau_adequacy adm φ s).2.mpr hf⟩

/-- **Conservative Extension Across Accuracy Orders (`graded_conservative_extension`, `0 sorry`):**
In any `AccuracyTower T` where `T.restrict N` maps `adm (N + 1)` surjectively onto `adm N`
(`(adm (N + 1)).image (T.restrict N) = adm N`), an order-`N` formula `φ` is provable at order `N`
**if and only if** its pullback `φ.comap (T.restrict N)` is provable at order `N + 1`. -/
theorem graded_conservative_extension (T : AccuracyTower.{u})
    (adm : ∀ N : ℕ, Finset (T.Stage N))
    [∀ N : ℕ, DecidableEq (T.Stage N)]
    (N : ℕ)
    (hsurj : (adm (N + 1)).image (T.restrict N) = adm N)
    (φ : ObsFormula (T.Stage N)) :
    ProvableOn (adm (N + 1)) (φ.comap (T.restrict N)) ↔ ProvableOn (adm N) φ := by
  rw [(graded_soundness_and_completeness (adm (N + 1)) _).1,
      (graded_soundness_and_completeness (adm N) _).1]
  unfold SemanticallyValidOn
  constructor
  · intro h1 s₀ hs₀
    rw [← hsurj, Finset.mem_image] at hs₀
    obtain ⟨s₁, hs₁, rfl⟩ := hs₀
    rw [← ObsFormula.eval_comap_eq (T.restrict N) (adm (N + 1)) (adm N) hsurj φ s₁]
    exact h1 s₁ hs₁
  · intro h0 s₁ hs₁
    rw [ObsFormula.eval_comap_eq (T.restrict N) (adm (N + 1)) (adm N) hsurj φ s₁]
    apply h0
    rw [← hsurj]
    exact Finset.mem_image_of_mem (T.restrict N) hs₁

/-- On `boolJetTower`, `restrict N` maps `Finset.univ` surjectively onto `Finset.univ` at every
accuracy order `N : ℕ`. -/
theorem boolJetTower_restrict_univ_surjective (N : ℕ) :
    (Finset.univ : Finset (boolJetTower.Stage (N + 1))).image (boolJetTower.restrict N) =
      (Finset.univ : Finset (boolJetTower.Stage N)) := by
  ext f
  simp only [Finset.mem_image, Finset.mem_univ, true_and]
  refine ⟨fun _ => trivial, fun _ => ⟨@Fin.snoc (N + 1) (fun _ => Bool) f false, ?_⟩⟩
  funext i
  exact Fin.snoc_castSucc (α := fun _ => Bool) ..

/-- Order-`(N + 1)` consistency reflection sentence asserting the existence of an admissible state
refuting the pulled-back order-`N` absurdity `.bot`. -/
def innerConsistencySentence {S S' : Type u} (π : S' → S) : ObsFormula S' :=
  ObsFormula.existsObs (fun _ => ((ObsFormula.bot : ObsFormula S).neg).comap π)

/-- **Stratified Consistency Reflection (`outer_order_proves_inner_consistency`, Gödel 1931 + Pudlák 1986, `0 sorry`):**
Whenever accuracy order `N + 1` contains at least one admissible state `s₁ ∈ adm (N + 1)` whose
coarse-grained projection `T.restrict N s₁` lies in `adm N`:
1. Order `N + 1` constructively witnesses **syntactic consistency** of the order-`N` theory
   (`¬ ProvableOn (adm N) .bot`);
2. Order `N + 1` **syntactically proves** the consistency reflection sentence
   `innerConsistencySentence (T.restrict N)` (`ProvableOn (adm (N + 1)) ...`);
3. Yet at the **same** unguarded accuracy order `N + 1`, no internal `Bool`-valued self-decider
   `predict : T.Stage (N + 1) → (T.Stage (N + 1) → Bool)` is surjective. -/
theorem outer_order_proves_inner_consistency (T : AccuracyTower.{u})
    (adm : ∀ N : ℕ, Finset (T.Stage N))
    (N : ℕ) {s₁ : T.Stage (N + 1)}
    (hs₁ : s₁ ∈ adm (N + 1))
    (hproj : T.restrict N s₁ ∈ adm N) :
    ¬ ProvableOn (adm N) .bot ∧
    ProvableOn (adm (N + 1)) (innerConsistencySentence (T.restrict N)) ∧
    ∀ predict : T.Stage (N + 1) → (T.Stage (N + 1) → Bool),
      ¬ Function.Surjective predict := by
  have hcon : ¬ ProvableOn (adm N) .bot := by
    intro hbot
    have hev := provableOn_sound hbot (T.restrict N s₁) hproj
    simp [ObsFormula.eval] at hev
  have hrefl : ProvableOn (adm (N + 1)) (innerConsistencySentence (T.restrict N)) := by
    apply semanticallyValidOn_complete
    intro s _
    unfold innerConsistencySentence ObsFormula.existsObs
    rw [ObsFormula.eval_neg]
    simp only [ObsFormula.eval, Bool.not_eq_true', decide_eq_false_iff_not]
    intro hall
    have hs₁_ev := hall s₁ hs₁
    simp [ObsFormula.comap, ObsFormula.neg, ObsFormula.eval] at hs₁_ev
  refine ⟨hcon, hrefl, fun predict => ?_⟩
  exact (lawvere_diagonal_obstruction Bool.not bool_not_no_fixed_point predict).2

/-- Concrete unconditional instantiation of **Graded Gödel Completeness + Stratified Consistency
Reflection + Guarded Jet Coherence + Horizon Degree-0 Obstruction** on `boolJetTower` across all
observational accuracy orders `N : ℕ` (`0 sorry`, `0` hypotheses). -/
theorem boolJetTower_graded_completeness_capstone (N : ℕ) (b₀ : Bool) :
    (∀ φ : ObsFormula (boolJetTower.Stage N),
      ProvableOn Finset.univ φ ↔ SemanticallyValidOn Finset.univ φ) ∧
    (∀ φ : ObsFormula (boolJetTower.Stage N),
      ProvableOn (Finset.univ : Finset (boolJetTower.Stage (N + 1)))
        (φ.comap (boolJetTower.restrict N)) ↔
      ProvableOn (Finset.univ : Finset (boolJetTower.Stage N)) φ) ∧
    ¬ ProvableOn (Finset.univ : Finset (boolJetTower.Stage N)) .bot ∧
    ProvableOn (Finset.univ : Finset (boolJetTower.Stage (N + 1)))
      (innerConsistencySentence (boolJetTower.restrict N)) ∧
    boolJetTower.IsCoherentSection (negatedDiagonalFeedback b₀).fixedPoint ∧
    ¬ ∃ (L : Bool) (N₀ : ℕ),
      ∀ M : ℕ, N₀ ≤ M →
        (negatedDiagonalFeedback b₀).fixedPoint M (Fin.last M) = L := by
  have hs₁ : (negatedDiagonalFeedback b₀).fixedPoint (N + 1) ∈
      (Finset.univ : Finset (boolJetTower.Stage (N + 1))) := Finset.mem_univ _
  have hproj : boolJetTower.restrict N ((negatedDiagonalFeedback b₀).fixedPoint (N + 1)) ∈
      (Finset.univ : Finset (boolJetTower.Stage N)) := Finset.mem_univ _
  have hcons := outer_order_proves_inner_consistency boolJetTower (fun _ => Finset.univ) N hs₁ hproj
  have hhor := horizon_degree_zero_obstruction b₀
  exact ⟨fun φ => (graded_soundness_and_completeness Finset.univ φ).1,
    graded_conservative_extension boolJetTower (fun _ => Finset.univ) N
      (boolJetTower_restrict_univ_surjective N),
    hcons.1, hcons.2.1, hhor.1, hhor.2⟩

/-- **Graded observational completeness** (`prop:graded-observational-completeness`), the four
clauses in their general form (any cellular universe, any accuracy tower, any admissible stages),
not only on `boolJetTower`.

1. An outer observer intertwining the step predicts every `N`-tick observation exactly; a
   fixed-point-free counter-action makes every internal predictor non-surjective; and the
   counter-intent gate is a bijective single-gate `qGameOfLife` schedule that refutes every
   candidate self-predictor on `(c, false)`.
2. Indistinguishability along a coherent transcription is antitone in the counting order, and every
   guarded feedback operator has a unique fixed point, which is coherent.
3. On `boolJetTower` under negated diagonal feedback the frontier bit is `not^[N] b₀`, the fixed
   point is coherent, and no degree-0 limit stabilises.
4. On every finite admissible stage, derivability `ProvableOn` coincides with validity; pullback
   along a surjective coarse-graining is conservative; and an admissible lift certifies consistency
   of stage `N` and proves the reflection sentence at stage `N + 1`.
5. With uninterpreted atoms, natural deduction from any set of hypotheses is complete for
   semantic consequence, a set of formulas is consistent exactly when it has a model, a
   consequence uses finitely many hypotheses, and pullback along a surjective coarse-graining is
   conservative. -/
theorem graded_observational_completeness :
    (∀ {S : Type u} {Obs : Type v} {U : CellularUniverse S} (O : OuterObserver U Obs) (N : ℕ)
        (s : S), (O.outerStep^[N]) (O.observe s) = O.observe ((U.step^[N]) s)) ∧
    (∀ {𝒞 : Type u} [CategoryTheory.Category.{v} 𝒞] [CategoryTheory.Limits.HasBinaryProducts 𝒞]
        [CategoryTheory.Limits.HasTerminal 𝒞] {A B : 𝒞}
        (φ : CategoryTheory.Limits.prod A A ⟶ B), QOU.Lawvere.WeaklyPointSurjective φ →
        ∀ f : B ⟶ B, ∃ b : CategoryTheory.Limits.terminal 𝒞 ⟶ B,
          CategoryTheory.CategoryStruct.comp b f = b) ∧
    (∀ {S_in : Type u} {Ω : Type v} {φ : S_in → S_in → Ω}, Function.Surjective φ →
        ∀ f : Ω → Ω, ∃ ω, f ω = ω) ∧
    (∀ {S_in : Type u} {Ω : Type v} (neg : Ω → Ω), (∀ ω : Ω, neg ω ≠ ω) →
        ∀ predict : S_in → (S_in → Ω), ¬ Function.Surjective predict) ∧
    (∀ {Code : Type u} (evalPred : Code → Code → Bool),
        Function.Bijective (qGameOfLife [counterIntentGate evalPred]) ∧
        ∀ c : Code, evalPred c c ≠ (qGameOfLife [counterIntentGate evalPred] (c, false)).2) ∧
    (∀ {Aether : Type v} {C : CountingRingTower.{u}} (τ : AetherTranscription Aether C)
        {M N : ℕ}, M ≤ N → ∀ {a₁ a₂ : Aether},
        τ.IndistinguishableAt N a₁ a₂ → τ.IndistinguishableAt M a₁ a₂) ∧
    (∀ {T : AccuracyTower.{u}} (G : GuardedFeedbackOp T),
        G.apply G.fixedPoint = G.fixedPoint ∧ T.IsCoherentSection G.fixedPoint ∧
        ∀ y : (∀ N : ℕ, T.Stage N), G.apply y = y ↔ y = G.fixedPoint) ∧
    (∀ b₀ : Bool,
        (∀ N : ℕ, (negatedDiagonalFeedback b₀).fixedPoint N (Fin.last N) = (Bool.not^[N]) b₀) ∧
        boolJetTower.IsCoherentSection (negatedDiagonalFeedback b₀).fixedPoint ∧
        ¬ ∃ (L : Bool) (N₀ : ℕ), ∀ N : ℕ, N₀ ≤ N →
          (negatedDiagonalFeedback b₀).fixedPoint N (Fin.last N) = L) ∧
    (∀ {S : Type u} (adm : Finset S) (φ : ObsFormula S),
        ProvableOn adm φ ↔ SemanticallyValidOn adm φ) ∧
    (∀ (T : AccuracyTower.{u}) (adm : ∀ N : ℕ, Finset (T.Stage N))
        [∀ N : ℕ, DecidableEq (T.Stage N)] (N : ℕ),
        (adm (N + 1)).image (T.restrict N) = adm N →
        ∀ φ : ObsFormula (T.Stage N),
          ProvableOn (adm (N + 1)) (φ.comap (T.restrict N)) ↔ ProvableOn (adm N) φ) ∧
    (∀ (T : AccuracyTower.{u}) (adm : ∀ N : ℕ, Finset (T.Stage N)) (N : ℕ)
        {s₁ : T.Stage (N + 1)}, s₁ ∈ adm (N + 1) → T.restrict N s₁ ∈ adm N →
        ¬ ProvableOn (adm N) .bot ∧
        ProvableOn (adm (N + 1)) (innerConsistencySentence (T.restrict N))) ∧
    (∀ {𝔸 : Type v} {S : Type u} (adm : Finset S) (Γ : Set (BoundedCompleteness.Form 𝔸 S)),
        (∀ φ, BoundedCompleteness.Derives adm Γ φ ↔ BoundedCompleteness.Entails adm Γ φ) ∧
        (¬ BoundedCompleteness.Derives adm Γ .bot ↔
          ∃ val : 𝔸 → Prop, ∀ γ ∈ Γ, γ.Holds adm val) ∧
        ∀ φ, BoundedCompleteness.Entails adm Γ φ →
          ∃ Δ, Δ.Finite ∧ Δ ⊆ Γ ∧ BoundedCompleteness.Entails adm Δ φ) ∧
    (∀ {𝔸 : Type v} (T : AccuracyTower.{u}) (adm : ∀ N : ℕ, Finset (T.Stage N))
        [∀ N : ℕ, DecidableEq (T.Stage N)] (N : ℕ),
        (adm (N + 1)).image (T.restrict N) = adm N →
        ∀ (Γ : Set (BoundedCompleteness.Form 𝔸 (T.Stage N))) (φ),
          BoundedCompleteness.Derives (adm (N + 1))
              (BoundedCompleteness.Form.comap (T.restrict N) '' Γ) (φ.comap (T.restrict N)) ↔
            BoundedCompleteness.Derives (adm N) Γ φ) :=
  ⟨fun O N s => outer_observer_exact_trajectory O N s,
   fun φ hφ f => QOU.Lawvere.fixed_point φ hφ f,
   fun hφ f => Function.lawvere_fixed_point hφ f,
   fun _ hno predict => Function.not_surjective_of_fixedPointFree hno predict,
   fun evalPred => inner_intent_cannot_self_decide evalPred,
   fun {_ _} τ {_ _} hMN {_ _} h => τ.indistinguishableAt_antitone hMN h,
   fun G => G.guarded_feedback_unique_consistent_jet,
   fun b₀ => ⟨negatedDiagonalFeedback_frontier_closed_form b₀,
     (horizon_degree_zero_obstruction b₀).1, (horizon_degree_zero_obstruction b₀).2⟩,
   fun adm φ => (graded_soundness_and_completeness adm φ).1,
   fun T adm _ N hsurj φ => graded_conservative_extension T adm N hsurj φ,
   fun T adm N _ hs₁ hproj =>
     ⟨(outer_order_proves_inner_consistency T adm N hs₁ hproj).1,
      (outer_order_proves_inner_consistency T adm N hs₁ hproj).2.1⟩,
   fun _ _ => ⟨fun _ => BoundedCompleteness.derives_iff_entails,
     BoundedCompleteness.not_derives_bot_iff, fun _ => BoundedCompleteness.entails_compact⟩,
   fun _ _ _ _ hsurj _ _ => BoundedCompleteness.derives_comap_iff hsurj⟩

end GradedGodelCompleteness

end QOU.Information
