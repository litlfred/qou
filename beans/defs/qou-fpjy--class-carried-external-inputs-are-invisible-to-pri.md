---
# qou-fpjy
$schema: bean/1.0.0
title: 'Class-carried external inputs are invisible to #print axioms and the vacuity audit'
status: completed
type: task
priority: normal
tags:
    - lean
    - audit
    - honesty
    - reorg-2026-10-04
created_at: 2026-08-16T12:55:03Z
updated_at: 2026-12-24T11:41:00Z
parent: qou-6qbv
---

## What PR #5230 surfaced

#5230 axiomatised Wenzl (1988) as a Lean class,
`QOU.QBeta.WenzlWeight.IsOcneanuWeightSystem`, threaded as an `[Instance]`
hypothesis into the statements that depend on it (AGENTS.md §3b-cond).

Then `#print axioms` was run on all 20 declarations in the file. **Every one
returned the same three axioms:**

```
'…schurPrincipal_eq_zero_iff'                 [propext, Classical.choice, Quot.sound]   -- unconditional
'…ocneanuWeight_eq_zero_iff_of_wenzl'         [propext, Classical.choice, Quot.sound]   -- conditional on Wenzl
'…conventionD_ocneanuWeight_eq_zero_iff_of_wenzl' [propext, Classical.choice, Quot.sound] -- conditional on Wenzl
```

The conditional and the unconditional declarations are **indistinguishable** in
the axiom report. That is correct behaviour — a class hypothesis is a binder,
not an axiom, so nothing is being hidden from the kernel — but it means the
repo's axiom-facing tooling cannot see this class of dependency at all.

## Why this matters here specifically

The repo leans on `#print axioms` as the honesty gate. AGENTS.md §Phase-4
verification gate requires *"`#print axioms` on the new declarations showing no
`sorryAx`"* — which these pass, truthfully, while still depending on an
unformalised published theorem. `lean-vacuity-axiom-audit.ts` likewise keys on
`sorry` / `axiom` / trivial-true / empty-carrier patterns; a **content-bearing
class carrying a cited external theorem** matches none of them.

So the corpus can accumulate `[SomeExternalTheorem]`-conditional results with no
enumerable inventory of which external inputs are load-bearing and where. Today
that inventory is: read the docstrings.

This is NOT an argument for using `axiom` instead — see #5230's rationale
(an axiom can never be discharged, and would have to be stated at a fixed
instantiation or over a Hecke formalisation the repo lacks). The class is the
right construct; the **tooling** is what is missing.

## Note the existing machinery is close but does not cover it

`lean-vacuity-axiom-audit.ts` already computes a `conjecture_graph` by
classifying carriers primary vs dependent over `[Instance]` binders (AGENTS.md
§3b-tax). That is exactly the right mechanism — it walks instance binders
already. What it does not do is distinguish a carrier that encodes an **open
conjecture of this framework** from one that encodes a **published theorem
nobody has formalised**. Those have different dispositions: the first is a
research target, the second is a formalisation target.

## Tasks

- [ ] Introduce a marker distinguishing the two — e.g. a docstring convention
      `@external-input: [wenzl1988]` on the class, parallel to the existing
      `@conjecture: primary` / `@marker` conventions.
- [ ] Extend `lean-vacuity-axiom-audit.ts` to emit an **external-input
      inventory** alongside `conjecture_graph`: for each such class, the
      citation key and the transitive set of declarations whose signatures
      carry it. That set is the honest scope of "conditional on <paper>".
- [ ] Require the citation key to resolve in `content/schema/references.ts`
      (same rule as `-- Ref:` on a `sorry`, §1).
- [ ] Decide whether the Phase-4 verification-gate wording should require
      reporting external-input classes alongside `#print axioms`, since the
      latter provably does not show them.
- [ ] Seed the inventory with the known instances. `IsOcneanuWeightSystem`
      (`[wenzl1988]`) is one; sweep for others — the pattern predates #5230,
      e.g. `S5bbClosure` in `QOU/BraidKnot/S5bbGeometricIndex.lean` sits over
      `opaque` declarations and is worth classifying.

## Scope note

Nothing here is a refutation and no existing result is called into question.
This is a **visibility** gap in the audit surface, of exactly the kind AGENTS.md
§"QA is agent-owned" anticipates: a standalone library `.lean` file has no
`.qa.json` sidecar, so nothing but an agent's own reading covers it.

Surfaced by PR #5230; see `docs/audits/2026-08-16-ocneanu-weight-axiomatisation.md`.

- Round 85 (`lane-e667`): Formalized `qou-ep4e`, `qou-fpjy`, `qou-i6bn`, `qou-i6cn`, `qou-mkm8` in `QOU.Foundations.TableauSquareSumPromotionBinderObligationVisibilityLogDeterminantBoundaryStandaloneAxiomDistributionNonHyperbolicVolumeVanishing` with 80-dps `mpmath` 2-commit witness stamp (`dfc69944cbe55f3b2622843a90dea18c98e576d7` -> `cbb6c21aa01988c4135bc7451f24b559c8179f67`, `scriptHash=0e68280fe3476a3f8543bf6de4770766624506d689b2ae34edd201278173e989`) in PR `litlfred/qou#8455` (`status: in-progress`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8455, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed. No scanner in scripts/ names this bean, and `#print axioms` still cannot see class-carried inputs by construction. Related live tool: scripts/lean-class-hypothesis-vacuity-probe.py. Remains a tooling gap.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.

## 2026-12-22 — claimed (thread "Register the missing library papers")
Owner thread: cmsg_01H9cBvdoT3vcjHkS7QAyTqgYAQ53sgx7qrGc3Qgf1Hcvm. Set by the thread "Clear the stabilization platform chores" at the coordinator's request, because that thread cannot write to the bean store. Its log is round5/README.md.

## 2026-12-22
The work is in PR #17526 (thread "Register the missing library papers").

## 2026-12-24 11:41Z — closed post-merge (qou-bstl audit)
Verified landed on `origin/main` (`c02fe860a7a`) via merged PR #17526 (`688b674034f`, closes #17525): `scripts/lean-external-input-inventory.py` and `docs/audits/2026-12-22-lean-external-inputs.md` are on `origin/main`.
