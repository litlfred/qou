import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import HeckeTemperleyLieb.MarkovTraceSymmetries

/-!
# QOU.BraidsAndKnots.PFromBraidMirror — the braid-mirror conjecture carrier

**Sibling-resolution carrier** for content block
[`conj:p-from-braid-mirror`](p-from-braid-mirror.md): *the braid-diagram mirror*.

**2026-12-07 (CP image).** Crossing reversal is read as parity again: the antiparticle is the
mirror word (`P`) with the dual weights (`C`) (owner rulings 2026-12-07). From 2026-12-05 to
2026-12-07 it was read as time reversal, not parity (Route A; owner tap "Reword the block only",
issue #11821). The declarations keep their names (`PFromBraidMirror`, the map argument `P`) and
their statements; only the reading of the map changes. The former `bar = P·C·T` factorisation
stays withdrawn.

**No instance is provided** — the honest open state for a conjecture (AGENTS.md §3b).

## 2026-09-05 — this carrier used to assert nothing

It read, in full:

```lean
class PFromBraidMirror where
  holds : Prop
```

A field typed `: Prop` has the *universe* of propositions as its type, so an instance
supplies a proposition rather than a proof of one: `⟨True⟩` discharges it, and every
`[PFromBraidMirror]`-conditional theorem was conditional on nothing.

**Prior work, credited.** The defect class is bean `qou-tsnp`'s — *"GAP: 12 conjecture
carriers axiomatised as `holds : Prop` assert nothing"* — which lists this carrier among
its twelve, with the corpus-wide census at
[`docs/audits/2026-08-23-free-prop-field-census.md`](../../../docs/audits/2026-08-23-free-prop-field-census.md)
(PR #5562) and a detector at
[`scripts/free-prop-field-audit.py`](../../../scripts/free-prop-field-audit.py). What is
new here is the **repair**, in that bean's prescribed shape. D9
(`IsospinFromCanonicalBowtie`, #6671) and D10 (`SpinFromSo3Fiber`, #6683) were closed the
same way; a fresh library-twin check was run first, per the D11 lesson (#6711), and came
back empty — so the content repair is the right move here, unlike for D11.

## What is encoded

The block is unusually well-specified, and all three of its structural claims are stated:

* **`P` is an involution** — `P² = id`, which the block asserts outright.
* **`P` negates the signed writhe** — `w(Pβ) = −w(β)`, the block's own restatement of
  `σᵢ^ε ↦ σᵢ^(−ε)`.
* **`P` holds `q` fixed** — this is the field that does the *disentangling* work. The
  block's whole point is that `P` is **not** the bar-involution: bar sends
  `σᵢ ↦ σᵢ⁻¹` **and** `q ↦ q⁻¹`, and is `P·C·T` composed, whereas `P` alone fixes `q`,
  fixes colour-sheet flavours, and fixes trace cyclicity. Without this field the carrier
  would not distinguish `P` from bar, which is the one thing the block is for.

The braid-word type `B`, the map `P`, the writhe `w`, and the `q`-datum are **caller
parameters**, per the rule recorded in
`QOU/AlgebraicSubstrate/ConditionalClasses.lean` after its own retraction — an `∃` over
a quantity the class itself chooses cannot be false, whereas a `∀` about a quantity the
caller supplies can be. So the class is refutable, and that is discharged below rather
than asserted.

## What is DERIVED rather than axiomatised

`p_fixed_point_writhe_zero`: a `P`-symmetric braid has zero writhe. If `P b = b` then
`w b = w (P b) = −w b`, so `2 · w b = 0` in `ℤ`, so `w b = 0`. This is a real consequence
of the two structural fields and is proved, not assumed — the block's structure paying
off rather than being restated.

## What is NOT encoded

**The `bar = P · C · T` decomposition.** The block gives it as a three-row table (P on
Hecke-generator chirality, C on colour-sheet flavour, T on Markov-trace cyclicity). Stating
it needs carriers for `C` and `T` as maps on the same type — `conj:c-from-color-flavor-swap`
and `conj:t-from-trace-cyclicity` — and a bar-involution acting on the same `B`. Composing
three conjectural maps whose own carriers are separate blocks would encode a claim about
all three, not about `P`. What is stated here is `P`'s own action; the composition is named
and left.

Per `qou-tsnp`'s guard — *"if a conjecture's claim cannot yet be stated against existing
types … say so and note what type must grow first"* — **what must grow first is a common
braid-word type carrying all three of `P`, `C`, `T` simultaneously**, so the composite
identity can be stated at all.

**Also not claimed:** that any particular `P` exists on the corpus's braid types. No
instance is provided; the carrier says what `P` must satisfy, not that something does.

## Base ring

Deliberately generic. The writhe is `ℤ`-valued and the `q`-datum is an arbitrary type
`Q` — no ordering, no `Real`, nothing archimedean is needed to say what `P` does, so per
§7c this stays over type variables rather than specialising.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/p-from-braid-mirror.ts
-/

namespace QOU.BraidsAndKnots

/-- **CONJECTURE (braid mirror).** The map `P` acts as the mirror reflection of the braid
diagram — `σᵢ^ε ↦ σᵢ^(−ε)` with `q` held fixed — negating the signed writhe. Under the
2026-12-07 rulings this mirror is parity, the word part of the antiparticle (from 2026-12-05 to
2026-12-07 it was read as time reversal).

`B` is a braid-word type, `P` the mirror map, `w` the signed writhe, and `qOf` the
`q`-datum that `P` must leave alone. All are supplied by the **caller**, so the class is
false for maps that do not behave this way (see `pFromBraidMirror_refutable`).

The `fixes_q` field is what separates this from the bar-involution: bar sends
`σᵢ ↦ σᵢ⁻¹` *and* `q ↦ q⁻¹`, while `P` alone fixes `q`.

**No instance is provided.** Downstream results consume this as
`[PFromBraidMirror P w qOf]` and are genuinely conditional on it.

-- Ref: [leitner2026] conj:p-from-braid-mirror -/
class PFromBraidMirror {B : Type*} {Q : Type*}
    (P : B → B) (w : B → ℤ) (qOf : B → Q) : Prop where
  /-- `P` is an involution: `P² = id`. -/
  involutive : ∀ b, P (P b) = b
  /-- `P` negates the signed writhe — the block's restatement of `σᵢ^ε ↦ σᵢ^(−ε)`. -/
  writhe_neg : ∀ b, w (P b) = - w b
  /-- `P` holds `q` fixed. This is what distinguishes `P` from the bar-involution, which
  also sends `q ↦ q⁻¹`; without it the carrier would not say what the block is for. -/
  fixes_q : ∀ b, qOf (P b) = qOf b

/-- **A `P`-symmetric braid has zero writhe** — derived from the two structural fields,
not assumed. If `P b = b` then `w b = w (P b) = - w b`, so `2 * w b = 0` in `ℤ`.

This is the block's structure paying off: it is a falsifiable consequence that follows
from `P` mirroring the diagram, and it is discharged here rather than restated as a
field. -/
theorem p_fixed_point_writhe_zero {B Q : Type*}
    (P : B → B) (w : B → ℤ) (qOf : B → Q) [h : PFromBraidMirror P w qOf]
    (b : B) (hb : P b = b) : w b = 0 := by
  have hneg := h.writhe_neg b
  rw [hb] at hneg
  linarith

/-- The class is **refutable**, which the previous `holds : Prop` carrier was not: the
identity map on `ℤ` fixes every writhe rather than negating it, so it satisfies
`involutive` and `fixes_q` and fails `writhe_neg` at `b = 1`.

Stated as a theorem because "the carrier asserts something" is exactly the property that
was missing, and it should be visible as discharged rather than claimed in prose. -/
theorem pFromBraidMirror_refutable :
    ¬ PFromBraidMirror (B := ℤ) (Q := Unit) id (fun n => n) (fun _ => ()) := by
  intro hc
  have h := hc.writhe_neg 1
  simp at h

/-! ## Unconditional Braid-Mirror Parity Action & Writhe Negation on Signed Braid Words -/

/-- Signed braid words on `n` strands: each crossing `(i, b)` pairs a generator index
    `i : Fin (n - 1)` with its crossing sign `b : Bool` (`true` = `σ_i`, `false` = `σ_i⁻¹`). -/
abbrev MirrorBraidWord (n : ℕ) := List (Fin (n - 1) × Bool)

/-- Crossing sign `+1` for positive `σ_i` (`true`) and `-1` for negative `σ_i⁻¹` (`false`). -/
def crossingSign (b : Bool) : ℤ :=
  if b then 1 else -1

@[simp]
theorem crossingSign_not (b : Bool) : crossingSign (!b) = -crossingSign b := by
  cases b <;> rfl

/-- Signed writhe `w(β) ∈ ℤ` of a braid word `β`. -/
def writhe {n : ℕ} : MirrorBraidWord n → ℤ
  | [] => 0
  | (_, b) :: rest => crossingSign b + writhe rest

@[simp]
theorem writhe_nil {n : ℕ} : writhe ([] : MirrorBraidWord n) = 0 := rfl

@[simp]
theorem writhe_cons {n : ℕ} (i : Fin (n - 1)) (b : Bool) (w : MirrorBraidWord n) :
    writhe ((i, b) :: w) = crossingSign b + writhe w := rfl

/-- Braid-diagram mirror reflection `P`: sends each crossing `σ_i^ε ↦ σ_i^{-ε}`
    without reversing crossing order. -/
def mirror {n : ℕ} (w : MirrorBraidWord n) : MirrorBraidWord n :=
  w.map (fun p => (p.1, !p.2))

@[simp]
theorem mirror_nil {n : ℕ} : mirror ([] : MirrorBraidWord n) = [] := rfl

@[simp]
theorem mirror_cons {n : ℕ} (i : Fin (n - 1)) (b : Bool) (w : MirrorBraidWord n) :
    mirror ((i, b) :: w) = (i, !b) :: mirror w := rfl

/-- `mirror` is a braid-word monoid homomorphism (`mirror (u ++ v) = mirror u ++ mirror v`). -/
theorem mirror_append {n : ℕ} (u v : MirrorBraidWord n) :
    mirror (u ++ v) = mirror u ++ mirror v :=
  List.map_append

/-- **`mirror` is an involution** (`P² = id`) for every `n : ℕ`. -/
@[simp]
theorem mirror_involutive {n : ℕ} (w : MirrorBraidWord n) :
    mirror (mirror w) = w := by
  induction w with
  | nil => rfl
  | cons hd tl ih =>
    obtain ⟨i, b⟩ := hd
    simp [mirror_cons, Bool.not_not, ih]

/-- `writhe` is additive under braid concatenation. -/
theorem writhe_append {n : ℕ} (u v : MirrorBraidWord n) :
    writhe (u ++ v) = writhe u + writhe v := by
  induction u with
  | nil => simp
  | cons hd tl ih =>
    obtain ⟨i, b⟩ := hd
    simp [ih]
    linarith

/-- **Unconditional braid-mirror writhe negation:** `writhe (mirror w) = - writhe w`
    for every `n`-strand signed braid word `w`. -/
@[simp]
theorem writhe_mirror {n : ℕ} (w : MirrorBraidWord n) :
    writhe (mirror w) = -writhe w := by
  induction w with
  | nil => simp
  | cons hd tl ih =>
    obtain ⟨i, b⟩ := hd
    simp [mirror_cons, writhe_cons, crossingSign_not, ih]
    linarith

/-- Concrete unconditional satisfaction of `PFromBraidMirror` on `(MirrorBraidWord n × Q)`
    with `P (w, q) = (mirror w, q)` holding the `q`-datum fixed while negating writhe. -/
theorem pFromBraidMirror_mirrorWord {n : ℕ} {Q : Type*} :
    PFromBraidMirror (B := MirrorBraidWord n × Q) (Q := Q)
      (fun b => (mirror b.1, b.2)) (fun b => writhe b.1) Prod.snd where
  involutive b := Prod.ext (mirror_involutive b.1) rfl
  writhe_neg b := writhe_mirror b.1
  fixes_q _ := rfl

/-! ## The conjecture on the corpus objects (owner card 2026-12-14)

The class above quantifies over a caller's braid type, map and writhe, so it never says which
map is meant. Here the claim is stated on the corpus objects themselves: the signed braid words
`List (Fin N × Bool)`, their evaluation `evalWord (stdα a) stdβ s` in any algebra carrying a
Hecke family `sᵢ² = a·sᵢ + 1` (`a = q − q⁻¹`), the mirror `MarkovTraceSymmetries.mirror`
(`σᵢ^ε ↦ σᵢ^(−ε)`) and a normalised Markov trace `t`. With `q` held fixed, *the mirror is a
symmetry of the trace* is the Hecke-level reading of the block.

`PFromBraidMirrorStatement` is that reading as a typed `Prop`. It is **refuted** for `a ≠ 0`
(`pFromBraidMirrorStatement_refuted`, from `MarkovTraceSymmetries.mirror_not_trace_preserving`,
witness the one-letter braid `σ₀`), and it **holds** at `a = 0`
(`pFromBraidMirrorStatement_at_zero`), where `σᵢ⁻¹` and `σᵢ` evaluate alike. So the statement
is neither `True` nor `False` as a predicate of the Hecke parameter: that is its non-vacuity
witness. The identification of the mirror with physical parity is not a statement about these
objects and is not encoded. The block's kind and prose are unchanged.

-- Ref: [leitner2026] conj:p-from-braid-mirror -/

section OnCorpus

open QOU.IwahoriHecke.MarkovTraceSymmetries QOU.IwahoriHecke.JonesNormalForm

variable {R : Type*} [CommRing R] {N : ℕ} {A : Type*} [Ring A] [Algebra R A]

/-- **`conj:p-from-braid-mirror` on the corpus objects.** The mirror of signed braid words
preserves the Markov trace `t`, with the Hecke parameter `a` held fixed. -/
def PFromBraidMirrorStatement (a : R) (s : ℕ → A) (t : A →ₗ[R] R) : Prop :=
  ∀ w : List (Fin N × Bool),
    t (evalWord (stdα a) stdβ s (_root_.QOU.IwahoriHecke.MarkovTraceSymmetries.mirror w)) =
      t (evalWord (stdα a) stdβ s w)

/-- **Refuted for `a ≠ 0`.** For every normalised Markov trace with `N ≥ 1` strands the mirror
moves the trace of `σ₀` from `z` to `z − a`. -/
theorem pFromBraidMirrorStatement_refuted {a z : R} {s : ℕ → A} (t : A →ₗ[R] R)
    (ht1 : t 1 = 1) (hN : 0 < N)
    (hmark : ∀ k, k < N → ∀ x ∈ Algebra.adjoin R (s '' Set.Iio k), t (x * s k) = z * t x)
    (ha : a ≠ 0) : ¬ PFromBraidMirrorStatement (N := N) a s t := by
  unfold PFromBraidMirrorStatement
  exact mirror_not_trace_preserving z t ht1 hN hmark ha

/-- At `a = 0` a letter and its mirror evaluate to the same element. -/
theorem letter_mirror_zero (s : ℕ → A) (p : Fin N × Bool) :
    letter (stdα (0 : R)) stdβ s (p.1, !p.2) = letter (stdα (0 : R)) stdβ s p := by
  cases p with
  | mk i e => cases e <;> simp [letter, stdα, stdβ]

/-- **Holds at `a = 0`** (the non-vacuity witness on the other side): with `σᵢ⁻¹ = σᵢ` the
mirror does not change the evaluated word, so any trace is preserved. -/
theorem pFromBraidMirrorStatement_at_zero (s : ℕ → A) (t : A →ₗ[R] R) :
    PFromBraidMirrorStatement (N := N) (0 : R) s t := by
  unfold PFromBraidMirrorStatement
  intro w
  congr 1
  induction w with
  | nil => rfl
  | cons p w ih =>
    simp only [_root_.QOU.IwahoriHecke.MarkovTraceSymmetries.mirror, List.map_cons, evalWord_cons] at ih ⊢
    rw [letter_mirror_zero, ih]

/-- The mirror on signed words is an involution. -/
theorem corpus_mirror_involutive (w : List (Fin N × Bool)) :
    _root_.QOU.IwahoriHecke.MarkovTraceSymmetries.mirror
      (_root_.QOU.IwahoriHecke.MarkovTraceSymmetries.mirror w) = w := by
  induction w with
  | nil => rfl
  | cons p w ih =>
    simp only [_root_.QOU.IwahoriHecke.MarkovTraceSymmetries.mirror, List.map_map,
      List.map_cons] at ih ⊢
    simp [ih]

/-- **`prop:p-from-braid-mirror`, the mirror law (package).** On signed braid words with
`N ≥ 1` strands and Hecke quadratic `sᵢ² = a·sᵢ + 1`:
1. the mirror is an involution;
2. it negates the writhe;
3. for `a ≠ 0` it does not preserve the Markov trace at fixed `a`;
4. writhe-normalised, it carries the Markov trace with data `(a, z)` and normaliser `μ` to any
   normalised Markov trace with data `(−a, z − a)` and normaliser `μ⁻¹`
   (with `a = q − q⁻¹`: `q ↦ q⁻¹`, `μ ↦ μ⁻¹`). -/
theorem p_from_braid_mirror_package {a z : R} {s : ℕ → A} (hs : HeckeFamily N a 1 s)
    (t : A →ₗ[R] R) (ht1 : t 1 = 1) (hcyc : ∀ x y : A, t (x * y) = t (y * x))
    (hmark : ∀ k, k < N → ∀ x ∈ Algebra.adjoin R (s '' Set.Iio k), t (x * s k) = z * t x)
    (hN : 0 < N) (ha : a ≠ 0)
    {B : Type*} [Ring B] [Algebra R B] {s' : ℕ → B} (hs' : HeckeFamily N (-a) 1 s')
    (t' : B →ₗ[R] R) (ht1' : t' 1 = 1) (hcyc' : ∀ x y : B, t' (x * y) = t' (y * x))
    (hmark' : ∀ k, k < N → ∀ x ∈ Algebra.adjoin R (s' '' Set.Iio k),
      t' (x * s' k) = (z - a) * t' x)
    (μ : Rˣ) :
    (∀ w : List (Fin N × Bool), _root_.QOU.IwahoriHecke.MarkovTraceSymmetries.mirror
        (_root_.QOU.IwahoriHecke.MarkovTraceSymmetries.mirror w) = w) ∧
    (∀ w : List (Fin N × Bool), _root_.QOU.IwahoriHecke.MarkovTraceSymmetries.writhe
        (_root_.QOU.IwahoriHecke.MarkovTraceSymmetries.mirror w) =
          -_root_.QOU.IwahoriHecke.MarkovTraceSymmetries.writhe w) ∧
    ¬ PFromBraidMirrorStatement (N := N) a s t ∧
    (∀ w : List (Fin N × Bool),
      ((μ ^ _root_.QOU.IwahoriHecke.MarkovTraceSymmetries.writhe
          (_root_.QOU.IwahoriHecke.MarkovTraceSymmetries.mirror w) : Rˣ) : R) *
        t (evalWord (stdα a) stdβ s (_root_.QOU.IwahoriHecke.MarkovTraceSymmetries.mirror w))
      = ((μ⁻¹ ^ _root_.QOU.IwahoriHecke.MarkovTraceSymmetries.writhe w : Rˣ) : R) *
        t' (evalWord (stdα (-a)) stdβ s' w)) :=
  ⟨corpus_mirror_involutive,
   _root_.QOU.IwahoriHecke.MarkovTraceSymmetries.writhe_mirror,
   pFromBraidMirrorStatement_refuted t ht1 hN hmark ha,
   fun w => normalised_mirror_law hs z t ht1 hcyc hmark hs' t' ht1' hcyc' hmark' μ w⟩

end OnCorpus

end QOU.BraidsAndKnots
