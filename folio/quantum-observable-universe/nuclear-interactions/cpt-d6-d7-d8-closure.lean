import Mathlib.Algebra.Ring.Defs
import Mathlib.Logic.Function.Basic
import HeckeTemperleyLieb.MarkovTraceSymmetries

/-!
# `conj:cpt-d6-d7-d8-closure` — CPT closure compound conjecture

Parent conjecture for the discrete-symmetry trio: charge
conjugation, parity, and time reversal.
Each component (`conj:c-from-color-flavor-swap`,
`conj:p-from-braid-mirror`, `conj:t-from-trace-cyclicity`) names
a QOU-canonical realisation of one symmetry; the **joint**
statement is that they compose to give CPT preservation of the
Markov trace.

Axiomatised as a Lean class with no instance.  Downstream blocks that need
CPT-closure as a hypothesis take `[CPTClosure R B tr cpt]`.

## 2026-08-31 — the trace and the CPT action are PARAMETERS now

The class used to carry `ClosedBraid`, `markovTrace` and `cptComposite` as
**fields** alongside the conjecture, and the module docstring described it as
*"a Lean class with no instance"*.  That was false: `ClosedBraid := Unit`,
`markovTrace := fun _ => 0`, `cptComposite := id` inhabits it, so a
`[CPTClosure R]` binder assumed nothing about anything the caller brought.
An open conjecture is honestly represented by a **content-bearing class with
no instance** (AGENTS.md §3b-tax); a class whose own instance supplies the
objects the claim is about is not that.  `cpt_closure` then returned the
conjecture field directly — §3b-cond item 5 (bean `qou-z9ws`).

`ClosedBraid`, the trace and the composite are now class **parameters**, so
`[CPTClosure R B tr cpt]` constrains `tr` and `cpt` as the caller supplied
them.  No instance is provided; the class is still the conjecture.

**And one implication is now derived rather than asserted.**  The `.md` says
*"The three components are not logically independent; they collectively
constitute the conjecture"* — and the direction that matters is provable:
if each of `C`, `P`, `T` preserves the Markov trace, so does the composite
(`cptClosure_of_components`).  So the conjecture reduces to its three
component conjectures, which is what the `.md` claims and what the previous
encoding merely restated.

**What is still open**, stated rather than implied: that the three *named*
realisations — the colour-sheet flavour swap, the braid-diagram mirror, and
Markov-trace word reversal — each preserve `tr_M`.  Those are the three
component conjectures and none is proved here.

**Base ring (AGENTS.md §7c).** The Markov trace is the Jones invariant,
whose home is the Laurent ring $\mathbb{Z}[q, q^{-1}]$ — not the
archimedean completion.  The trace codomain is therefore a generic
`(R : Type*) [CommRing R]`, and the file never mentions `ℝ`.  An
archimedean evaluation of the invariant at the substrate $q_0$ is the
instantiation `R := ℝ`, which belongs on the observation side of the
substrate→archimedean wall.

`CommRing` is documentation of the invariant's actual home rather than
a proof obligation: the closure statement below is an equation between
two trace *values*, so it would type-check over a bare `Type`.  The
component conjectures (`conj:c-from-color-flavor-swap`,
`conj:p-from-braid-mirror`, `conj:t-from-trace-cyclicity`) do use the
ring structure — the bar involution $q \mapsto q^{-1}$ and the skein
relation — so weakening past `CommRing` would misname the object.
-/

namespace QOU.ParticleInteractions

/-- **A symmetry action preserves the Markov trace**:
`tr_M(f β) = tr_M(β)` for every closed-braid representative `β`.

Stated over a caller-supplied trace `tr` and action `f`.  This is the shape
each of `C`, `P`, `T` is conjectured to have, and the shape their composite
is conjectured to inherit. -/
-- Ref: [jones1987] V. Jones, Hecke algebra representations of braid groups
def PreservesMarkovTrace {B R : Type*} (tr : B → R) (f : B → B) : Prop :=
  ∀ b : B, tr (f b) = tr b

/-- **The claim of `conj:cpt-d6-d7-d8-closure`**: the composite `C · P · T`
preserves the Markov trace.

Named over caller-supplied data, **not asserted** — this is the conjecture.
The class below is its hypothesis-carrying form. -/
-- Ref: [leitner2026] conj:cpt-d6-d7-d8-closure
-- Ref: [wigner1937], [jones1987], [kassel1995]
def cpt_closure {B R : Type*} (markovTrace : B → R) (cptComposite : B → B) :
    Prop :=
  PreservesMarkovTrace markovTrace cptComposite

/-- The CPT-closure compound conjecture, as a class over the objects it is
about.

`B` is the closed-braid representative space, `markovTrace : B → R` the Jones
invariant valued in the generic coefficient ring `R` — canonically
$\mathbb{Z}[q, q^{-1}]$, never `ℝ` — and `cptComposite` the joint `C · P · T`
action.  All three are **parameters**, so a `[CPTClosure R B tr cpt]` binder
is a hypothesis about the caller's trace and action.

No instance is supplied; the class *is* the conjecture. -/
-- Ref: [leitner2026] prop:cpt-orbit-closure-density (substrate-side density)
-- Ref: [leitner2026] def:bar-involution (categorical CPT building block)
-- Ref: [wigner1937], [jones1987], [kassel1995]
class CPTClosure (R : Type*) [CommRing R] (B : Type*)
    (markovTrace : B → R) (cptComposite : B → B) : Prop where
  /-- **The conjecture itself** (joint closure of the three symmetries): the
      CPT composite preserves the Markov trace on every closed braid. -/
  cpt_trace_preserved : cpt_closure markovTrace cptComposite

/-- **CPT closure follows from its three components.**

If each of charge conjugation, parity and time reversal preserves the Markov
trace, then so does `C ∘ P ∘ T`.  This is the reduction the `.md` asserts
when it says the three components *"collectively constitute the
conjecture"*, and it is derived rather than assumed.

What remains open is each component hypothesis — that the colour-sheet
flavour swap, the braid-diagram mirror and Markov-trace word reversal are the
right realisations and are individually trace-preserving. -/
-- Ref: [leitner2026] conj:c-from-color-flavor-swap
-- Ref: [leitner2026] conj:p-from-braid-mirror
-- Ref: [leitner2026] conj:t-from-trace-cyclicity
theorem cptClosure_of_components {B R : Type*} (tr : B → R) (C P T : B → B)
    (hC : PreservesMarkovTrace tr C)
    (hP : PreservesMarkovTrace tr P)
    (hT : PreservesMarkovTrace tr T) :
    cpt_closure tr (C ∘ P ∘ T) := by
  intro b
  show tr (C (P (T b))) = tr b
  rw [hC (P (T b)), hP (T b), hT b]

/-! ## The conjecture on the corpus objects (owner card 2026-12-14)

`CPTClosure` is a class over a caller's `B`, trace and composite. On the corpus objects the
claim reads: `B` is the signed braid words `List (Fin N × Bool)`, the trace is a normalised
Markov trace `t` of their evaluation `evalWord (stdα a) stdβ s` in an algebra carrying a Hecke
family `sᵢ² = a·sᵢ + 1` (`a = q − q⁻¹`, held fixed), and the composite is
`MarkovTraceSymmetries.cpt` (`C` has no action on Hecke generators, so `C·P·T` on a word is
the mirror of its reversal).

`CPTClosureStatement` is that typed `Prop`. It is **refuted** for `a ≠ 0`
(`cptClosureStatement_refuted`, from `cpt_not_trace_preserving`, witness `σ₀`) and **holds**
at `a = 0` (`cptClosureStatement_at_zero`, from `markov_reverse`), so it is not vacuous in
either direction. The parameter-moving form (`q ↦ q⁻¹`, `z ↦ z − a`) is
`MarkovTraceSymmetries.qcpt_law`, which is proved; it is not this statement. The block's kind
and prose are unchanged.

-- Ref: [leitner2026] conj:cpt-d6-d7-d8-closure -/

section OnCorpus

open QOU.IwahoriHecke.MarkovTraceSymmetries QOU.IwahoriHecke.JonesNormalForm

variable {R : Type*} [CommRing R] {N : ℕ} {A : Type*} [Ring A] [Algebra R A]

/-- **`conj:cpt-d6-d7-d8-closure` on the corpus objects**: `C·P·T` on signed braid words
preserves the Markov trace `t`, with the Hecke parameter `a` held fixed. -/
def CPTClosureStatement (a : R) (s : ℕ → A) (t : A →ₗ[R] R) : Prop :=
  CPTClosure R (List (Fin N × Bool)) (fun w => t (evalWord (stdα a) stdβ s w))
    _root_.QOU.IwahoriHecke.MarkovTraceSymmetries.cpt

/-- **Refuted for `a ≠ 0`**: the trace of `σ₀` moves from `z` to `z − a`. -/
theorem cptClosureStatement_refuted {a z : R} {s : ℕ → A} (t : A →ₗ[R] R)
    (ht1 : t 1 = 1) (hN : 0 < N)
    (hmark : ∀ k, k < N → ∀ x ∈ Algebra.adjoin R (s '' Set.Iio k), t (x * s k) = z * t x)
    (ha : a ≠ 0) : ¬ CPTClosureStatement (N := N) a s t := by
  intro h
  exact cpt_not_trace_preserving z t ht1 hN hmark ha (fun w => h.cpt_trace_preserved w)

/-- **Holds at `a = 0`** for every normalised cyclic Markov trace on a Hecke family with
`sᵢ² = 1`: the mirror then fixes each evaluated letter, and reversal preserves the trace. -/
theorem cptClosureStatement_at_zero {s : ℕ → A} (hs : HeckeFamily N (0 : R) 1 s) (z : R)
    (t : A →ₗ[R] R) (ht1 : t 1 = 1) (hcyc : ∀ x y : A, t (x * y) = t (y * x))
    (hmark : ∀ k, k < N → ∀ x ∈ Algebra.adjoin R (s '' Set.Iio k), t (x * s k) = z * t x) :
    CPTClosureStatement (N := N) (0 : R) s t := by
  refine ⟨fun w => ?_⟩
  show t (evalWord (stdα 0) stdβ s
      (_root_.QOU.IwahoriHecke.MarkovTraceSymmetries.cpt w)) = t (evalWord (stdα 0) stdβ s w)
  have hmir : ∀ v : List (Fin N × Bool),
      evalWord (stdα (0 : R)) stdβ s (_root_.QOU.IwahoriHecke.MarkovTraceSymmetries.mirror v) =
        evalWord (stdα (0 : R)) stdβ s v := by
    intro v
    induction v with
    | nil => rfl
    | cons p v ih =>
      simp only [_root_.QOU.IwahoriHecke.MarkovTraceSymmetries.mirror, List.map_cons,
        evalWord_cons] at ih ⊢
      rw [ih]
      congr 1
      cases p with
      | mk i e => cases e <;> simp [letter, stdα, stdβ]
  rw [_root_.QOU.IwahoriHecke.MarkovTraceSymmetries.cpt, hmir]
  exact markov_reverse hs z t ht1 hcyc hmark _ _ w

end OnCorpus

end QOU.ParticleInteractions
