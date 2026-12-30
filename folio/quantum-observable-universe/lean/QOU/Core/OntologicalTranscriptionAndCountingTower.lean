/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.CategoricalFoundations
import QOU.Core.DenominatorFreeCommRingFormulations
import QOU.Core.LawvereCut
import QOU.Core.StagedSurrealLawvereCut
import Mathlib.Data.ZMod.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Ontological Aether-to-Counting-Ring Transcription, Constructive Counting Towers, and Monotonic Observational Accuracy (`qou-ontr`)

This module formalizes over generic commutative rings `[CommRing R]` (`0 sorry`, standard axioms
only, `0` `[Field]` binders in algebraic sections, `0` `Real.*` / `QOU/Transcendental/` imports)
the ontological and constructivist bridge between an unknown physical **aether** `A` and the
commutative **counting rings** `R` in which mathematical models transcribe and distinguish
observables:

1. **§1 Opaque Physical Aether `A`, Universal Combinatorial Ring `U`, & Transcription `τ_R : A → R`:**
   - Defines `AetherProcess A U`: an abstract process system `(comp, idA, universalCount)` over an
     opaque type `A` (assuming **no** manifold, continuum, or real-number structure on `A`) paired
     with a universal combinatorial invariant `universalCount : A → U` into `[CommRing U]`.
   - For any undetermined commutative counting ring `[CommRing R]` and specialization `ρ : U →+* R`,
     defines `transcribe P ρ : A → R` and proves **universal base-change naturality**
     (`transcription_naturality`: `f (transcribe P ρ' x) = transcribe P ρ x` whenever `f.comp ρ' = ρ`).
   - Bridges directly to **`QOU.QuantumUniverse R`** (`def:quantum-universe` items 1 and 3): closed
     vacuum processes `End (𝟙_ QU.C)` form a canonical `AetherProcess` (`quantumUniverseVacuumProcess`)
     whose transcription into `R` via `QU.unitEndEquiv.symm` is **faithful** (`quantumUniverseVacuum_faithful`).
   - Bridges directly to **`QouUniversalInput`** (`DenominatorFreeCommRingFormulations`), proving
     base-change coherence of the universal algebraic QOU observables (`hbarQ`, `barSymmU`,
     `convDWeightZ`, `e0OverMe`, `eOscOverMe`, `borromeanFactor`) across counting-ring maps.

2. **§2 Observational Indistinguishability Kernel (`IndistinguishableIn`), Physical Quotient Model (`PhysicalModelIn`), & Characteristic / Jet Blindness:**
   - Defines `IndistinguishableIn P ρ x y` (`∀ probe, τ_R(probe ∘ x) = τ_R(probe ∘ y)`), proves it
     forms a `Setoid A`, constructs the quotient `PhysicalModelIn P ρ`, proves vacuum descent
     `modelTranscribe : PhysicalModelIn P ρ → R`, and characterizes multiplicative processes via
     `indistinguishable_iff_transcribe_eq`.
   - Exhibits two explicit, universally quantified **blindness-and-resolution** theorems:
     * **Modular / Dyadic Counting Blindness (`dyadic_blind_at_k_resolved_at_succ`):** for every
       `k : ℕ` and `x : ℤ`, `x` and `x + 2^k` are `IndistinguishableIn` `ZMod (2^k)` yet strictly
       distinguishable (`¬ IndistinguishableIn`) in `ZMod (2^(k+1))` and in `ℤ`.
     * **Nilpotent Jet / Loop-Order Blindness (`jet_blind_at_N_resolved_at_succ`):** over **every**
       `[CommRing R]`, in the truncated polynomial jet ring
       `JetQuotient R N = Polynomial R ⧸ Ideal.span {X^(N+1)}`, an order-`(N+1)` correction
       `C c * X^(N+1)` (`c ≠ 0`) vanishes identically at counting depth `N` and becomes strictly
       distinguishable at counting depth `N + 1` — instantiated explicitly on the Habiro polynomial
       tower `habiroChordPartialPoly ℤ` of the unknot (`1`) and figure-eight knot (`4_1`) across
       stages `N = 0, 1, 2`.

3. **§3 Constructivist Iterative Counting Tower (`ConstructiveCountingTower`) & Monotonic `StagedCut` Accuracy:**
   - Defines `ConstructiveCountingTower P`: a projective tower of commutative counting rings
     `RingAt : ℕ → Type*` connected by ring homomorphisms `proj N : RingAt (N + 1) →+* RingAt N`
     with coherent specializations `spec N : U →+* RingAt N`.
   - Proves **monotonic observational refinement** (`indistinguishable_antitone`), **permanent
     empirical separation** (`distinguishable_mono`), canonical surjectivity of the physical
     quotient-model refinement maps (`modelRefinementMap_surjective`), and strict non-injectivity
     at every stage `N → N + 1` of both `dyadicCountingTower` and `jetCountingTower`.
   - Bridges directly to `QOU.Core.LawvereCut.Cut ℚ` and `QOU.Core.StagedSurrealLawvereCut.StagedCut`
     (`0 Coev`, `0 ℝ`), proving monotonic `WithinResolution` tightening (`stagedCut_withinResolution_mono`),
     permanent exclusion of falsified rational empirical benchmarks (`excludesBenchmark_mono`), and
     permanent disjointness of separated theoretical rungs (`intervalsSeparatedAt_mono`).

-- Ref: [lusztig1993] Lusztig, Introduction to Quantum Groups, Birkhäuser (1993)
-- Ref: [lawvere1973] Lawvere, Rend. Sem. Mat. Fis. Milano 43 (1973) 135-166
-- Ref: [habiro2008] Habiro, Invent. Math. 171 (2008) 1-81
-/

set_option autoImplicit false

namespace QOU.Core.OntologicalTranscriptionAndCountingTower

open scoped CategoryTheory CategoryTheory.MonoidalCategory
open QOU.Core.DenominatorFreeCommRingFormulations
open QOU.Core.LawvereCut
open QOU.Core.StagedSurrealLawvereCut

/-! ## §1 Opaque Physical Aether `A` & Transcription Functor `τ_R : A → R` -/

section AetherTranscription

/-- **Ontological Aether Process System (`AetherProcess`):**
Models an opaque physical aether `A` equipped with process composition `comp`, a vacuum/identity
probe `idA`, and a universal combinatorial observable map `universalCount : A → U` into a
commutative ring `U` (such as `ℤ`, `Polynomial ℤ`, or `LaurentPolynomial ℤ`), making **no**
assumption that `A` carries real-number coordinates or continuum topology. -/
structure AetherProcess (A : Type*) (U : Type*) [CommRing U] where
  /-- Composition / probing of a target aether process by an experimental probe process. -/
  comp : A → A → A
  /-- Trivial / vacuum probe leaving every aether process unchanged on the left. -/
  idA : A
  idA_comp : ∀ x : A, comp idA x = x
  /-- Universal combinatorial count / skein invariant into the initial algebra `U`. -/
  universalCount : A → U

/-- Multiplicative refinement of `AetherProcess` in which universal counts factor across `comp`
(as holds for closed vacuum endomorphisms `End(𝟙_C)` in any monoidal category and for formal
polynomial/skein rings). -/
structure MultiplicativeAetherProcess (A : Type*) (U : Type*) [CommRing U]
    extends AetherProcess A U where
  count_mul : ∀ a b : A, universalCount (comp a b) = universalCount a * universalCount b

/-- Canonical multiplicative aether process on any commutative ring `U` itself (`comp := (*)`). -/
def canonicalRingProcess (U : Type*) [CommRing U] : MultiplicativeAetherProcess U U where
  comp a b := a * b
  idA := 1
  idA_comp := one_mul
  universalCount x := x
  count_mul _ _ := rfl

/-- **Counting-Ring Transcription (`transcribe`, `τ_R : A → R`):**
Given an undetermined commutative counting ring `R` and a specialization homomorphism `ρ : U →+* R`,
`transcribe P ρ` transcribes each opaque aether process `x : A` into its `R`-counted value. -/
def transcribe {A U R : Type*} [CommRing U] [CommRing R]
    (P : AetherProcess A U) (ρ : U →+* R) (x : A) : R :=
  ρ (P.universalCount x)

@[simp]
theorem transcribe_id {A U : Type*} [CommRing U] (P : AetherProcess A U) (x : A) :
    transcribe P (RingHom.id U) x = P.universalCount x :=
  rfl

/-- **Universal Base-Change Naturality (`transcription_naturality`):**
Whenever a ring homomorphism `f : R' →+* R` intertwines two counting specializations
(`f.comp ρ' = ρ`), transcribing into `R'` and pushing forward along `f` equals transcribing
directly into `R`. -/
theorem transcription_naturality {A U R' R : Type*} [CommRing U] [CommRing R'] [CommRing R]
    (P : AetherProcess A U) (ρ' : U →+* R') (ρ : U →+* R) (f : R' →+* R)
    (hf : f.comp ρ' = ρ) (x : A) :
    f (transcribe P ρ' x) = transcribe P ρ x := by
  unfold transcribe
  rw [← hf]
  rfl

/-- Compatibility of `QouUniversalInput` algebraic observables with counting-ring base change
`f : R' →+* R` (`f.comp ρ' = ρ`): every universal QOU observable pushed forward from `R'` to `R`
coincides with the observable evaluated directly in `R`. -/
theorem qouUniversalObservables_transcription_naturality
    {U R' R : Type*} [CommRing U] [CommRing R'] [CommRing R]
    (I : QouUniversalInput U) (ρ' : U →+* R') (ρ : U →+* R) (f : R' →+* R)
    (hf : f.comp ρ' = ρ) :
    f (I.map ρ').hbarQ = (I.map ρ).hbarQ ∧
      f (I.map ρ').barSymmU = (I.map ρ).barSymmU ∧
      f (I.map ρ').convDWeightZ = (I.map ρ).convDWeightZ ∧
      f (I.map ρ').e0OverMe = (I.map ρ).e0OverMe ∧
      f (I.map ρ').eOscOverMe = (I.map ρ).eOscOverMe ∧
      f (I.map ρ').borromeanFactor = (I.map ρ).borromeanFactor := by
  rcases QouUniversalInput.observables_map ρ' I with ⟨h1', h2', h3', h4', h5', h6'⟩
  rcases QouUniversalInput.observables_map ρ I with ⟨h1, h2, h3, h4, h5, h6⟩
  have app_eq : ∀ u : U, f (ρ' u) = ρ u := fun u => by
    rw [← hf]
    rfl
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [h1', h1, app_eq]
  · rw [h2', h2, app_eq]
  · rw [h3', h3, app_eq]
  · rw [h4', h4, app_eq]
  · rw [h5', h5, app_eq]
  · rw [h6', h6, app_eq]

end AetherTranscription

/-! ## §2 Observational Indistinguishability Kernel, Quotient Models, & Blindness Witnesses -/

section IndistinguishabilityAndQuotientModels

/-- **Observational Indistinguishability in Counting Ring `R` (`IndistinguishableIn`):**
Two aether processes `x, y : A` are observationally indistinguishable relative to a counting ring
`R` (via `ρ : U →+* R`) when no probe `probe : A` can separate their transcribed pairings in `R`. -/
def IndistinguishableIn {A U R : Type*} [CommRing U] [CommRing R]
    (P : AetherProcess A U) (ρ : U →+* R) (x y : A) : Prop :=
  ∀ probe : A, transcribe P ρ (P.comp probe x) = transcribe P ρ (P.comp probe y)

theorem indistinguishable_refl {A U R : Type*} [CommRing U] [CommRing R]
    (P : AetherProcess A U) (ρ : U →+* R) (x : A) :
    IndistinguishableIn P ρ x x :=
  fun _ => rfl

theorem indistinguishable_symm {A U R : Type*} [CommRing U] [CommRing R]
    (P : AetherProcess A U) (ρ : U →+* R) {x y : A}
    (h : IndistinguishableIn P ρ x y) :
    IndistinguishableIn P ρ y x :=
  fun probe => (h probe).symm

theorem indistinguishable_trans {A U R : Type*} [CommRing U] [CommRing R]
    (P : AetherProcess A U) (ρ : U →+* R) {x y z : A}
    (hxy : IndistinguishableIn P ρ x y) (hyz : IndistinguishableIn P ρ y z) :
    IndistinguishableIn P ρ x z :=
  fun probe => (hxy probe).trans (hyz probe)

/-- Equivalence relation (`Setoid A`) of observational indistinguishability in `R`. -/
def indistinguishableSetoid {A U R : Type*} [CommRing U] [CommRing R]
    (P : AetherProcess A U) (ρ : U →+* R) : Setoid A where
  r := IndistinguishableIn P ρ
  iseqv := ⟨indistinguishable_refl P ρ, indistinguishable_symm P ρ, indistinguishable_trans P ρ⟩

/-- **Physical Quotient Model in Counting Ring `R` (`PhysicalModelIn`):**
The quotient of the opaque aether `A` by `R`-observational indistinguishability — the mathematical
state/process space actually visible when counting in `R`. -/
def PhysicalModelIn {A U R : Type*} [CommRing U] [CommRing R]
    (P : AetherProcess A U) (ρ : U →+* R) : Type _ :=
  Quotient (indistinguishableSetoid P ρ)

/-- Canonical quotient map sending an aether process `x : A` to its observable class in `R`. -/
def modelClass {A U R : Type*} [CommRing U] [CommRing R]
    (P : AetherProcess A U) (ρ : U →+* R) (x : A) : PhysicalModelIn P ρ :=
  Quotient.mk (indistinguishableSetoid P ρ) x

theorem modelClass_eq_iff {A U R : Type*} [CommRing U] [CommRing R]
    (P : AetherProcess A U) (ρ : U →+* R) (x y : A) :
    modelClass P ρ x = modelClass P ρ y ↔ IndistinguishableIn P ρ x y :=
  Quotient.eq

/-- Two aether processes are observationally distinguishable in `R` iff they define distinct
elements of `PhysicalModelIn P ρ`. -/
theorem distinguishable_iff_modelClass_ne {A U R : Type*} [CommRing U] [CommRing R]
    (P : AetherProcess A U) (ρ : U →+* R) (x y : A) :
    ¬ IndistinguishableIn P ρ x y ↔ modelClass P ρ x ≠ modelClass P ρ y :=
  not_iff_not.mpr (modelClass_eq_iff P ρ x y).symm

/-- Probing with the vacuum `P.idA` shows `IndistinguishableIn` implies equal bare transcriptions. -/
theorem indistinguishable_implies_transcribe_eq {A U R : Type*} [CommRing U] [CommRing R]
    (P : AetherProcess A U) (ρ : U →+* R) {x y : A}
    (h : IndistinguishableIn P ρ x y) :
    transcribe P ρ x = transcribe P ρ y := by
  have hid := h P.idA
  rwa [P.idA_comp x, P.idA_comp y] at hid

/-- Distinct bare transcriptions in `R` suffice to separate `x` and `y` in `PhysicalModelIn P ρ`. -/
theorem transcribe_ne_implies_distinguishable {A U R : Type*} [CommRing U] [CommRing R]
    (P : AetherProcess A U) (ρ : U →+* R) {x y : A}
    (hne : transcribe P ρ x ≠ transcribe P ρ y) :
    ¬ IndistinguishableIn P ρ x y :=
  fun h => hne (indistinguishable_implies_transcribe_eq P ρ h)

/-- Canonical descent of `transcribe P ρ` to the quotient physical model `PhysicalModelIn P ρ`. -/
def modelTranscribe {A U R : Type*} [CommRing U] [CommRing R]
    (P : AetherProcess A U) (ρ : U →+* R) : PhysicalModelIn P ρ → R :=
  Quotient.lift (transcribe P ρ) (fun _ _ h => indistinguishable_implies_transcribe_eq P ρ h)

@[simp]
theorem modelTranscribe_mk {A U R : Type*} [CommRing U] [CommRing R]
    (P : AetherProcess A U) (ρ : U →+* R) (x : A) :
    modelTranscribe P ρ (modelClass P ρ x) = transcribe P ρ x :=
  rfl

/-- For any `MultiplicativeAetherProcess`, observational indistinguishability in `[CommRing R]`
coincides with equality of `R`-transcriptions (`IndistinguishableIn ↔ τ_R(x) = τ_R(y)`). -/
theorem indistinguishable_iff_transcribe_eq {A U R : Type*} [CommRing U] [CommRing R]
    (P : MultiplicativeAetherProcess A U) (ρ : U →+* R) (x y : A) :
    IndistinguishableIn P.toAetherProcess ρ x y ↔
      transcribe P.toAetherProcess ρ x = transcribe P.toAetherProcess ρ y := by
  constructor
  · exact indistinguishable_implies_transcribe_eq P.toAetherProcess ρ
  · intro heq probe
    unfold transcribe at heq ⊢
    rw [P.count_mul, P.count_mul, map_mul, map_mul, heq]

/-- Closed vacuum endomorphism space `End (𝟙_ QU.C)` of a `QOU.QuantumUniverse R`. -/
abbrev VacuumEnd.{u, v, w} {R : Type w} [CommRing R]
    (QU : QOU.QuantumUniverse.{u, v, w} R) : Type v :=
  letI := QU.catInst
  letI := QU.monInst
  CategoryTheory.End (𝟙_ QU.C)

/-- **Bridge to `QOU.QuantumUniverse R` (`def:quantum-universe` items 1 & 3):**
For any `QU : QOU.QuantumUniverse R`, closed vacuum processes `End (𝟙_ QU.C)` carry a canonical
`MultiplicativeAetherProcess` transcribed into `R` by `QU.unitEndEquiv.symm`. -/
def quantumUniverseVacuumProcess.{u, v, w} {R : Type w} [CommRing R]
    (QU : QOU.QuantumUniverse.{u, v, w} R) :
    MultiplicativeAetherProcess (VacuumEnd QU) R := by
  letI := QU.catInst
  letI := QU.monInst
  letI := QU.preInst
  exact
    { comp := fun f g => f * g
      idA := 1
      idA_comp := one_mul
      universalCount := fun f => QU.unitEndEquiv.symm f
      count_mul := fun f g => map_mul QU.unitEndEquiv.symm f g }

/-- **Faithfulness of Vacuum Transcription in `QOU.QuantumUniverse R`:**
Over the universe's own ground counting ring `R`, two closed vacuum processes `f, g ∈ End(𝟙_C)`
are `IndistinguishableIn` `R` iff `f = g`, whereas pushing forward along a non-injective ring map
`ρ : R →+* S` collapses every pair whose scalar difference lies in `RingHom.ker ρ`. -/
theorem quantumUniverseVacuum_faithful.{u, v, w} {R : Type w} [CommRing R]
    (QU : QOU.QuantumUniverse.{u, v, w} R)
    (f g : VacuumEnd QU) :
    IndistinguishableIn (quantumUniverseVacuumProcess QU).toAetherProcess (RingHom.id R) f g ↔
      f = g := by
  letI := QU.catInst
  letI := QU.monInst
  letI := QU.preInst
  rw [indistinguishable_iff_transcribe_eq, transcribe_id]
  exact QU.unitEndEquiv.symm.injective.eq_iff

/-! ### Explicit Blindness & Resolution Witness 1: Modular / Dyadic Counting Rings -/

/-- **General Characteristic-`m` Counting Blindness (`modular_blindness_in_zmod`):**
In `ZMod m`, any two integer counts differing by a multiple `(m : ℤ) * c` are observationally
indistinguishable. -/
theorem modular_blindness_in_zmod (m : ℕ) (x c : ℤ) :
    IndistinguishableIn (canonicalRingProcess ℤ).toAetherProcess
      (Int.castRingHom (ZMod m)) x (x + (m : ℤ) * c) := by
  rw [indistinguishable_iff_transcribe_eq]
  unfold transcribe canonicalRingProcess
  simp only [map_add, map_mul, Int.coe_castRingHom, Int.cast_natCast,
    ZMod.natCast_self, zero_mul, add_zero]

/-- Key arithmetic lemma: `2^k` does not vanish in `ZMod (2^(k+1))` for any `k : ℕ`. -/
theorem two_pow_cast_ne_zero_in_zmod_succ (k : ℕ) :
    (((2 ^ k : ℕ) : ZMod (2 ^ (k + 1)))) ≠ 0 := by
  intro h0
  have hval := congrArg ZMod.val h0
  rw [ZMod.val_natCast, ZMod.val_zero] at hval
  have hlt : 2 ^ k < 2 ^ (k + 1) := by
    rw [pow_succ]
    have hpos : 0 < 2 ^ k := Nat.pos_of_ne_zero (pow_ne_zero k (by decide))
    omega
  rw [Nat.mod_eq_of_lt hlt] at hval
  exact pow_ne_zero k (by decide) hval

/-- **Dyadic Blindness & Next-Bit Resolution (`dyadic_blind_at_k_resolved_at_succ`):**
For every bit-precision `k : ℕ` and integer count `x : ℤ`, `x` and `x + 2^k` are
`IndistinguishableIn` `ZMod (2^k)`, yet become **strictly distinguishable** both at the next bit
`ZMod (2^(k+1))` and in the exact integer ring `ℤ`. -/
theorem dyadic_blind_at_k_resolved_at_succ (k : ℕ) (x : ℤ) :
    IndistinguishableIn (canonicalRingProcess ℤ).toAetherProcess
        (Int.castRingHom (ZMod (2 ^ k))) x (x + (2 : ℤ) ^ k) ∧
      ¬ IndistinguishableIn (canonicalRingProcess ℤ).toAetherProcess
        (Int.castRingHom (ZMod (2 ^ (k + 1)))) x (x + (2 : ℤ) ^ k) ∧
      ¬ IndistinguishableIn (canonicalRingProcess ℤ).toAetherProcess
        (RingHom.id ℤ) x (x + (2 : ℤ) ^ k) := by
  refine ⟨?_, ?_, ?_⟩
  · have hmul : (x + (2 : ℤ) ^ k) = x + ((2 ^ k : ℕ) : ℤ) * 1 := by push_cast; ring
    rw [hmul]
    exact modular_blindness_in_zmod (2 ^ k) x 1
  · rw [indistinguishable_iff_transcribe_eq]
    unfold transcribe canonicalRingProcess
    dsimp only
    intro heq
    have hsub : (Int.castRingHom (ZMod (2 ^ (k + 1)))) ((2 : ℤ) ^ k) = 0 := by
      have h1 := congrArg (fun z => z - (Int.castRingHom (ZMod (2 ^ (k + 1)))) x) heq
      simpa [map_add] using h1.symm
    have hnat : (Int.castRingHom (ZMod (2 ^ (k + 1)))) ((2 : ℤ) ^ k) =
        ((2 ^ k : ℕ) : ZMod (2 ^ (k + 1))) := by
      simp only [Int.coe_castRingHom]
      norm_cast
    rw [hnat] at hsub
    exact two_pow_cast_ne_zero_in_zmod_succ k hsub
  · rw [indistinguishable_iff_transcribe_eq]
    unfold transcribe canonicalRingProcess
    simp only [RingHom.id_apply]
    intro heq
    have hpow_pos : (0 : ℤ) < (2 : ℤ) ^ k := pow_pos (by norm_num) k
    linarith

/-! ### Explicit Blindness & Resolution Witness 2: Truncated Perturbative / Habiro Jet Rings -/

/-- **Truncated Polynomial / Habiro Jet Counting Ring (`JetQuotient R N`):**
`R[X] / (X^(N+1))`, retaining Taylor / Habiro / loop-expansion coefficients through order `N` and
annihilating all terms of order `≥ N + 1`. -/
abbrev JetQuotient (R : Type*) [CommRing R] (N : ℕ) : Type _ :=
  Polynomial R ⧸ Ideal.span ({Polynomial.X ^ (N + 1)} : Set (Polynomial R))

/-- Canonical specialization `R[X] →+* R[X] / (X^(N+1))`. -/
noncomputable def jetSpec (R : Type*) [CommRing R] (N : ℕ) :
    Polynomial R →+* JetQuotient R N :=
  Ideal.Quotient.mk (Ideal.span ({Polynomial.X ^ (N + 1)} : Set (Polynomial R)))

/-- Canonical truncation homomorphism `R[X] / (X^(N+2)) →+* R[X] / (X^(N+1))`. -/
noncomputable def jetProj (R : Type*) [CommRing R] (N : ℕ) :
    JetQuotient R (N + 1) →+* JetQuotient R N :=
  Ideal.Quotient.factor
    (Ideal.span_singleton_le_span_singleton.mpr ⟨Polynomial.X, by ring⟩)

@[simp]
theorem jetProj_comp_jetSpec (R : Type*) [CommRing R] (N : ℕ) :
    (jetProj R N).comp (jetSpec R (N + 1)) = jetSpec R N :=
  RingHom.ext fun _ => rfl

/-- **Nilpotent Jet / Loop-Order Blindness & Next-Order Resolution (`jet_blind_at_N_resolved_at_succ`):**
Over **every** `[CommRing R]`, for any polynomial observable `p : Polynomial R` and non-zero
order-`(N+1)` coefficient `c : R` (`c ≠ 0`), `p` and `p + C c * X^(N+1)` are observationally
indistinguishable at jet order `N` (`JetQuotient R N`) and strictly distinguishable at jet order
`N + 1` (`JetQuotient R (N + 1)`). -/
theorem jet_blind_at_N_resolved_at_succ {R : Type*} [CommRing R] (N : ℕ)
    (p : Polynomial R) {c : R} (hc : c ≠ 0) :
    IndistinguishableIn (canonicalRingProcess (Polynomial R)).toAetherProcess
        (jetSpec R N) p (p + Polynomial.C c * Polynomial.X ^ (N + 1)) ∧
      ¬ IndistinguishableIn (canonicalRingProcess (Polynomial R)).toAetherProcess
        (jetSpec R (N + 1)) p (p + Polynomial.C c * Polynomial.X ^ (N + 1)) := by
  refine ⟨?_, ?_⟩
  · rw [indistinguishable_iff_transcribe_eq]
    unfold transcribe canonicalRingProcess
    dsimp only
    rw [map_add]
    have hzero : jetSpec R N (Polynomial.C c * Polynomial.X ^ (N + 1)) = 0 := by
      unfold jetSpec
      rw [Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton]
      exact ⟨Polynomial.C c, mul_comm _ _⟩
    rw [hzero, add_zero]
  · rw [indistinguishable_iff_transcribe_eq]
    unfold transcribe canonicalRingProcess
    dsimp only
    intro heq
    have hzero : jetSpec R (N + 1) (Polynomial.C c * Polynomial.X ^ (N + 1)) = 0 := by
      have h1 := congrArg (fun z => z - jetSpec R (N + 1) p) heq
      simpa [map_add] using h1.symm
    unfold jetSpec at hzero
    rw [Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton] at hzero
    rcases hzero with ⟨Q, hQ⟩
    have hcoeff := congrArg (fun f : Polynomial R => f.coeff (N + 1)) hQ
    (try dsimp only at hcoeff)
    rw [Polynomial.coeff_C_mul, Polynomial.coeff_X_pow_self, mul_one, mul_comm,
      Polynomial.coeff_mul_X_pow'] at hcoeff
    simp only [Nat.not_succ_le_self, ↓reduceIte] at hcoeff
    exact hc hcoeff

/-- **Explicit Habiro Knot Separation Across Jet Counting Orders `N = 0, 1, 2`:**
Using the universal integer Habiro polynomials `habiroChordPartialPoly ℤ M` of the figure-eight
knot `4_1` (`1 - u + 4 u^2 - 35 u^3 + ...` in `u = q + q⁻¹ - 2`) vs the unknot (`1`):
1. At counting order `N = 0` (`ℤ[u]/(u)`), the unknot `1` and `J_2^{poly}(4_1) = 1 - u` collapse to
   the same observable class (`IndistinguishableIn`);
2. At counting order `N = 1` (`ℤ[u]/(u^2)`), `1` and `J_2^{poly}(4_1)` separate strictly
   (`¬ IndistinguishableIn`), while `J_2^{poly}(4_1)` and `J_3^{poly}(4_1)` remain indistinguishable;
3. At counting order `N = 2` (`ℤ[u]/(u^3)`), `J_2^{poly}(4_1)` and `J_3^{poly}(4_1)` separate
   strictly via the `4 u^2` Habiro chord term (`4 ≠ 0`). -/
theorem habiro_unknot_and_fourOne_jet_thresholds :
    IndistinguishableIn (canonicalRingProcess (Polynomial ℤ)).toAetherProcess
        (jetSpec ℤ 0) 1 (habiroChordPartialPoly ℤ 2) ∧
      ¬ IndistinguishableIn (canonicalRingProcess (Polynomial ℤ)).toAetherProcess
        (jetSpec ℤ 1) 1 (habiroChordPartialPoly ℤ 2) ∧
      IndistinguishableIn (canonicalRingProcess (Polynomial ℤ)).toAetherProcess
        (jetSpec ℤ 1) (habiroChordPartialPoly ℤ 2) (habiroChordPartialPoly ℤ 3) ∧
      ¬ IndistinguishableIn (canonicalRingProcess (Polynomial ℤ)).toAetherProcess
        (jetSpec ℤ 2) (habiroChordPartialPoly ℤ 2) (habiroChordPartialPoly ℤ 3) := by
  have hj2 : habiroChordPartialPoly ℤ 2 = 1 + Polynomial.C (-1 : ℤ) * Polynomial.X ^ 1 := by
    simp only [habiroChordPartialPoly, habiroChordTermPoly, Finset.sum_range_succ,
      Finset.sum_range_zero, Finset.prod_range_succ, Finset.prod_range_zero, chebChordPoly,
      map_neg, map_one]
    ring
  have hj3 : habiroChordPartialPoly ℤ 3 =
      habiroChordPartialPoly ℤ 2 + (Polynomial.C (4 : ℤ) * Polynomial.X ^ 2 + Polynomial.X ^ 3) := by
    rw [hj2]
    simp only [habiroChordPartialPoly, habiroChordTermPoly, Finset.sum_range_succ,
      Finset.sum_range_zero, Finset.prod_range_succ, Finset.prod_range_zero, chebChordPoly,
      map_neg, map_one, map_ofNat]
    ring
  have h01 := jet_blind_at_N_resolved_at_succ (R := ℤ) 0 1 (c := -1) (by norm_num)
  rw [← hj2] at h01
  refine ⟨h01.1, h01.2, ?_, ?_⟩
  · rw [hj3, indistinguishable_iff_transcribe_eq]
    unfold transcribe canonicalRingProcess
    dsimp only
    rw [map_add]
    have hz : jetSpec ℤ 1 (Polynomial.C (4 : ℤ) * Polynomial.X ^ 2 + Polynomial.X ^ 3) = 0 := by
      unfold jetSpec
      rw [Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton]
      exact ⟨Polynomial.C 4 + Polynomial.X, by ring⟩
    rw [hz, add_zero]
  · rw [hj3, indistinguishable_iff_transcribe_eq]
    unfold transcribe canonicalRingProcess
    dsimp only
    intro heq
    have hz : jetSpec ℤ 2 (Polynomial.C (4 : ℤ) * Polynomial.X ^ 2 + Polynomial.X ^ 3) = 0 := by
      have h1 := congrArg (fun z => z - jetSpec ℤ 2 (habiroChordPartialPoly ℤ 2)) heq
      simpa [map_add] using h1.symm
    unfold jetSpec at hz
    rw [Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton] at hz
    rcases hz with ⟨Q, hQ⟩
    have hcoeff := congrArg (fun f : Polynomial ℤ => f.coeff 2) hQ
    (try dsimp only at hcoeff)
    rw [Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow_self,
      Polynomial.coeff_X_pow, if_neg (by decide : (2 : ℕ) ≠ 3), mul_one, add_zero,
      mul_comm, Polynomial.coeff_mul_X_pow'] at hcoeff
    simp only [(by decide : ¬ (3 ≤ 2)), ↓reduceIte] at hcoeff
    norm_num at hcoeff

end IndistinguishabilityAndQuotientModels

/-! ## §3 Constructivist Iterative Counting Tower & Monotonic `StagedCut` Accuracy -/

section ConstructiveCountingTowers

/-- **Constructivist Iterative Counting Tower (`ConstructiveCountingTower`):**
An indexed hierarchy of commutative counting rings `RingAt N` linked by coarse-graining /
truncation homomorphisms `proj N : RingAt (N + 1) →+* RingAt N` and coherent transcriptions
`spec N : U →+* RingAt N` (`(proj N).comp (spec (N + 1)) = spec N`). Climbing the tower (`N`
increasing) refines the counting ring and shrinks the observational blindness kernel. -/
structure ConstructiveCountingTower {A U : Type*} [CommRing U] (P : AetherProcess A U) where
  RingAt : ℕ → Type*
  ringInst : ∀ N : ℕ, CommRing (RingAt N)
  proj : ∀ N : ℕ, RingAt (N + 1) →+* RingAt N
  spec : ∀ N : ℕ, U →+* RingAt N
  spec_coherent : ∀ N : ℕ, (proj N).comp (spec (N + 1)) = spec N

attribute [instance] ConstructiveCountingTower.ringInst

namespace ConstructiveCountingTower

variable {A U : Type*} [CommRing U] {P : AetherProcess A U} (T : ConstructiveCountingTower P)

/-- Stage-`N` transcription `τ_N : A → T.RingAt N`. -/
def transcribeAt (N : ℕ) (x : A) : T.RingAt N :=
  transcribe P (T.spec N) x

/-- Multistep coarse-graining homomorphism `T.RingAt (M + d) →+* T.RingAt M`. -/
def projFromAdd (M : ℕ) : ∀ d : ℕ, T.RingAt (M + d) →+* T.RingAt M
  | 0 => RingHom.id (T.RingAt M)
  | d + 1 => (projFromAdd M d).comp (T.proj (M + d))

theorem projFromAdd_spec (M d : ℕ) :
    (projFromAdd T M d).comp (T.spec (M + d)) = T.spec M := by
  induction d with
  | zero => rfl
  | succ d ih =>
    unfold projFromAdd
    rw [RingHom.comp_assoc]
    have hcoh : (T.proj (M + d)).comp (T.spec (M + (d + 1))) = T.spec (M + d) :=
      T.spec_coherent (M + d)
    rw [hcoh, ih]

theorem projFromAdd_transcribeAt (M d : ℕ) (x : A) :
    (projFromAdd T M d) (T.transcribeAt (M + d) x) = T.transcribeAt M x :=
  transcription_naturality P (T.spec (M + d)) (T.spec M) (projFromAdd T M d)
    (projFromAdd_spec T M d) x

/-- Single-step contraction of the indistinguishability kernel: if `x` and `y` cannot be separated
at counting stage `N + 1`, they cannot be separated at stage `N`. -/
theorem indistinguishable_succ (N : ℕ) {x y : A}
    (h : IndistinguishableIn P (T.spec (N + 1)) x y) :
    IndistinguishableIn P (T.spec N) x y := by
  intro probe
  have h1 := congrArg (T.proj N) (h probe)
  rwa [transcription_naturality P (T.spec (N + 1)) (T.spec N) (T.proj N) (T.spec_coherent N),
    transcription_naturality P (T.spec (N + 1)) (T.spec N) (T.proj N) (T.spec_coherent N)] at h1

/-- **Monotonic Observational Refinement (`indistinguishable_antitone`):**
Across any counting-ring tower `T`, the observational blindness kernel shrinks monotonically with
the counting stage: `M ≤ N → IndistinguishableIn_N x y → IndistinguishableIn_M x y`. -/
theorem indistinguishable_antitone {M N : ℕ} (hMN : M ≤ N) {x y : A}
    (h : IndistinguishableIn P (T.spec N) x y) :
    IndistinguishableIn P (T.spec M) x y := by
  induction N, hMN using Nat.le_induction with
  | base => exact h
  | succ k _ ih => exact ih (T.indistinguishable_succ k h)

/-- **Permanent Empirical Separation (`distinguishable_mono`):**
Once two aether processes `x, y : A` are distinguished at some finite counting stage `M`, they
remain **permanently distinguishable** at every higher counting stage `N ≥ M`. -/
theorem distinguishable_mono {M N : ℕ} (hMN : M ≤ N) {x y : A}
    (hdist : ¬ IndistinguishableIn P (T.spec M) x y) :
    ¬ IndistinguishableIn P (T.spec N) x y :=
  fun hN => hdist (T.indistinguishable_antitone hMN hN)

/-- Canonical quotient-model coarse-graining map from stage `N` to stage `M` (`M ≤ N`). -/
def modelRefinementMap {M N : ℕ} (hMN : M ≤ N) :
    PhysicalModelIn P (T.spec N) → PhysicalModelIn P (T.spec M) :=
  Quotient.map id (fun _ _ h => T.indistinguishable_antitone hMN h)

@[simp]
theorem modelRefinementMap_mk {M N : ℕ} (hMN : M ≤ N) (x : A) :
    T.modelRefinementMap hMN (modelClass P (T.spec N) x) = modelClass P (T.spec M) x :=
  rfl

/-- Every higher-stage physical quotient model surjects canonically onto every lower-stage model. -/
theorem modelRefinementMap_surjective {M N : ℕ} (hMN : M ≤ N) :
    Function.Surjective (T.modelRefinementMap hMN) := by
  intro q
  refine Quotient.inductionOn q fun x => ?_
  exact ⟨modelClass P (T.spec N) x, rfl⟩

/-- Functoriality of quotient-model coarse-graining across `K ≤ M ≤ N`. -/
theorem modelRefinementMap_comp {K M N : ℕ} (hKM : K ≤ M) (hMN : M ≤ N) :
    (T.modelRefinementMap hKM) ∘ (T.modelRefinementMap hMN) =
      T.modelRefinementMap (le_trans hKM hMN) := by
  funext q
  refine Quotient.inductionOn q fun _ => rfl

/-- **Strict Model Refinement Criterion (`modelRefinementMap_not_injective_of_newly_resolved`):**
Whenever stage `N` resolves at least one pair `(x, y)` that was blind at stage `M`, the quotient
map `PhysicalModelIn_N → PhysicalModelIn_M` is strictly non-injective (the state/observable space
at stage `N` has strictly finer resolution than at stage `M`). -/
theorem modelRefinementMap_not_injective_of_newly_resolved {M N : ℕ} (hMN : M ≤ N)
    {x y : A} (hblind : IndistinguishableIn P (T.spec M) x y)
    (hres : ¬ IndistinguishableIn P (T.spec N) x y) :
    ¬ Function.Injective (T.modelRefinementMap hMN) := by
  intro hinj
  have heqM : T.modelRefinementMap hMN (modelClass P (T.spec N) x) =
      T.modelRefinementMap hMN (modelClass P (T.spec N) y) := by
    simp only [modelRefinementMap_mk]
    exact (modelClass_eq_iff P (T.spec M) x y).mpr hblind
  have heqN := hinj heqM
  exact hres ((modelClass_eq_iff P (T.spec N) x y).mp heqN)

end ConstructiveCountingTower

/-- **Canonical Dyadic Counting Tower (`N ↦ ZMod (2^N)`):**
Iterative finite-bit integer counting rings connected by modular reduction `ZMod (2^(N+1)) →+* ZMod (2^N)`. -/
def dyadicCountingTower :
    ConstructiveCountingTower (canonicalRingProcess ℤ).toAetherProcess where
  RingAt N := ZMod (2 ^ N)
  ringInst _ := inferInstance
  proj N := ZMod.castHom (pow_dvd_pow 2 (Nat.le_succ N)) (ZMod (2 ^ N))
  spec N := Int.castRingHom (ZMod (2 ^ N))
  spec_coherent _ := RingHom.ext_int _ _

/-- Every step `N → N + 1` of `dyadicCountingTower` strictly refines `PhysicalModelIn`! -/
theorem dyadicCountingTower_strict_refinement (N : ℕ) :
    ¬ Function.Injective (dyadicCountingTower.modelRefinementMap (Nat.le_succ N)) := by
  have h := dyadic_blind_at_k_resolved_at_succ N 0
  exact dyadicCountingTower.modelRefinementMap_not_injective_of_newly_resolved
    (Nat.le_succ N) h.1 h.2.1

/-- **Canonical Jet / Habiro Counting Tower (`N ↦ R[X] / (X^(N+1))`):**
Iterative polynomial jet counting rings over any `[CommRing R]`. -/
noncomputable def jetCountingTower (R : Type*) [CommRing R] :
    ConstructiveCountingTower (canonicalRingProcess (Polynomial R)).toAetherProcess where
  RingAt N := JetQuotient R N
  ringInst _ := inferInstance
  proj N := jetProj R N
  spec N := jetSpec R N
  spec_coherent N := jetProj_comp_jetSpec R N

/-- Over every nontrivial `[CommRing R]`, every step `N → N + 1` of `jetCountingTower R` strictly
refines `PhysicalModelIn`! -/
theorem jetCountingTower_strict_refinement (R : Type*) [CommRing R] [Nontrivial R] (N : ℕ) :
    ¬ Function.Injective ((jetCountingTower R).modelRefinementMap (Nat.le_succ N)) := by
  have h := jet_blind_at_N_resolved_at_succ (R := R) N 0 (c := 1) one_ne_zero
  exact (jetCountingTower R).modelRefinementMap_not_injective_of_newly_resolved
    (Nat.le_succ N) h.1 h.2

/-- Permanent Habiro separation of unknot (`1`) and figure-eight (`4_1`) at all jet orders `N ≥ 1`. -/
theorem habiro_unknot_fourOne_distinguishable_for_all_ge_one {N : ℕ} (hN : 1 ≤ N) :
    ¬ IndistinguishableIn (canonicalRingProcess (Polynomial ℤ)).toAetherProcess
      ((jetCountingTower ℤ).spec N) 1 (habiroChordPartialPoly ℤ 2) :=
  (jetCountingTower ℤ).distinguishable_mono hN habiro_unknot_and_fourOne_jet_thresholds.2.1

end ConstructiveCountingTowers

/-! ## §4 Bridge to Rational `LawvereCut` & `StagedCut` Observational Accuracy (`0 Coev`, `0 ℝ`) -/

section StagedCutAccuracyBridge

/-- **Monotonic `WithinResolution` Tightening Across `StagedCut` (`0 Coev`, `0 ℝ`):**
Whenever `M ≤ N`, stage `N` of a `StagedCut` achieves every rational resolution already certified
by the stage-`M` interval width `S.width M`. -/
theorem stagedCut_withinResolution_mono (S : StagedCut) {M N : ℕ} (hMN : M ≤ N) :
    (S.cut N).WithinResolution (S.width M) :=
  (S.withinResolution_width N).mono (S.width_anti hMN)

/-- Stage-`N` rational benchmark exclusion predicate: an empirical rational datum `x_exp : ℚ`
lies strictly outside the certified bracket `[S.lo N, S.hi N]`. -/
def ExcludesBenchmark (S : StagedCut) (N : ℕ) (x_exp : ℚ) : Prop :=
  x_exp < S.lo N ∨ S.hi N < x_exp

/-- Excluding `x_exp` at stage `N` refutes `Cut.Contains` for `(S.cut N)` without `Coev` or `ℝ`. -/
theorem excludesBenchmark_not_contains (S : StagedCut) (N : ℕ) (x_exp : ℚ)
    (hex : ExcludesBenchmark S N x_exp) :
    ¬ (S.cut N).Contains x_exp := by
  rintro ⟨hlo, hhi⟩
  have ha := hlo (S.lo N) (S.lo_mem N)
  have hb := hhi (S.hi N) (S.hi_mem N)
  rcases hex with hlt | hgt <;> linarith

/-- **Permanent Empirical Falsification (`excludesBenchmark_mono`, `0 Coev`, `0 ℝ`):**
Once a theoretical model rung `S : StagedCut` excludes an empirical rational benchmark `x_exp : ℚ`
at counting stage `M`, `x_exp` remains **permanently excluded** (`¬ (S.cut N).Contains x_exp`) at
every higher counting stage `N ≥ M`. -/
theorem excludesBenchmark_mono (S : StagedCut) {M N : ℕ} (hMN : M ≤ N) {x_exp : ℚ}
    (hex : ExcludesBenchmark S M x_exp) :
    ExcludesBenchmark S N x_exp := by
  have hlo : S.lo M ≤ S.lo N := S.lo_mono hMN
  have hhi : S.hi N ≤ S.hi M := S.hi_anti hMN
  rcases hex with hlt | hgt
  · exact Or.inl (lt_of_lt_of_le hlt hlo)
  · exact Or.inr (lt_of_le_of_lt hhi hgt)

/-- Strict disjointness of two `StagedCut` observable brackets at counting stage `N`. -/
def IntervalsSeparatedAt (S₁ S₂ : StagedCut) (N : ℕ) : Prop :=
  S₁.hi N < S₂.lo N ∨ S₂.hi N < S₁.lo N

/-- **Monotonic Separation of Competing Theoretical Rungs (`intervalsSeparatedAt_mono`):**
Once two observables or loop-order approximations `S₁, S₂ : StagedCut` have disjoint rational
brackets at counting stage `M`, their brackets remain strictly disjoint at every `N ≥ M` and
admit no common `Cut.Contains` value in `ℚ`. -/
theorem intervalsSeparatedAt_mono (S₁ S₂ : StagedCut) {M N : ℕ} (hMN : M ≤ N)
    (hsep : IntervalsSeparatedAt S₁ S₂ M) :
    IntervalsSeparatedAt S₁ S₂ N ∧
      ¬ ∃ q : ℚ, (S₁.cut N).Contains q ∧ (S₂.cut N).Contains q := by
  have hsepN : IntervalsSeparatedAt S₁ S₂ N := by
    rcases hsep with h12 | h21
    · exact Or.inl (lt_of_le_of_lt (S₁.hi_anti hMN) (lt_of_lt_of_le h12 (S₂.lo_mono hMN)))
    · exact Or.inr (lt_of_le_of_lt (S₂.hi_anti hMN) (lt_of_lt_of_le h21 (S₁.lo_mono hMN)))
  refine ⟨hsepN, ?_⟩
  rintro ⟨q, ⟨h1lo, h1hi⟩, ⟨h2lo, h2hi⟩⟩
  have a1 := h1lo (S₁.lo N) (S₁.lo_mem N)
  have b1 := h1hi (S₁.hi N) (S₁.hi_mem N)
  have a2 := h2lo (S₂.lo N) (S₂.lo_mem N)
  have b2 := h2hi (S₂.hi N) (S₂.hi_mem N)
  rcases hsepN with hlt | hgt <;> linarith

universe wTower in
/-- **Certified Observable Tower (`ObservableAccuracyTower`):**
Couples a `ConstructiveCountingTower` `T` directly to stagewise `StagedCut` rational brackets in a
manner invariant under stage-`N` observational indistinguishability, unifying ring-theoretic
observable separation with monotonic `LawvereCut` interval accuracy. -/
structure ObservableAccuracyTower {A U : Type*} [CommRing U] (P : AetherProcess A U) where
  tower : ConstructiveCountingTower.{_, _, wTower} P
  stagedCut : A → StagedCut
  cut_respects_indistinguishability :
    ∀ (N : ℕ) {x y : A}, IndistinguishableIn P (tower.spec N) x y →
      (stagedCut x).lo N = (stagedCut y).lo N ∧ (stagedCut x).hi N = (stagedCut y).hi N

/-- Contrapositive accuracy separation: if `stagedCut x` and `stagedCut y` have disjoint rational
brackets at stage `M`, then `x` and `y` are **strictly distinguishable** in `T.RingAt N` for every
`N ≥ M` (`modelClass_N x ≠ modelClass_N y`). -/
theorem ObservableAccuracyTower.distinguishable_of_intervalsSeparatedAt
    {A U : Type*} [CommRing U] {P : AetherProcess A U}
    (O : ObservableAccuracyTower P) {M N : ℕ} (hMN : M ≤ N) {x y : A}
    (hsep : IntervalsSeparatedAt (O.stagedCut x) (O.stagedCut y) M) :
    ¬ IndistinguishableIn P (O.tower.spec N) x y := by
  refine O.tower.distinguishable_mono hMN fun hblindM => ?_
  rcases O.cut_respects_indistinguishability M hblindM with ⟨hlo_eq, hhi_eq⟩
  have hx_le : (O.stagedCut x).lo M ≤ (O.stagedCut x).hi M := (O.stagedCut x).lo_le_hi M
  rcases hsep with h12 | h21 <;> linarith

end StagedCutAccuracyBridge

/-! ## §5 Base-change surjection of quotient models, and the bundled statement -/

section BaseChangeAndBundle

universe u v w

/-- Indistinguishability descends along a base change `f : R' →+* R` with `f.comp ρ' = ρ`:
processes that no probe separates in `R'` are not separated in `R` either. -/
theorem indistinguishable_of_baseChange {A U R' R : Type*} [CommRing U] [CommRing R']
    [CommRing R] (P : AetherProcess A U) (ρ' : U →+* R') (ρ : U →+* R) (f : R' →+* R)
    (hf : f.comp ρ' = ρ) {x y : A} (h : IndistinguishableIn P ρ' x y) :
    IndistinguishableIn P ρ x y := by
  intro probe
  have h1 := congrArg f (h probe)
  rwa [transcription_naturality P ρ' ρ f hf, transcription_naturality P ρ' ρ f hf] at h1

/-- The canonical map of quotient models `𝓜_{R'} → 𝓜_R` induced by a base change. -/
def baseChangeModelMap {A U R' R : Type*} [CommRing U] [CommRing R'] [CommRing R]
    (P : AetherProcess A U) (ρ' : U →+* R') (ρ : U →+* R) (f : R' →+* R)
    (hf : f.comp ρ' = ρ) : PhysicalModelIn P ρ' → PhysicalModelIn P ρ :=
  Quotient.map id (fun _ _ h => indistinguishable_of_baseChange P ρ' ρ f hf h)

/-- The base-change map of quotient models is surjective. -/
theorem baseChangeModelMap_surjective {A U R' R : Type*} [CommRing U] [CommRing R']
    [CommRing R] (P : AetherProcess A U) (ρ' : U →+* R') (ρ : U →+* R) (f : R' →+* R)
    (hf : f.comp ρ' = ρ) : Function.Surjective (baseChangeModelMap P ρ' ρ f hf) := by
  intro q
  refine Quotient.inductionOn q fun x => ?_
  exact ⟨modelClass P ρ' x, rfl⟩

/-- **Bundled statement of `thm:ontological-transcription-counting-ring`.** One conjunct per
item of the statement:

1. base-change naturality of transcription, the surjection of quotient models it induces, and
   faithfulness of the vacuum transcription of a quantum universe over its own ring;
2. dyadic blindness at bit depth `k` resolved at `k + 1` and in `ℤ`, and jet blindness at order
   `N` resolved at order `N + 1`;
3. in every constructive counting tower: monotone contraction of indistinguishability, permanent
   separation, surjectivity and functoriality of the coarse-graining maps, their non-injectivity
   when a blind pair is resolved, and strict refinement at every step of the dyadic and jet towers;
4. in every observable accuracy tower: non-negative, non-increasing widths, permanent exclusion of
   a rational benchmark, permanent disjointness of separated brackets, and distinct quotient
   classes at every later stage. -/
theorem ontological_transcription_counting_ring :
    -- Item 1
    ((∀ {A U R' R : Type u} [CommRing U] [CommRing R'] [CommRing R]
        (P : AetherProcess A U) (ρ' : U →+* R') (ρ : U →+* R) (f : R' →+* R),
        f.comp ρ' = ρ →
          (∀ x : A, f (transcribe P ρ' x) = transcribe P ρ x) ∧
          ∃ coarse : PhysicalModelIn P ρ' → PhysicalModelIn P ρ,
            Function.Surjective coarse ∧ ∀ x : A, coarse (modelClass P ρ' x) = modelClass P ρ x) ∧
      (∀ {R : Type w} [CommRing R] (QU : QOU.QuantumUniverse.{u, v, w} R) (g₁ g₂ : VacuumEnd QU),
        IndistinguishableIn (quantumUniverseVacuumProcess QU).toAetherProcess (RingHom.id R)
          g₁ g₂ ↔ g₁ = g₂)) ∧
    -- Item 2
    ((∀ (k : ℕ) (x : ℤ),
        IndistinguishableIn (canonicalRingProcess ℤ).toAetherProcess
            (Int.castRingHom (ZMod (2 ^ k))) x (x + (2 : ℤ) ^ k) ∧
          ¬ IndistinguishableIn (canonicalRingProcess ℤ).toAetherProcess
            (Int.castRingHom (ZMod (2 ^ (k + 1)))) x (x + (2 : ℤ) ^ k) ∧
          ¬ IndistinguishableIn (canonicalRingProcess ℤ).toAetherProcess
            (RingHom.id ℤ) x (x + (2 : ℤ) ^ k)) ∧
      (∀ {R₀ : Type u} [CommRing R₀] (N : ℕ) (p : Polynomial R₀) (c : R₀), c ≠ 0 →
        IndistinguishableIn (canonicalRingProcess (Polynomial R₀)).toAetherProcess
            (jetSpec R₀ N) p (p + Polynomial.C c * Polynomial.X ^ (N + 1)) ∧
          ¬ IndistinguishableIn (canonicalRingProcess (Polynomial R₀)).toAetherProcess
            (jetSpec R₀ (N + 1)) p (p + Polynomial.C c * Polynomial.X ^ (N + 1)))) ∧
    -- Item 3
    ((∀ {A U : Type u} [CommRing U] {P : AetherProcess A U} (T : ConstructiveCountingTower P)
        {M N : ℕ} (hMN : M ≤ N) (x y : A),
        (IndistinguishableIn P (T.spec N) x y → IndistinguishableIn P (T.spec M) x y) ∧
        (¬ IndistinguishableIn P (T.spec M) x y → ¬ IndistinguishableIn P (T.spec N) x y) ∧
        Function.Surjective (T.modelRefinementMap hMN) ∧
        (IndistinguishableIn P (T.spec M) x y → ¬ IndistinguishableIn P (T.spec N) x y →
          ¬ Function.Injective (T.modelRefinementMap hMN))) ∧
      (∀ {A U : Type u} [CommRing U] {P : AetherProcess A U} (T : ConstructiveCountingTower P)
        {K M N : ℕ} (hKM : K ≤ M) (hMN : M ≤ N),
        (T.modelRefinementMap hKM) ∘ (T.modelRefinementMap hMN) =
          T.modelRefinementMap (le_trans hKM hMN)) ∧
      (∀ N : ℕ, ¬ Function.Injective (dyadicCountingTower.modelRefinementMap (Nat.le_succ N))) ∧
      (∀ {R₀ : Type u} [CommRing R₀] [Nontrivial R₀] (N : ℕ),
        ¬ Function.Injective ((jetCountingTower R₀).modelRefinementMap (Nat.le_succ N)))) ∧
    -- Item 4
    (∀ {A U : Type u} [CommRing U] {P : AetherProcess A U} (O : ObservableAccuracyTower P)
        {M N : ℕ}, M ≤ N → ∀ x y : A,
        0 ≤ (O.stagedCut x).width N ∧
        (O.stagedCut x).width N ≤ (O.stagedCut x).width M ∧
        (∀ r : ℚ, ExcludesBenchmark (O.stagedCut x) M r →
          ExcludesBenchmark (O.stagedCut x) N r) ∧
        (IntervalsSeparatedAt (O.stagedCut x) (O.stagedCut y) M →
          IntervalsSeparatedAt (O.stagedCut x) (O.stagedCut y) N ∧
          modelClass P (O.tower.spec N) x ≠ modelClass P (O.tower.spec N) y)) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · intro A U R' R _ _ _ P ρ' ρ f hf
    exact ⟨transcription_naturality P ρ' ρ f hf, baseChangeModelMap P ρ' ρ f hf,
      baseChangeModelMap_surjective P ρ' ρ f hf, fun _ => rfl⟩
  · intro R _ QU g₁ g₂
    exact quantumUniverseVacuum_faithful QU g₁ g₂
  · exact dyadic_blind_at_k_resolved_at_succ
  · intro R₀ _ N p c hc
    exact jet_blind_at_N_resolved_at_succ N p hc
  · intro A U _ P T M N hMN x y
    exact ⟨T.indistinguishable_antitone hMN, T.distinguishable_mono hMN,
      T.modelRefinementMap_surjective hMN,
      fun hb hr => T.modelRefinementMap_not_injective_of_newly_resolved hMN hb hr⟩
  · intro A U _ P T K M N hKM hMN
    exact T.modelRefinementMap_comp hKM hMN
  · exact dyadicCountingTower_strict_refinement
  · intro R₀ _ _ N
    exact jetCountingTower_strict_refinement R₀ N
  · intro A U _ P O M N hMN x y
    refine ⟨(O.stagedCut x).width_nonneg N, (O.stagedCut x).width_anti hMN,
      fun r hr => excludesBenchmark_mono (O.stagedCut x) hMN hr, fun hsep => ?_⟩
    exact ⟨(intervalsSeparatedAt_mono _ _ hMN hsep).1,
      (distinguishable_iff_modelClass_ne P (O.tower.spec N) x y).mp
        (O.distinguishable_of_intervalsSeparatedAt hMN hsep)⟩

/-- **Statement of `thm:ontological-transcription-counting-ring`.** Base-change naturality of
transcription with the induced surjection of quotient models, and, in every constructive counting
tower, monotone contraction of indistinguishability, permanent separation, surjectivity and
functoriality of the coarse-graining maps, their non-injectivity when a blind pair is resolved,
and strict refinement at every step of the dyadic and jet towers. -/
theorem ontological_transcription_naturality_and_towers :
    (∀ {A U R' R : Type u} [CommRing U] [CommRing R'] [CommRing R]
        (P : AetherProcess A U) (ρ' : U →+* R') (ρ : U →+* R) (f : R' →+* R),
        f.comp ρ' = ρ →
          (∀ x : A, f (transcribe P ρ' x) = transcribe P ρ x) ∧
          ∃ coarse : PhysicalModelIn P ρ' → PhysicalModelIn P ρ,
            Function.Surjective coarse ∧ ∀ x : A, coarse (modelClass P ρ' x) = modelClass P ρ x) ∧
    ((∀ {A U : Type u} [CommRing U] {P : AetherProcess A U} (T : ConstructiveCountingTower P)
        {M N : ℕ} (hMN : M ≤ N) (x y : A),
        (IndistinguishableIn P (T.spec N) x y → IndistinguishableIn P (T.spec M) x y) ∧
        (¬ IndistinguishableIn P (T.spec M) x y → ¬ IndistinguishableIn P (T.spec N) x y) ∧
        Function.Surjective (T.modelRefinementMap hMN) ∧
        (IndistinguishableIn P (T.spec M) x y → ¬ IndistinguishableIn P (T.spec N) x y →
          ¬ Function.Injective (T.modelRefinementMap hMN))) ∧
      (∀ {A U : Type u} [CommRing U] {P : AetherProcess A U} (T : ConstructiveCountingTower P)
        {K M N : ℕ} (hKM : K ≤ M) (hMN : M ≤ N),
        (T.modelRefinementMap hKM) ∘ (T.modelRefinementMap hMN) =
          T.modelRefinementMap (le_trans hKM hMN)) ∧
      (∀ N : ℕ, ¬ Function.Injective (dyadicCountingTower.modelRefinementMap (Nat.le_succ N))) ∧
      (∀ {R₀ : Type u} [CommRing R₀] [Nontrivial R₀] (N : ℕ),
        ¬ Function.Injective ((jetCountingTower R₀).modelRefinementMap (Nat.le_succ N)))) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro A U R' R _ _ _ P ρ' ρ f hf
    exact ⟨transcription_naturality P ρ' ρ f hf, baseChangeModelMap P ρ' ρ f hf,
      baseChangeModelMap_surjective P ρ' ρ f hf, fun _ => rfl⟩
  · intro A U _ P T M N hMN x y
    exact ⟨T.indistinguishable_antitone hMN, T.distinguishable_mono hMN,
      T.modelRefinementMap_surjective hMN,
      fun hb hr => T.modelRefinementMap_not_injective_of_newly_resolved hMN hb hr⟩
  · intro A U _ P T K M N hKM hMN
    exact T.modelRefinementMap_comp hKM hMN
  · exact dyadicCountingTower_strict_refinement
  · intro R₀ _ _ N
    exact jetCountingTower_strict_refinement R₀ N

/-- **Statement of `ex:dyadic-and-jet-blindness`.** Dyadic blindness at bit depth `k` resolved at
`k + 1` and in `ℤ`, and jet blindness at order `N` resolved at order `N + 1`. -/
theorem dyadic_and_jet_blindness :
    (∀ (k : ℕ) (x : ℤ),
        IndistinguishableIn (canonicalRingProcess ℤ).toAetherProcess
            (Int.castRingHom (ZMod (2 ^ k))) x (x + (2 : ℤ) ^ k) ∧
          ¬ IndistinguishableIn (canonicalRingProcess ℤ).toAetherProcess
            (Int.castRingHom (ZMod (2 ^ (k + 1)))) x (x + (2 : ℤ) ^ k) ∧
          ¬ IndistinguishableIn (canonicalRingProcess ℤ).toAetherProcess
            (RingHom.id ℤ) x (x + (2 : ℤ) ^ k)) ∧
      (∀ {R₀ : Type u} [CommRing R₀] (N : ℕ) (p : Polynomial R₀) (c : R₀), c ≠ 0 →
        IndistinguishableIn (canonicalRingProcess (Polynomial R₀)).toAetherProcess
            (jetSpec R₀ N) p (p + Polynomial.C c * Polynomial.X ^ (N + 1)) ∧
          ¬ IndistinguishableIn (canonicalRingProcess (Polynomial R₀)).toAetherProcess
            (jetSpec R₀ (N + 1)) p (p + Polynomial.C c * Polynomial.X ^ (N + 1))) :=
  ⟨dyadic_blind_at_k_resolved_at_succ, fun N p _ hc => jet_blind_at_N_resolved_at_succ N p hc⟩

end BaseChangeAndBundle

end QOU.Core.OntologicalTranscriptionAndCountingTower
