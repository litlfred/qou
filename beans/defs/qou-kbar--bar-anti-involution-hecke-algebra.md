---
# qou-kbar
$schema: bean/1.0.0
title: "prop:kl-bar-hecke-anti-involution in Lean: existence, uniqueness and the trace of the bar anti-involution"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T20:10:00Z
updated_at: 2026-12-27T23:40:00Z
---

The existence of the anti-involution S on H_n (item 1) is cited; the Lean reference proves only scalar identities for one generator. Claimed by the thread "Prove cited information and knot results in Lean" (R5-N7).

Plan: S = bar map composed with word reversal, on the Hecke algebra over any commutative ring with an involution exchanging q and q^-1; uniqueness; the no-go of item 2 through the character sigma -> q; for item 3 the full statement tr(S x) = bar(tr x) for every x, by uniqueness of the Markov trace, where the page claims only generators.

## Done when
- [x] Lean.
- [ ] Page; second reading (signed 2026-12-27); owner card.

2026-12-27: `QOU.Hecke.BarAntiLaurent.kl_bar_hecke_anti_involution` compiled, standard axioms; issue #20997; head bfe5c3977ae1ed6ccfab650ea789216e693734fe on claude/project-thread-g0novz. Card and second reading asked.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at bfe5c3977a: statement, proof, both Lean files. `kl_bar_hecke_anti_involution` recompiled from source; axioms propext, Classical.choice, Quot.sound. **Signed, no condition.**

1. **Item 2: right.** The relation goes to -2hσ_i^{-1} = 0, and the character σ_j ↦ q takes 2hσ_i^{-1} to 2 - 2q^{-2} ≠ 0. This closes a gap in the old text, which passed from 2h = 0 in H_n to 2h = 0 in Z[q^±1] without saying why the scalars embed. S(1) = 1 for a linear map is the same cancellation, for the one i in question.
2. **Item 3: right.** t is linear, normalised, cyclic, compatible with the inclusions, and has the Markov property with the conjugate of z - h, which is z. Uniqueness by the decomposition of H_{n+1} into a and aσ_n b holds, starting from H_1, which is the ring.
3. **Ring of values: matches.** L is the localisation at q² + 1, the substitution extends to it, and Z[q^±1] embeds. A trace on H_n with values in L is the same as an L-linear trace on the base change, restricted along `baseMap`; `barAnti_baseMap` says that S commutes with it. The theorem holds for every Markov trace family over L with this z, and one exists. Lean's n ≥ 1 generators are the page's n ≥ 2.

Suggestions, not conditions: (a) item 2 "sends σ_i ↦ σ_i^{-1}, for any i" can be read as "for all i at once"; the proved, stronger statement is "for even one i". (b) `prop:markov-trace-hecke-functional` counts m generators in H_m and numbers them from 0, this page has n - 1 from 1; half a sentence would help where the trace is cited.

2026-12-27: the reader's two wording suggestions are in, head 9ba26508f0. Waits for the owner's card.

2026-12-27 21:05Z: owner approved on a card; PR 21007, checks running.

## Merged

PR #21007, merged 2026-12-27.
