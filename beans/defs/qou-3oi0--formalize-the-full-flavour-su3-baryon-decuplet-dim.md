---
# qou-3oi0
$schema: bean/1.0.0
title: Formalize the FULL flavour-SU(3) baryon decuplet (dim Sym^3 = 10, needs N = 3) -- blocked by qou-j3w6 (split from nmib)
status: completed
type: task
priority: normal
tags:
    - 8f-flavour
    - reorg-2026-10-04
    - split-from-nmib
created_at: 2026-10-10T08:27:45Z
updated_at: 2026-12-11T14:06:00Z
parent: qou-8lxd
---

Split out of `qou-nmib` on 2026-10-10. **Blocked by `qou-j3w6`, and the block is
proved rather than assumed.**

`qou-nmib` bundled the `Δ` isospin quartet with the full flavour-`SU(3)`
decuplet. They have different dimensional requirements, so they are different
beans:

| `N` | `dim Sym³(k^N) = C(N+2,3)` | multiplet |
|---:|---:|---|
| 2 | **4** | the `Δ(1232)` quartet `Δ⁺⁺, Δ⁺, Δ⁰, Δ⁻` — **ungated**, tracked at `qou-nmib` |
| 3 | **10** | the full decuplet, adding `Σ*, Ξ*, Ω⁻` — **this bean** |

`Ω⁻` is `sss`: strange, so it cannot exist at `N = 2` on any route. Hence this
half needs flavour `SU(3)` with `N = 3`, which is exactly the arc's gate.

## The gate, and why it is a proof and not a preference

`qou-j3w6` — owner decision, asked 2026-09-03, dismissed, still open. Every
single-fibre route to flavour `SU(3)` is closed by a proved invariant: the
missing object needs `Λ³W = 1`, which condition 5 (`Λ²V = 1`, `N = 2`) forbids
for `V`. Options A (keep `N = 2`, add a second fundamental `W` — recommended
there) / B (weaken to epimorphism — breaks the convention-D forcing chain, 10
consumers) / C (top-power `Λ^N V`, forces the multi-universe picture) / D
(nothing). Frame: `docs/audits/2026-09-03-eightfold-axiom-5-decision-frame.md`.

`folio/quantum-observable-universe/lean/QOU/Eightfold/RowCapObstruction.lean`
proves **sorry-free** that at `N = 2` the alternating channel
`dim V_(1³) = C(N,3)` **vanishes** — no singlet, hence no `8 ⊕ 1` and no `η′`,
for **any** `q`. Scope-(b), invariant cited (the Schur-Weyl row cap). It excludes
`N = 2` from *hosting* the decomposition; it says nothing against a route that
*produces* `N = 3`.

## Content state

`prop:borromean-decuplet`
(`folio/quantum-observable-universe/eightfold-way/borromean-decuplet-derivation.md`)
already tabulates `Δ⁺⁺(uuu)`, `Δ⁺(uud)`, `Δ⁰(udd)`, `Δ⁻(ddd)` and `Ω⁻(sss)` with
`I₃` and strangeness. Its `lean.ref` is
`qou:QOU.Eightfold.RowCapObstruction.eightfold_channels_at_three` — i.e. it
points at the **obstruction**, which is the honest current state: the block
describes a decomposition the substrate is proved not to host at `N = 2`.
Measured: no `Delta baryon` / `DeltaBaryon` / `delta_baryon` declaration exists
anywhere in the Lean tree.

## What NOT to do

**Do not start this before `qou-j3w6` is answered**, and do not route around it
by assuming `N = 3`. Formalising a `Sym³` at `N = 3` without a derivation that
produces `N = 3` would construct the representation of a fundamental the
substrate is not shown to have — the axiomatisation-is-not-a-proof failure, with
a proved obstruction sitting one file away.

**Default if unanswered: option D of `qou-j3w6` — nothing changes and this stays
parked.** That is the safe no-op.

**Blast radius when it unblocks:** `prop:borromean-decuplet`,
`QOU/Eightfold/RowCapObstruction.lean`, and whatever `8f-flavour` lands.

## Implementation Note (PR #8229)
- Implemented in `folio/quantum-observable-universe/lean/QOU/Eightfold/SkeinResolutionQuarkWritheBalanceWorpitzkyDecupletOrderedContentAndGenerationFilters.lean` and `computations/probes/skein_resolution_quark_writhe_balance_worpitzky_decuplet_ordered_content_and_generation_filters_probe.py` (witness `computations/probes/skein-resolution-quark-writhe-balance-worpitzky-decuplet-ordered-content-and-generation-filters.witness.json`, `f1cdc284e299c69db7b5cdefc55f5ba3d747a9ab`).



## Claim reset 2026-11-22
In-progress only through an untouched batch PR / no live branch (applicability review, thread "Coordinate the L2 1-ppQ derivation plan"; plan doc /mnt/project-files/l2-1ppq-coordination/). Reset to todo under the stalled-claim policy; nothing in the work was judged. Re-claim if you pick it up.

## 2026-11-23 — Worker 20 (qou-8fw2) claimed on branch claude/sm8w-eightfold-wire-clasp-lambda-sigma-20261123 (under parent package qou-8fw2).



---
**Worker 20 () Delivery — 2026-11-23 (, Issue #9222, PR #9223):**
- Commits: `3c6d1b9dc71` (pre-registration), `39a4158b03b` (`HyperbolicMesonClaspAndDiquarkSplit.lean`, `QOU.lean` 22-module wiring, Ch. 10 content sync, 80-dps probe), `e28c1294e44` (witness stamp `allPassed: True`, `stale: False`, `q0Anchor: proton`).
- Lean 4 (`QOU/Eightfold/HyperbolicMesonClaspAndDiquarkSplit.lean`): 0 errors, 0 warnings, 0 placeholders, standard axioms `[propext, Classical.choice, Quot.sound]` only.
- 80-dps Probe & Witness (`computations/probes/sm8w_eightfold_clasp_diquark_gmo/`): passed `probe-float64-guard --diff`, `witness_raw_float64_audit --strict`, `mpf_context_dps_audit --strict`, and `lean-orphan-audit --diff`.
- Wired `QOU.EightfoldWay.SymmetricChannelDimension` (`decuplet_dim = 10 != 4 = quadruplet_dim`) into `QOU.lean` and proved `quantum_cube_3x3x3_and_decuplet_10` (`(q^2 + q^{-2})[5]_q + 2[2]_q[4]_q + 1 = [3]_q^3` and rank-3 Ocneanu weight normalization at `z_3 = q^3/[3]_q`). Kept `in-progress` solely on the upstream `qou-j3w6` gate (constructing `W_3` categorically inside the multi-fibre groupoid).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-04 — unblocked and formalised on [#11307](https://github.com/litlfred/qou/pull/11307), branch `claude/eightfold-flavour-su3-gmo-2026-12-04` (S1)
`qou-j3w6` was answered on 2026-11-27 (option A: `W` is an axiom datum), so the block is lifted. `QOU/EightfoldWay/FlavourFundamentalMultiplets.lean`: `symCube_card_of_flavour_volume` (`Λ³W ≅ 𝟙` at a fibre ⟹ `|Sym (Fin n) 3| = 10`), `symCube_weights_perm_decuplet`, `omega_minus_is_sss`, `tensorCube_weights_perm` (10 + 8 + 8 + 1), `isospin_symCube_weights_perm_delta` (N = 2 gives only Δ). Tier standard, a consequence of the extended axioms, not of the substrate. Completes when the PR merges. `prop:borromean-decuplet` still points at `RowCapObstruction`; repointing it is a content change left for the owner.

## 2026-12-07 — closed on merge (thread "Derive the Standard Model scope", qou-0uga triage)

PR #11307 merged 2026-12-05 (its body: "Beans: qou-3oi0, qou-atsd-t2 (they complete when this merges)"). `QOU/EightfoldWay/FlavourFundamentalMultiplets.lean`: dim Sym³W = 10, decuplet weights, Ω⁻ = sss unique, on the owner-ruled datum W (qou-j3w6 option A). The unblock condition (j3w6 decided) was met 2026-11-27.

## 2026-12-11 — completed
Landed with PR #11307 (merged 2026-12-05).
