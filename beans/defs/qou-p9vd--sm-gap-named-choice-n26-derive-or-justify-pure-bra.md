---
# qou-p9vd
$schema: bean/1.0.0
title: 'SM gap (named choice N26): derive or justify "pure-braid constituent rule"'
status: in-progress
type: task
priority: normal
tags:
    - sm-closure
created_at: 2026-12-13T12:23:52Z
updated_at: 2026-12-31T23:43:20Z
parent: qou-4iop
---

## Gap
N26 is an active named choice in intro-named-choices.md: adopted, not derived. No derivation has retired it.

## Lean class / file
intro-named-choices.md row N26

## What would discharge it
Derive it from the axioms (then retire the row), prove it necessary, or cite it as published mathematics. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14055 §5. Epic qou-4iop, milestone qou-htfv.

Claimed 2026-12-13 by thread 'Close fundamental named choices' (branch claude/project-thread-vlnc31). Attempting derivation or reduction; register wording edits go through the 'Close the N-table choices' thread.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:32:47Z ("Complete the Standard Model and isotope results", round-5 lane F5)
PR #16421 (thread 'N26, N18') already covers the narrowing of N26: closability forces purity on unlike strands. Not worked here, to avoid a duplicate. Look at this bean again when that PR merges.

## 2026-12-22T16:47:03Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** PR 16421 to merge; it still leaves words on one repeated object and the electron exception as choices.

## 2026-12-31T23:37:34Z — claimed by the N-table worker (https://claude.ai/code/session_01EucfRqfVRenZDWsqBJLfS1), swarm item qou-sw31
Re-scope on main: N26 is no longer "pure-braid constituent rule, adopted not derived". It is an uncounted identification, the particle-to-braid dictionary (owner ruling 2026-12-29). PR 16421 is merged. rem:constituent-rule-details: proved — two elementary strands are held by a force exactly when linked; three strands of one kind are held by the Borromean word whenever h⁴[3] ≠ 0. Chosen — "exactly one commutator" and zero linking. Flagged — a 12-crossing zero-linking word costs less than the Borromean word in colour 1 at q = 1.11, "the sum over all colours was not computed". Open — neutral mesons.
Owner card tap 2026-12-31 (coordinator session, relayed; this session did not see the card): "A Proof first (Recommended)" — look for a proof that one word is cheaper in every colour; compute the full sum only if that fails; it would not derive the whole dictionary.
Plan: (1) check both costs use one definition, framing and normalisation, and that the colour sum converges for q > 1; (2) colour-by-colour bound; (3) only if that fails, preregister and compute the all-colour sum with a proved tail bound. No other word is added after seeing a result.
This bean stays open whatever the outcome (rule 13a): a negative or a comparison is an append.

## 2026-12-31T23:43:20Z — result appended (N-table worker); the bean stays open
Draft PR 22324, head 6692a1de40cc84f865fda264d62cf0b82f832596, branch claude/n26-borromean-vs-longer-word-colour-comparison-2026-12-31. Probe folder computations/probes/n26_commutator_cost/ only.
- Step A (preregistered): no colour-by-colour order. For k = 1..12 the 12-crossing word is nearer the vacuum in every colour except k = 3, where the Borromean word is. At q = 1.11 and at the proton pin; arb balls separated.
- Step B (preregistered after step A): slot cost summed to K = 20, tail bound 3.7e-5. Borromean 0.5454, 12-crossing 0.2935 at the proton pin. Least cost in the colour–fidelity chart does not select the Borromean word.
- Scope (a): two words, the provisional chart (orientation and sign adopted), two values of q. Not a derivation or refutation of the commutator rule; says nothing about the cheapest word.
- Not done: no proof for all colours or all q; no reason found for the flip at colour 3; the full precision gate family could not be run in this container.
**Missing before this can close:** the bean's own condition (derive the identification, prove it necessary, or cite it) is not met and this result does not move it. Sentence for rem:constituent-rule-details is with the swarm manager for the owner's card.
