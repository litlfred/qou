import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Group.Subgroup.Ker
import Mathlib.GroupTheory.QuotientGroup.Defs
import Mathlib.Algebra.Group.Center
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Units.Basic

set_option autoImplicit false

/-!
# Mass descent: trace readouts factor through the cocentre

Bean `qou-oq5r`, route (b) ("Build the real formalisation", owner card
2026-12-15), first step.  Ring-first: `A` is any ring, the readouts take values
in any additive group, and no field, fraction, real number or measured value
is used.  Everything is stated additively, so it holds over `ℤ` and therefore
for every coefficient ring at once: a `K`-linear trace is in particular an
additive one, and the commutator span over `K` has the same elements as the
additive span, since `r • (a b - b a) = (r • a) b - b (r • a)`.

## Why this is the honest form of the additive claim

The flat statement `B = B^desc + B^trans` over free real fields is refutable
(`QOU.ParticleInteractions.mass_categorical_descent_unconstrained_false`), and
a predicate split of a finite sum is true by definition.  What carries content
is the structure of the readout that turns an element of the algebra into a
number.  Every readout in the corpus (the Markov trace `tr_z`, the characters
of the one-dimensional blocks `(n)` and `(1^n)`, block traces `χ^λ`) is a
**trace**: an additive map with `τ (a * b) = τ (b * a)`.  This file proves,
for every ring and every such readout:

1. `isTrace_iff_commSpan_le_ker`, `IsTrace.liftCocentre`,
   `IsTrace.liftCocentre_unique`, `isTrace_comp_mk`: a map is a trace exactly
   when it kills the commutator span `[A, A]`, and traces are the same thing as
   maps out of the cocentre `HH₀(A) = A ⧸ [A, A]`.  No splitting hypothesis.
2. `traceReadout_add_commSpan`, `traceReadout_conj`: any function `F` of trace
   values (a sum of `log |·|` of trace values, which is how the three-invariant
   Wedderburn functional is built, is one) is unchanged by adding an element of
   `[A, A]` and by conjugating by a unit.  No splitting hypothesis.
3. Under a centre–cocentre splitting `A = Z(A) ⊕ [A, A]` (`CentreCocentreSplit`;
   it holds for split semisimple `H_n(q)` with invertible block dimensions,
   Dipper–James 1986 and Geck–Pfeiffer 2000 Ch. 7–8, cited and not formalised
   here; the matrix-algebra case is proved in the sibling of
   `thm:centre-cocentre-descent`):
   * `binding_additive`: for an additive binding functional `Φ`, the identity
     `Φ x = Φ (desc x) + Φ (trans x)` is **derived** from additivity and the
     decomposition `x = desc x + trans x`;
   * `transient_vanishes_iff_isTrace`: the transient contribution
     `Φ (trans x)` vanishes for every `x` **if and only if** `Φ` is a trace;
   * `traceReadout_descends`: every trace readout depends on `x` only through
     its central part `desc x`.

So for every readout built from traces the transient (commutator) sector
contributes nothing, and the descended part carries the whole binding.  A
nonzero transient sector needs an additive readout that is not a trace
(`not_isTrace_of_transient_ne_zero`).  This is a theorem about the readout, not
an assumption about the physics.

## Literature

"Trace ⇔ factors through `A / [A, A]`" is standard (Hochschild homology in
degree zero; Loday, *Cyclic homology*, §1.1).  For Iwahori–Hecke algebras the
cocentre is free with a basis indexed by conjugacy classes, and traces are
determined by their values on minimal-length class representatives
(Geck–Pfeiffer 2000, Ch. 8); the cocentre–representation duality is in He,
arXiv:1406.7574.  Nothing here depends on those results; they are the route to
the `H_n(q)` instance, the next step of the bean.
-/

namespace QOU.MassTheory.DescentReadout

variable {A : Type*} [Ring A]

section Cocentre

variable (A)

/-- The additive span `[A, A]` of all commutators `a * b - b * a`. -/
def commSpan : AddSubgroup A :=
  AddSubgroup.closure {x : A | ∃ a b : A, x = a * b - b * a}

/-- The cocentre `HH₀(A) = A ⧸ [A, A]`. -/
abbrev Cocentre : Type _ := A ⧸ commSpan A

variable {A}

lemma commutator_mem_commSpan (a b : A) : a * b - b * a ∈ commSpan A :=
  AddSubgroup.subset_closure ⟨a, b, rfl⟩

/-- An additive map is a **trace** if `τ (a * b) = τ (b * a)`. -/
def IsTrace {M : Type*} [AddCommGroup M] (τ : A →+ M) : Prop :=
  ∀ a b : A, τ (a * b) = τ (b * a)

variable {M : Type*} [AddCommGroup M]

/-- **Traces are exactly the additive maps that kill `[A, A]`.** -/
theorem isTrace_iff_commSpan_le_ker (τ : A →+ M) :
    IsTrace τ ↔ commSpan A ≤ τ.ker := by
  constructor
  · intro hτ
    refine (AddSubgroup.closure_le _).mpr ?_
    rintro x ⟨a, b, rfl⟩
    simp [AddMonoidHom.mem_ker, map_sub, hτ a b]
  · intro hle a b
    have h := hle (commutator_mem_commSpan a b)
    rw [AddMonoidHom.mem_ker, map_sub, sub_eq_zero] at h
    exact h

/-- A trace vanishes on the commutator span. -/
theorem IsTrace.map_commSpan {τ : A →+ M} (hτ : IsTrace τ) {c : A}
    (hc : c ∈ commSpan A) : τ c = 0 :=
  (isTrace_iff_commSpan_le_ker τ).mp hτ hc

/-- The map induced by a trace on the cocentre `A ⧸ [A, A]`. -/
def IsTrace.liftCocentre {τ : A →+ M} (hτ : IsTrace τ) : Cocentre A →+ M :=
  QuotientAddGroup.lift (commSpan A) τ fun _ hc => hτ.map_commSpan hc

/-- **Every trace factors through the cocentre.** -/
@[simp] theorem IsTrace.liftCocentre_mk {τ : A →+ M} (hτ : IsTrace τ) (x : A) :
    hτ.liftCocentre (QuotientAddGroup.mk x) = τ x := rfl

/-- The factorisation through the cocentre is unique. -/
theorem IsTrace.liftCocentre_unique {τ : A →+ M} (hτ : IsTrace τ)
    (σ : Cocentre A →+ M) (hσ : ∀ x : A, σ (QuotientAddGroup.mk x) = τ x) :
    σ = hτ.liftCocentre := by
  apply QuotientAddGroup.addMonoidHom_ext
  ext x
  simp [hσ x]

/-- Conversely, every additive map out of the cocentre is a trace. -/
theorem isTrace_comp_mk (σ : Cocentre A →+ M) :
    IsTrace (σ.comp (QuotientAddGroup.mk' (commSpan A))) := by
  intro a b
  have h : (QuotientAddGroup.mk' (commSpan A)) (a * b)
      = (QuotientAddGroup.mk' (commSpan A)) (b * a) := by
    rw [QuotientAddGroup.mk'_apply, QuotientAddGroup.mk'_apply, QuotientAddGroup.eq]
    rw [neg_add_eq_sub]
    exact commutator_mem_commSpan b a
  simp only [AddMonoidHom.comp_apply, h]

/-- Conjugation by a unit moves an element by a commutator:
`u x u⁻¹ - x = (u x) u⁻¹ - u⁻¹ (u x)`. -/
theorem conj_sub_mem_commSpan (u : Aˣ) (x : A) :
    (u : A) * x * ↑u⁻¹ - x ∈ commSpan A := by
  have h : (u : A) * x * ↑u⁻¹ - x = ((u : A) * x) * ↑u⁻¹ - ↑u⁻¹ * ((u : A) * x) := by
    rw [← mul_assoc (↑u⁻¹ : A), Units.inv_mul, one_mul]
  rw [h]
  exact commutator_mem_commSpan _ _

end Cocentre

section Readout

variable {ι S : Type*} {M : Type*} [AddCommGroup M]

/-- A **trace readout**: a family of additive readouts `τ i` and an arbitrary
function `F` of their values.  `F` need not be additive: a sum of `log |·|` of
trace values (the three-invariant Wedderburn functional) is one such readout
once the scalars are specialised. -/
def traceReadout (τ : ι → A →+ M) (F : (ι → M) → S) (x : A) : S :=
  F (fun i => τ i x)

/-- **Trace readouts ignore the commutator sector.** -/
theorem traceReadout_add_commSpan {τ : ι → A →+ M} (hτ : ∀ i, IsTrace (τ i))
    (F : (ι → M) → S) (x : A) {c : A} (hc : c ∈ commSpan A) :
    traceReadout τ F (x + c) = traceReadout τ F x := by
  unfold traceReadout
  congr 1
  funext i
  rw [map_add, (hτ i).map_commSpan hc, add_zero]

/-- Two elements with the same cocentre class have the same readout. -/
theorem traceReadout_eq_of_sub_mem {τ : ι → A →+ M} (hτ : ∀ i, IsTrace (τ i))
    (F : (ι → M) → S) {x y : A} (h : x - y ∈ commSpan A) :
    traceReadout τ F x = traceReadout τ F y := by
  have := traceReadout_add_commSpan hτ F y h
  rwa [add_sub_cancel] at this

/-- **Trace readouts are conjugation invariant.** -/
theorem traceReadout_conj {τ : ι → A →+ M} (hτ : ∀ i, IsTrace (τ i))
    (F : (ι → M) → S) (u : Aˣ) (x : A) :
    traceReadout τ F ((u : A) * x * ↑u⁻¹) = traceReadout τ F x :=
  traceReadout_eq_of_sub_mem hτ F (conj_sub_mem_commSpan u x)

end Readout

section Split

/-! ### Under a centre–cocentre splitting -/

variable (A) in
/-- A **centre–cocentre splitting** `A = Z(A) ⊕ [A, A]`, given by its central
projection `desc = π_Z`: it lands in the centre, it moves every element by a
commutator-span element, and it kills `[A, A]`.  (For a `K`-algebra with
`Z(A)` and `[A, A]` complementary, the projection along `[A, A]` is one; see
`QOU.MassCore.CentreCocentre.desc`.) -/
structure CentreCocentreSplit where
  /-- The central projection `π_Z`. -/
  desc : A →+ A
  /-- `π_Z x` is central. -/
  desc_mem_center : ∀ x : A, desc x ∈ Set.center A
  /-- `x - π_Z x ∈ [A, A]`. -/
  sub_desc_mem : ∀ x : A, x - desc x ∈ commSpan A
  /-- `π_Z` kills `[A, A]`. -/
  desc_commSpan : ∀ c : A, c ∈ commSpan A → desc c = 0

variable (h : CentreCocentreSplit A)

/-- The transient part `x - π_Z x`. -/
def CentreCocentreSplit.trans : A →+ A := AddMonoidHom.id A - h.desc

theorem CentreCocentreSplit.trans_apply (x : A) : h.trans x = x - h.desc x := rfl

theorem CentreCocentreSplit.decomp (x : A) : x = h.desc x + h.trans x := by
  rw [h.trans_apply, add_sub_cancel]

theorem CentreCocentreSplit.trans_mem_commSpan (x : A) : h.trans x ∈ commSpan A :=
  h.sub_desc_mem x

/-- **Uniqueness of the descended part**: in a decomposition `x = z + c` with
`c ∈ [A, A]` and `z` fixed by `π_Z`, the descended part of `x` is `z`. -/
theorem CentreCocentreSplit.desc_of_decomp {x z c : A}
    (hc : c ∈ commSpan A) (hx : x = z + c) (hdesc_z : h.desc z = z) :
    h.desc x = z := by
  rw [hx, map_add, hdesc_z, h.desc_commSpan c hc, add_zero]

/-- **Trace readouts descend**: they depend on `x` only through its central
part. -/
theorem traceReadout_descends {ι S M : Type*} [AddCommGroup M] {τ : ι → A →+ M}
    (hτ : ∀ i, IsTrace (τ i)) (F : (ι → M) → S) (x : A) :
    traceReadout τ F x = traceReadout τ F (h.desc x) := by
  conv_lhs => rw [h.decomp x]
  exact traceReadout_add_commSpan hτ F _ (h.trans_mem_commSpan x)

variable {M : Type*} [AddCommGroup M] (Φ : A →+ M)

/-- Descended binding `B^desc(x) = Φ (π_Z x)`. -/
def bindingDesc (x : A) : M := Φ (h.desc x)

/-- Transient binding `B^trans(x) = Φ (x - π_Z x)`. -/
def bindingTrans (x : A) : M := Φ (h.trans x)

/-- **The additive identity, derived**: for an additive binding functional,
`B = B^desc + B^trans` follows from additivity and the decomposition. -/
theorem binding_additive (x : A) : Φ x = bindingDesc h Φ x + bindingTrans h Φ x := by
  conv_lhs => rw [h.decomp x]
  rw [map_add]
  rfl

/-- **The transient sector is silent exactly for traces.** -/
theorem transient_vanishes_iff_isTrace :
    (∀ x : A, bindingTrans h Φ x = 0) ↔ IsTrace Φ := by
  constructor
  · intro hz a b
    have hc := commutator_mem_commSpan a b
    have e : h.trans (a * b - b * a) = a * b - b * a := by
      rw [h.trans_apply, h.desc_commSpan _ hc, sub_zero]
    have := hz (a * b - b * a)
    rw [bindingTrans, e, map_sub, sub_eq_zero] at this
    exact this
  · intro hΦ x
    exact hΦ.map_commSpan (h.trans_mem_commSpan x)

/-- For a trace, the binding is entirely descended. -/
theorem binding_eq_bindingDesc_of_isTrace (hΦ : IsTrace Φ) (x : A) :
    Φ x = bindingDesc h Φ x := by
  rw [binding_additive h Φ x, (transient_vanishes_iff_isTrace h Φ).mpr hΦ x, add_zero]

/-- A nonzero transient contribution forces a readout that is not a trace. -/
theorem not_isTrace_of_transient_ne_zero {x : A} (hx : bindingTrans h Φ x ≠ 0) :
    ¬ IsTrace Φ :=
  fun hΦ => hx ((transient_vanishes_iff_isTrace h Φ).mpr hΦ x)

end Split

/-! ### Non-vacuity

A splitting exists: in a commutative ring the centre is everything, `[A, A] = 0`
and `π_Z = id`.  (That the "not a trace" branch is inhabited is the elementary
fact that a matrix entry is not a trace; it is not restated here so that this
module stays free of coordinates.) -/

section NonVacuity

theorem commSpan_eq_bot_of_comm {C : Type*} [CommRing C] : commSpan C = ⊥ := by
  unfold commSpan
  rw [AddSubgroup.closure_eq_bot_iff]
  rintro _ ⟨a, b, rfl⟩
  rw [mul_comm, sub_self]
  rfl

/-- The identity splitting of a commutative ring. -/
def splitOfComm (C : Type*) [CommRing C] : CentreCocentreSplit C where
  desc := AddMonoidHom.id C
  desc_mem_center x := Set.mem_center_iff.mpr (Semigroup.mem_center_iff.mpr fun b => mul_comm b x)
  sub_desc_mem x := by simp
  desc_commSpan c hc := by
    rw [commSpan_eq_bot_of_comm, AddSubgroup.mem_bot] at hc
    simpa using hc

end NonVacuity

end QOU.MassTheory.DescentReadout
