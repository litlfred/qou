---
# qou-k5jt
$schema: bean/1.0.0
title: 'Bridge the opaque markovTrace to the concrete one: make the Hecke interface axioms provable'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-26T03:35:23Z
updated_at: 2026-12-15T12:45:07Z
parent: qou-rtxm
---

MarkovTrace_cyclic: my characterization was wrong on all three counts.

Claimed: 'the genuine remaining axiom, blocked on heckeMul being opaque, a formalization project rather than a cleanup.'

Measured:
  * NOT blocked in any load-bearing sense -- ZERO consumers corpus-wide.
  * NOT a formalization project -- cyclicity is already PROVED concretely
    (MathlibExt.character_append_comm) and proved conditionally over a generic
    algebra (Machinery/MarkovInductiveCyclicity, 0 sorry/0 axiom).
  * It WAS a cleanup, which is the opposite of what I said.

Removed the axiom (kept opaque heckeMul, which is a datum not an axiom, and is needed by markov_axioms_vacuous_of_weight_zero). Surface 22 -> 21 library, 198 -> 197 corpus.

Measurement note: my first 'zero consumers' grep excluded the declaring files and so hid an in-file consumer -- my own degeneracy lemma. The build caught it. Filter-hides-the-answer, again.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-26 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## 2026-11-16 — Concrete Wedderburn Character Bridge for Hecke Trace Axioms (PR #8157)
- Formalized `TwoBlockWedderburnTrace`, `concrete_wedderburn_trace_add`, `concrete_wedderburn_trace_cyclic`, `concrete_wedderburn_trace_one`, and the explicit `H₂(q)` 2-block witness `h2_concrete_trace_nonvacuity` in `folio/quantum-observable-universe/lean/QOU/Foundations/FrobeniusHopfMarkovBridge.lean` (wired into `QOU.lean`, 0 `sorry`, 0 `axiom`, generic `CommRingOps R` per §7c).
- PR: https://github.com/litlfred/qou/pull/8157 (commit `16f8c01498462170d1ad98f5b5426233d3feea7d`). Status kept `in-progress`.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed. `heckeMul` is still opaque (HeckeTemperleyLieb/Common.lean:120-121 says so).

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.

## 2026-12-22 claimed by "Build knot-theory Lean layer"
Re-measured on main 63191e01e9c: the two interface axioms are gone, `heckeMul`, `heckeStab`, `markovTraceWeight` remain opaque data. Plan: a concrete model of the `HeckeElement` interface at any real (q, qi unit, z), from `basisTwOfField` (T_w basis, any ring) and the Ocneanu trace (#17203), with cyclicity and the Markov property proved and the trace non-zero. Replacing the opaques themselves is an owner card.
- 2026-12-22: built on branch claude/project-thread-c0sy35-k5jt (04fe554c52): `HeckeTemperleyLieb/HeckeElementModel.lean`. `iwahoriEquiv : Hecke K q qi m ≃ₐ IwahoriHecke K (q·qi⁻¹) m`, `heckeBasis` (T_w basis, any ring), `modelMul`/`modelStab`/`modelWeight` on HeckeElement (m+1), `model_interface` (cyclic, Markov, weight ≠ 0). Axioms [propext, Classical.choice, Quot.sound]; KG PASS; strangler clean (14). PR waits on the owner card in thread "Build knot-theory Lean layer". Close when merged; replacing the opaques is a separate owner decision.
- 2026-12-22 closed: on main e924f18331 via #17422, `HeckeElementModel.model_interface`. The opaque data themselves are untouched; replacing them is a separate owner decision.
