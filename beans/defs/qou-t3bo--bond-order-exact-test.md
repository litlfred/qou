---
# qou-t3bo
$schema: bean/1.0.0
title: Exact test of body order equals jet degree for the deuteron and 4He
status: completed
type: task
priority: normal
tags:
    - braid-pullback-t3
created_at: 2026-12-15T20:30:00Z
updated_at: 2026-12-22T11:20:20Z
parent: qou-10v9
---

conj:bond-order-eq-jet-degree now has a defined left side, the cluster n-body terms V_n of def:cluster-n-body-term (Mobius inversion of the Markov traces of the sub-braids). The right side gr_n needs the jet-prefix filtration fixed by card 13 (Wedderburn block idempotents, conj:jet-prefix-gb-filtration).

Done when: gr_n is defined from that filtration, both sides are computed in exact arithmetic for the deuteron (A = 2) and 4He (A = 4), and the result (match or mismatch) is recorded in the block.

Issue #14939; owner card tap 17:28:14Z 2026-12-15 (card 8).


## 2026-12-19 — blocked: three prerequisites are missing (CKM CP sign thread, overnight drain)

I did not compute anything: each side of the test is missing one of its inputs. Checked against origin/main and draft PR #14997.

1. **Neither definition is on main.** `def:cluster-n-body-term` (the left side, V_n by Möbius inversion of the sub-braid Markov traces) and the block-idempotent jet prefix (`jet-prefix-gb-filtration`, card 13) exist only in **draft PR #14997** (branch `claude/project-thread-yo4myo-mass`), whose last update was 2026-12-15.
2. **The definitions do not supply a gr_n indexed by body order.** The card-13 filtration is the confinement filtration J^j: levels j are ordered by the block energies E(λ, q) (`def:confinement-level`, `def:knot-operator-energy`), and gr_j = H ε_j. Nothing maps an energy level j to a body order n. Both sides do sum to the same total, Σ_n V_n = E(N) = tr_M(B) = Σ_j tr_M(B ε_j). So "term by term" needs a stated map n ↦ {levels}. Choosing a map after seeing the numbers would be selection against the target, so it needs a definition first.
3. **There is no canonical nuclear-core word for the deuteron or ⁴He.** `def:cluster-n-body-term` deletes strands from "the atomic braid ... each nucleon a block of three strands", but `def:atomic-braid` lives in H_{A+Z} (electrons included) and its own text says it cannot be a word on 3A strands. The electron-free core B_K ∈ H_{3A} is meant instead. The old interface-letter core words were superseded by the γγ ruling (owner 2026-11-15), and the γγ-selected per-nucleus word is still open (`qou-99qc`; `nuc11_interleaved` fails the whole-word SDP). Computing V_n on any particular word now would measure that word, not the nucleus.

Next honest step, once #14997 lands: add the map n ↦ levels (or a gr_n defined directly by body order) to `conj:bond-order-eq-jet-degree`, and settle the core word for A = 2 and 4. After that the test is cheap: about 2^A sub-braid traces plus one Wedderburn split per nucleus. Stays todo.

## 2026-12-22 — re-checked (thread "Define and report the T3 braid conjectures")
Blocker 1 clears when PR #14997 merges (owner tapped "Merge all three" 10:59Z; handed to the merge steward). Blocker 2 is met by the statement in #14997: the level map n -> j(n) is part of the conjecture (existential), so the test is "for each n, is V_n equal to tr_M(T_w eps_j) for some level j", with no map chosen after the fact. Blocker 3 remains: no canonical electron-free core word for A = 2 and 4 (owner call qou-99qc). Stays todo until that word is fixed.

## 2026-12-27 — settled: false for pure braids, conjecture retired
Lean proof (clusterTerm_ne_tr_mul_idempotent): for a nucleus built from a pure braid with A >= 2 no W_n (except n = A odd) is the trace on a central idempotent, for q near 1. No core word is needed. Exact deuteron check agrees. Owner chose "Bin it, add nothing"; PR 20471, issue 20470. Disproof kept in fsh-guts retired-blocks/bond-order-jet-degree. Not covered: non-pure words.
