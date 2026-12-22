---
# 60iz
$schema: bean/1.0.0
title: 'T3 [BLOCKED]: Jones polynomial / knot-invariant infra → jet_filtered_knot_factor value side'
status: todo
type: task
priority: normal
tags:
    - keystone-infra
    - tier3
    - reorg-2026-10-04
created_at: 2026-06-25T17:06:54Z
updated_at: 2026-11-29T10:23:49Z
parent: qou-rtxm
---

jonesQuotient abstract; no Mathlib knot-invariant / Kauffman-bracket infra. Could build on Markov trace (Braiding/HnMarkovTrace) long-term; scoped as research-grade.

COORDINATION (2026-06-25): Jones layer = H_n(q) Markov-trace→knot-invariant, complementary to #2743's k[S_n] (q=1) Wedderburn build (MaschkeSnSemisimple/WedderburnSn, sorry-free Σ𝔫ᵢ²=n!). Main KnotRegistry/photon-Hecke also assembling knot+Hecke blocks. Intent+boundary posted #2743 (issuecomment-4805045194); build held pending their scope answer. Verifiable deps: HnMarkovTrace+BraidLinkTypes cached; IwahoriHecke/MarkovTrace NOT cached. Ledger: docs/coordination/keystone-infra.md.

PARTIAL (2026-06-25): built JonesViaMarkovTrace.lean — jonesHopf (Jones value of Hopf link via Markov trace) + PROVED jonesHopf_invariant (stabilisation ⇒ link invariant) + PROVED jonesHopf_canonical closed form. Sorry-free, in-build (BraidKnot aggregator), lean-direct exit 0. First layer; full arbitrary-braid Jones still needs IwahoriHecke (uncached). Complementary to #2743 q=1 Wedderburn.



[2026-06-26] Hopf layer LANDED on main (#2815, SHA 247c2e87): JonesViaMarkovTrace.lean sorry-free in-build — jonesHopf + jonesHopf_invariant (stabilisation⇒link-invariant) + jonesHopf_canonical + jonesHopf_pos. REMAINING blocked: jet_filtered_knot_factor.jonesQuotient wire needs IwahoriHecke olean (uncached). Epic 08a2 Tier-3 at drainable boundary.



[2026-06-26 WALL LARGELY DOWN — owner option-3] Sibling landed abstract IwahoriHeckeAPI (c2035fb1/1fe4bc37): H_n(q) element algebra (sigma, markov_trace) + MarkovTraceCyclic + MarkovTraceStabilisation + proved markovTrace_stab_comm (Markov move I). Authored MarkovTraceLinkInvariance.lean on it: jonesOfBraid (arbitrary-braid-word Jones = tr_M(∏σ)) + markovTrace_conj_invariant (Markov move II). Moves I+II ⇒ tr_M is a link invariant at general n. REMAINING for jonesQuotient wire: only the (Z,N)→braid-word map (research-grade, not infra). Verification CI-gated: IwahoriHeckeAPI cone needs Nat.Dist/RingTheory.Idempotents oleans absent from sandbox cache (0 mathlib source, network blocked) — authored against fully-read API, CI verifies.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-06-26 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Round 91 Lean 4 + 80-dps Witness Formalization (PR #8487)
- Module: `QOU.Foundations.SeminormalInversionDescentBranchingBridgeHypothesisLinkStabilisationConjugationFourComponentOperFiltrationJointPeriodBraidSplit`
- Commit 1 (code + probe): `ac300d2c8e5f49854ec28ab33d09e033225201c1`
- Commit 2 (`.witness.json`): `e92637de21c829df89a2f80bfc1da64dc805a438`
- PR: https://github.com/litlfred/qou/pull/8487

## 2026-11-22 — wave-2 applicability review (thread "Build ribbon categories and QFT math cores")

**Verdict: APPLIES.** `BraidKnot/JonesViaMarkovTrace.lean` is on main; `KnotTheory/JonesPolynomial.lean` still has `opaque jonesAt`. The Round-91 note cites open batch PR #8487, not evidence.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

- 2026-12-22 claimed by "Build knot-theory Lean layer", re-measured on main 25651c4f38: `opaque jonesAt` is gone. Branch claude/project-thread-c0sy35-mfw has HOMFLY as an invariant of braid closures over any ring (`QOU/BraidsAndKnots/LinkCarrierHomfly.lean`, `homflyClosure`), whose Jones specialisation is the knot-invariant layer this bean asked for; the PR waits on the owner card in that thread. Then wire the value side of `BraidKnotOctonion/jet_filtered_knot_factor.lean`.
- 2026-12-22: HOMFLY on closures merged (#17421, e924f18331); the Jones specialisation and the value side of jet_filtered_knot_factor are still to wire. Claim released.
