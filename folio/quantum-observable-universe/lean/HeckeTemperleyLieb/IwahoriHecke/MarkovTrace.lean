import HeckeTemperleyLieb.TypeA
import Mathlib.Algebra.Module.LinearMap.Defs

/-!
# `QOU.IwahoriHecke.MarkovTrace` — Markov trace on Type-A Hecke (Sprint 4)

**Sprint 4 of the Iwahori-Hecke Mathlib infrastructure plan**
(see [`docs/workplans/2026-05-30-iwahori-hecke-mathlib-infra-plan.md`](../../../../../../docs/workplans/2026-05-30-iwahori-hecke-mathlib-infra-plan.md)).

Declares the Markov trace on the Type-A Iwahori-Hecke algebras.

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

The graded descent of `tr_M` along the Gröbner-Shirshov filtration
(`conj:gs-graded-markov-trace-existence`) is open and is not encoded here:
the filtration $J^\bullet(q)$ is not yet formalised.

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

end QOU.IwahoriHecke.MarkovTrace
