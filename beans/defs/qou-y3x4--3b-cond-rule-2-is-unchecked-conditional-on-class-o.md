---
# qou-y3x4
$schema: bean/1.0.0
title: '§3b-cond rule 2 is unchecked: conditional_on_class opens no downstream Lean'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-03T21:13:23Z
updated_at: 2026-12-22T00:00:00Z
parent: qou-5p7n
---

## What is unchecked

`conjectural-propagation-audit.ts` splits provable blocks into `violators` and
`conditional_on_class` on ONE test — is every conjecture in the block's cone
carried by a Lean `class` (§3b-cond item 1). Every input comes from the
CONJECTURE carriers; the downstream block's own Lean file is never opened.
So item 2 — "the downstream block's Lean declaration has the class as an
explicit [Instance] hypothesis" — is unchecked by anything in the corpus.

Sibling defect, different rule: `cnd4` covers item 4 (`uses[]` declaring the
dependency). This is item 2 (the Lean-side hypothesis). Do not merge them.

## Measured 2026-09-03 (139 conditional_on_class blocks)

    binds a class from its OWN conjecture cone       9
    binds some other class/structure carrier        72
    binds NO carrier at all                         45
    lean.ref resolves to no declaration             13   (separate defect)
    file-level `variable` binds it (undecidable)     0

Script `scripts/conditional-on-class-hypothesis-audit.ts`, witness
`docs/audits/2026-09-03-conditional-on-class-hypothesis.witness.json`, writeup
`docs/audits/2026-09-03-conditional-on-class-item2-unchecked.md`.

Sanity check that passes: `thm:aomega-fourone-dt-count`, whose authorNote
claims §3b-cond compliance, is among the 9.

## The 45 is a CANDIDATE SET, not a violation count

An unconditionally true theorem correctly binds nothing, and that is better
than a conditional one. Both hand-checked members are exactly that:
`coCasimir_refuted_deuteron : tol < |coCasimirSum - targetSigned|` (a numeric
refutation) and `alpha_k_derivation_procedure` (`∃! y, A *ᵥ y = b` for
invertible A — generic linear algebra). The second is a
proof-statement-integrity question instead: its Lean proves a fact
independent of the conjecture.

## The methodological finding, worth more than the number

Failure count went 96 -> 117 -> 62 -> 49 -> 45. Every correction downward,
and NOT ONE caught by the number looking wrong — each came from opening a
named member of the bucket:

  1. bare `[` missed `(sp : ArchimedeanSubstrateField M)` (boltzmann-constant)
  2. requiring a CONE class missed `[ctx : B1Figure8RowContext]` (b1-figure-8)
  3. `class` alone missed `(S : BodyOrderJetGrading)` (bond-order-eq-jet-degree)
  4. same-file only missed `(amphi : Amphicheiral ...)` (knot-factor-amphicheiral)

Every narrowing of a name-shaped detector inflates the count it claims to have
found. Treat 45 as a bound.

## Next, and the trap in it

All 7 remaining TRACTABLE violators share one blocker,
`conj:b1-hyperbolic-rows-theorem` (the other 17 are permanently blocked by
`conj:magic-numbers-from-q`, which must NOT be class-axiomatised — its own
scope refutes its former title). Its library file states the conjecture as
`axiom b1_holds_at_row`; converting that to a class is independently right and
the blast radius is 2 files.

DO NOT do it alone. It would move 7 blocks to conditional_on_class without any
of them acquiring a hypothesis, because the audit does not look — 24 -> 17
with nothing about those blocks changed. Land it together with the 7
downstream statements taking the hypothesis, or not at all.

Proper fix: fold this check into `conjectural-propagation-audit.ts` so that
`conditional_on_class` requires items 1 AND 2, with a third bucket for
item-1-pass / item-2-fail. That is a folio-assistant change.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-03 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Round 89 Formalization (`litlfred/qou#8474`)
- Formalized in `QOU.Foundations.AxiomDischargedScopeUnencodedCarrierFilterDownstreamInstanceBindingDeLaunderedEnrichmentSiblingPreservationRebuild` (`folio/quantum-observable-universe/lean/QOU/Foundations/AxiomDischargedScopeUnencodedCarrierFilterDownstreamInstanceBindingDeLaunderedEnrichmentSiblingPreservationRebuild.lean`).
- 80-dps `mpmath` probe & 2-commit witness (`849ef0b15f72606c848eb897a5fda003d289f504` -> `2fff5cb2db76633d952c403baec2a6519c2cf61d`, `scriptHash = scriptSha256 = 2a824ebc8929957fb1b4acfb6fc295d57631c4e806a1217ab45cd79c79b1902b`).
- PR: https://github.com/litlfred/qou/pull/8474

## 2026-11-21 honesty-audits (bean-drain wave 1, session_01Qmmkt97DGEiUfDvuBj8sVr; issue #8813, branch claude/honesty-audits-2026-11-21)
- Measured: PR #8471 / #8474 / #8481 (2026-11-18, `QOU/Foundations/*` new files) do **not** resolve this bean. Each adds a standalone Lean file whose structures hold the bean's own audit counts as `Int` fields, with a `canonical…` def filling in the counts and theorems such as `x*x = 0 ↔ x = 0`. No corpus file named by this bean is touched, so the defect it tracks is unchanged by those PRs. Read from the PR patches; not merged.
- Superseded-premise check (owner 2026-11-21, against docs/coordination/owner-rulings.md on main 2ae54ab40; list: L± photon, virtual photons, pre-Nov-15 γγ letters, T(2,n_s), convention C, single-term trace, trefoil-primary electron, 'c_2 = −1 PROVED', χ₍₂,₁₎ = 2 − h⁴, fitted α/CODATA in proofs, project memory): none found in this bean's premises or in the files it names.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — platform fix opened (milestone drain round 3, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
The "proper fix" above is up as litlfred/folio-assistant-sci PR #307 (issue #306): `conjectural-propagation-audit.ts` now checks item 2 itself, and blocks that pass item 1 but bind no carrier go to a new `item2_unbound` bucket (candidates, not violations). The audit was also never configuring the Lean package list, so lean.ref routes (b) and (c) never ran. On qou main 13a638a0c2: class-carried conjectures 117 -> 295, violators 493 -> 489, conditional_on_class 4 (3 bind a cone class, 1 another carrier), item2_unbound 4. Stays todo until #307 merges and the 4 unbound blocks are triaged.
- 2026-12-15 16:01Z: folio-assistant-sci#307 merged (owner tap "Merge PR 307"); issue #306 closed. Remaining here: triage the 4 `item2_unbound` blocks (prop:fcc-site-sum-ball-limit, prop:fold-level-ladder-scaling, prop:qbeta-canonical-markov-weights-explicit-instance, prop:qbeta-delta-tau-surrogate-taylor-coefficients) once qou's mounted folio-assistant-sci picks up the merge.

## 2026-12-22 — claimed (owner "Have all sibling with follow up work to continue"; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Triaging the item2_unbound blocks on current main.

- 2026-12-22 — triage done; COMPLETED. Audit re-run on qou main 9676a20141a with folio-assistant-sci aea5b67467d5 (includes #307); 5675 blocks loaded.
  - The 4 blocks named above all bind nothing CORRECTLY: each Lean statement is unconditional, and the `uses[]` edge to its conjecture is context, not a hypothesis. `fccSiteSumBall_limit` (an analytic limit whose inputs are explicit arguments), `fold_level_ladder_scaling` (polynomial identities), `canonicalMarkovWeightsH3_explicitInstance_spec` (an inhabitation witness, unconditional by design), `surrogate_taylor_division` (a `ring` identity). No content change needed.
  - Current main has 116 item2_unbound candidates (not violations; list in /mnt/project-files/milestone-drain-2026-12-15/r3-slice00-cards/item2-unbound-2026-12-22.txt). 92 reach `conj:fibre-rank-naturality`, and 84 of those only through one editorial hub edge: `thm:su2-emergence` → `conj:fibre-rank-naturality`, reached via `prop:spin-labels` and `def:maximal-torus`. Cutting that one edge leaves 8. Hand-checked `lem:su2-emergence-volume-determinant` (det = 1 for a volume-preserving endomorphism of R², over any commutative ring): unconditional, correctly binds nothing.
  - So the 116 is mostly one hub, not 116 Lean gaps. If anyone works it, start at that hub edge (is it a hypothesis of thm:su2-emergence or context?), not per block. That is a content question for the owner.
