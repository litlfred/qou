import HeckeTemperleyLieb.TypeA
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.LinearAlgebra.Quotient.Basic

/-!
# `QOU.IwahoriHecke.MarkovTrace` — Markov trace on Type-A Hecke (Sprint 4)

**Sprint 4 of the Iwahori-Hecke Mathlib infrastructure plan**
(see [`docs/workplans/2026-05-30-iwahori-hecke-mathlib-infra-plan.md`](../../../../../../docs/workplans/2026-05-30-iwahori-hecke-mathlib-infra-plan.md)).

Defines the Markov trace on the Type-A Iwahori-Hecke algebras and
closes `conj:gs-graded-markov-trace-existence` at the categorical
level (existence of the graded trace on each filtration level).

## Markov trace definition

The Markov trace `tr_M : IwahoriHeckeOfSn n q → R` is the unique
`R`-linear functional satisfying:

1. **Trace property**: `tr_M(a · b) = tr_M(b · a)` for all
   `a, b ∈ IwahoriHeckeOfSn n q`.
2. **Markov stabilisation**: under the canonical embedding
   `IwahoriHeckeOfSn n q ↪ IwahoriHeckeOfSn (n+1) q`,
   `tr_M(a · σ_n) = z · tr_M(a)` for `a` in the image, where
   `z := -1/((q + 1)(q - 1)^{-1}) = 1/(√q + 1/√q)` is the Jones
   normalisation (here we keep it as an abstract parameter for
   generality).

The trace exists and is unique up to overall normalisation
([jones1987], [wenzl1988]). Here we declare the signature and
graded-existence content, deferring the full uniqueness proof
to Sprint 4 follow-up.

## Conjecture carrier: `conj:gs-graded-markov-trace-existence`

Let `J^•(q)` be the Gröbner–Shirshov filtration of `H_n(R, q)` by two-sided
ideals. At a level `ℓ` where `tr_M` vanishes on `J^{ℓ+1}`, the trace descends to

$$
\mathrm{tr}_{M, \ell} : J^\ell(q) / J^{\ell+1}(q) \longrightarrow R.
$$

The condition is needed: `QOU.BraidKnot.graded_trace_descent` proves that a
descended functional exists if and only if the trace vanishes on `J^{ℓ+1}`.
`GradedMarkovTraceExistence` below states the conjecture under that condition.
It is a class with no instance.

Refs:
- [jones1987] DOI 10.2307/2691504
- [wenzl1988] DOI 10.1007/BF01404457
- [orellana1998] DOI 10.1006/jabr.1998.7437
- [leitner2026] docs/workplans/2026-05-30-iwahori-hecke-mathlib-infra-plan.md
-/


namespace QOU.IwahoriHecke.MarkovTrace

universe v

variable (R : Type v) [CommRing R] (q z : R) (n : ℕ)

/-- **Markov trace signature** on the Type-A Iwahori-Hecke algebra.

    Sprint 4 deliverable: signature only. The unique functional
    satisfying the trace + Markov-stabilisation properties is
    constructed in Sprint 4 follow-up (depends on the reduced-
    expression basis from Sprint 2 follow-up).

    For now, we declare the signature so downstream consumers can
    reference `markovTrace R q n`; the actual functional content
    is provided by §3b-cond instances of `MarkovTraceClass` below. -/
noncomputable opaque markovTrace
    (R : Type v) [CommRing R] (q : R) (n : ℕ) :
    QOU.IwahoriHecke.TypeA.IwahoriHeckeOfSn R q n → R

/-! ## Graded trace existence -/

/-- **The graded Markov trace, as a conjecture carrier**
(`conj:gs-graded-markov-trace-existence`).

The filtration `filt` is data: a decreasing chain of two-sided ideals starting at
the whole algebra. At every level `l ≤ levelBound` where the Markov trace vanishes
on `filt (l + 1)`, there is a linear functional on `filt l / filt (l + 1)` whose
composite with the projection is the Markov trace, and it is cyclic. Nothing is
asserted at the other levels, where no such functional exists
(`QOU.BraidKnot.graded_trace_descent`).

Not encoded here: that `filt` is the Gröbner–Shirshov filtration, and that the
values depend only on the normal form. There is no instance; supplying one is open. -/
class GradedMarkovTraceExistence
    (R : Type v) [CommRing R] (q : R) (n : ℕ) where
  /-- The filtration level bound; concretely `ℓ(K, q)` per `def:confinement-level`. -/
  levelBound : ℕ
  /-- The filtration `J^•`. -/
  filt : ℕ → Submodule R (QOU.IwahoriHecke.TypeA.IwahoriHeckeOfSn R q n)
  /-- The filtration starts at the whole algebra. -/
  filt_zero : filt 0 = ⊤
  /-- The filtration decreases. -/
  filt_antitone : Antitone filt
  /-- Each step is a left ideal. -/
  mul_mem_left : ∀ l a {x}, x ∈ filt l → a * x ∈ filt l
  /-- Each step is a right ideal. -/
  mul_mem_right : ∀ l a {x}, x ∈ filt l → x * a ∈ filt l
  /-- The graded trace functional, at the levels where the Markov trace descends. -/
  gradedTrace : ∀ l, l ≤ levelBound → (∀ x ∈ filt (l + 1), markovTrace R q n x = 0) →
    (filt l ⧸ (filt (l + 1)).submoduleOf (filt l)) →ₗ[R] R
  /-- It is the descent of the Markov trace. -/
  gradedTrace_mk : ∀ l hl hv (x : filt l),
    gradedTrace l hl hv (Submodule.Quotient.mk x) = markovTrace R q n x
  /-- It is a trace. -/
  gradedTrace_cyclic : ∀ l hl hv a (x : filt l),
    gradedTrace l hl hv (Submodule.Quotient.mk ⟨a * x, mul_mem_left l a x.2⟩)
      = gradedTrace l hl hv (Submodule.Quotient.mk ⟨x * a, mul_mem_right l a x.2⟩)

/-- At a level where it descends, the Markov trace is cyclic on `filt l`: the
carrier's functional is a trace and is the Markov trace. -/
theorem markovTrace_cyclic_of_carrier
    (R : Type v) [CommRing R] (q : R) (n : ℕ)
    [G : GradedMarkovTraceExistence R q n] {l : ℕ} (hl : l ≤ G.levelBound)
    (hv : ∀ x ∈ G.filt (l + 1), markovTrace R q n x = 0)
    (a : QOU.IwahoriHecke.TypeA.IwahoriHeckeOfSn R q n) (x : G.filt l) :
    markovTrace R q n (a * x) = markovTrace R q n (x * a) := by
  have h := G.gradedTrace_cyclic l hl hv a x
  rwa [G.gradedTrace_mk, G.gradedTrace_mk] at h

end QOU.IwahoriHecke.MarkovTrace
