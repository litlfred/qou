import QOU.MassTheory.MassDescentReadout
import QOU.MassTheory.AtomTraceFactorisation

set_option autoImplicit false

/-!
# Mass descent, step 2: the production readouts are trace readouts

Bean `qou-oq5r`, route (b) (owner card 2026-12-15, "Build the real
formalisation").  Step 1 (`QOU.MassTheory.DescentReadout`) proves, for any
ring, that every function of trace values ignores the commutator span `[A, A]`,
is conjugation invariant, and (under a centre–cocentre splitting) depends only
on the central part.  This file instantiates it on the objects the corpus
actually reads masses from:

* every Markov trace on a braid tower (`OcneanuTrace.MarkovTrace`, which is
  the structure carried by the Hecke colimit trace `ocneanuMarkovTraceAt` at
  any parameter `z`) is a trace (`isTrace_markov`);
* every ring homomorphism to a commutative ring is a trace
  (`isTrace_ringHom`), which covers the one-dimensional characters
  `ε^sym : σ ↦ q` and `ε^alt : σ ↦ -q⁻¹` of the blocks `(n)` and `(1^n)`;
* each crossing `g n` is a unit (`crossingUnit`).

Consequences, for **any** function `F` of the trace value (for example a
logarithm of an absolute value after specialising the scalars):

* `markovReadout_add_commSpan`, `markovReadout_crossing_conj`: the readout of an
  element is unchanged by adding a commutator-span element and by conjugating
  by any crossing;
* `markovReadout_descends`: under a centre–cocentre splitting the readout
  depends only on `π_Z x`;
* `atomReadout_cocentre`: for the production atom word `W_atom`, every element
  `x` in the cocentre class of `W_atom` has readout
  `F (∏_k (z + d_k) · P_p^Z · P_n^N)`, by `tr_atomWord`.

So the production binding, which is a function of `tr_z(W_atom)`, is a function
of the cocentre class of the atom word: its transient (commutator) sector is
silent.  No value of `q`, `z` or any measured quantity enters.
-/

namespace QOU.MassTheory.DescentReadout.Markov

open QOU.MassTheory.DescentReadout
open QOU.MathlibExt.OcneanuTrace
open QOU.Mass.AtomTraceFactorisation
open QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.BraidedBlockShiftTrace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The trace of a Markov trace, as an additive map. -/
def trAdd (S : MarkovTrace R A) : A →+ R := S.tr.toAddMonoidHom

@[simp] theorem trAdd_apply (S : MarkovTrace R A) (x : A) : trAdd S x = S.tr x := rfl

/-- **A Markov trace is a trace.** -/
theorem isTrace_markov (S : MarkovTrace R A) : IsTrace (trAdd S) :=
  fun a b => S.tr_mul_comm a b

/-- **A ring homomorphism to a commutative ring is a trace**: the
one-dimensional characters `ε^sym`, `ε^alt` are traces. -/
theorem isTrace_ringHom {B : Type*} [CommRing B] (φ : A →+* B) :
    IsTrace φ.toAddMonoidHom := by
  intro a b
  change φ (a * b) = φ (b * a)
  rw [map_mul, map_mul, mul_comm]

/-- The crossing `g n` as a unit, with inverse the negative crossing. -/
def crossingUnit (S : MarkovTrace R A) (n : ℕ) : Aˣ :=
  ⟨S.g n, S.ginv n, S.mul_ginv n, S.ginv_mul n⟩

variable {X : Type*}

/-- **Markov readouts ignore the commutator sector.** -/
theorem markovReadout_add_commSpan (S : MarkovTrace R A) (F : R → X) (x : A) {c : A}
    (hc : c ∈ commSpan A) : F (S.tr (x + c)) = F (S.tr x) := by
  have := traceReadout_add_commSpan (ι := Unit) (τ := fun _ => trAdd S)
    (fun _ => isTrace_markov S) (fun v => F (v ())) x hc
  simpa [traceReadout] using this

/-- **Markov readouts are invariant under conjugation by a crossing.** -/
theorem markovReadout_crossing_conj (S : MarkovTrace R A) (F : R → X) (n : ℕ) (x : A) :
    F (S.tr (S.g n * x * S.ginv n)) = F (S.tr x) := by
  have := traceReadout_conj (ι := Unit) (τ := fun _ => trAdd S)
    (fun _ => isTrace_markov S) (fun v => F (v ())) (crossingUnit S n) x
  simpa [traceReadout, crossingUnit] using this

/-- **Markov readouts descend** to the central part under a centre–cocentre
splitting. -/
theorem markovReadout_descends (S : MarkovTrace R A) (h : CentreCocentreSplit A)
    (F : R → X) (x : A) : F (S.tr x) = F (S.tr (h.desc x)) := by
  have := traceReadout_descends h (ι := Unit) (τ := fun _ => trAdd S)
    (fun _ => isTrace_markov S) (fun v => F (v ())) x
  simpa [traceReadout] using this

/-- **The production readout of an atom word is a cocentre invariant.**  Every
`x` in the cocentre class of the atom word `W_atom` (that is,
`x - W_atom ∈ [A, A]`) has readout `F (∏_k (z + d_k) · P_p^Z · P_n^N)`. -/
theorem atomReadout_cocentre (S : MarkovTrace R A) [BraidedTower S] (F : R → X)
    (isP : ℕ → Prop) [DecidablePred isP] (wp wn : List (ℕ × R × R))
    (hp : ∀ l ∈ wp, l.1 ≤ 1) (hn : ∀ l ∈ wn, l.1 ≤ 1) (d : ℕ → R) (n : ℕ) {x : A}
    (hx : x - atomWord S isP wp wn d n ∈ commSpan A) :
    F (S.tr x)
      = F ((∏ k ∈ Finset.range (n + 1), (S.z + d k))
          * S.tr (wordVal S 0 wp) ^ ((Finset.range (n + 2)).filter isP).card
          * S.tr (wordVal S 0 wn) ^ ((Finset.range (n + 2)).filter (fun k => ¬ isP k)).card) := by
  have e := markovReadout_add_commSpan S F (atomWord S isP wp wn d n) hx
  rw [add_sub_cancel] at e
  rw [e, tr_atomWord S isP wp wn hp hn d n]

end QOU.MassTheory.DescentReadout.Markov
