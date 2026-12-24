---
# qou-hr80
$schema: bean/1.0.0
title: 'Lit-formalise: enstrophy decay >= 2 nu lambda1 on Bring (prove gap 5-sqrt5 in Lean) as content block'
status: completed
type: task
priority: normal
created_at: 2026-11-25T16:27:37Z
updated_at: 2026-12-23T18:06:00Z
parent: qou-i6e2
---

Owner (2026-11-25): 'bean up to lean formalize and add'; desired = author request (case a). Process per owner: (1) Lean the paper statement faithfully, proof as template; (2) round-trip verdict on statement+result; (3) general QOU q-NS statement as separate declaration, general→paper where possible; (4) staged conjectures with attempt log; (5) provenance in narrative and formally. Done when: sorry-free Lean or honest conjecture carrier + validated content block. Base: QOU/FluidDynamics/DECNavierStokes.lean (PR #9434), audit docs/audits/2026-11-25-qns-literature-formalisation.md.

RESUME STATE 2026-11-25T16:30Z: conditional lemma enstrophy_decay_of_spectral_gap proved (PR #9434). NEXT: build the Bring {5,4} complex in Lean (24x24 integer d1, reuse BringRegularMap.lean from #9430) and prove hgap with lambda=5-sqrt5 (PSD certificate), then content block. BLOCKERS: #9430 not merged. ROUTE: exact charpoly from computations/probes/bring54_cochain_complex_probe.py (#9428).

_2026-12-22T10:27:52Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22T10:49:51Z (thread "Drain the open-conjectures backlog lane", https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

The gap is proved in Lean: `QOU/BringsSurface/BringEnstrophyGap.lean` (branch claude/project-thread-b1d7sm, commit f81747e27f). `bring_gap` (5 − s)|w|² ≤ ⟨w, Δ₂w⟩ for mean-zero w, `gap_attained` (best constant), `bring_enstrophy_decay` (no spectral hypothesis). Any linearly ordered commutative ring with s ≥ 0, s² = 5. No sorry; standard axioms. Left: the content block, which needs the owner.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Restated with explicit sums over `K` (no `Matrix`, no `LinearMap`), branch `claude/project-thread-b1d7sm`, commit 444b8e376a. Axioms: `propext, Classical.choice, Quot.sound`. Strangler diff clean, KG check PASS. No PR yet: it waits for the owner card in this thread. Close this bean when the PR merges. The planned paper block can follow `prop:discrete-energy-circulation`, drafted in thread "lane 3" (session_01Qmmkt8HDzHDC9BvCbvJ2tW).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17226 (issue #17221). Owner tapped "Open it, merge when checked" (DR-1171).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17226 merged 2026-12-22T13:37Z: the Lean part is done. Released to todo: the content block is left. On the merge card the owner chose the option without paper text, so ask before drafting it.

_2026-12-23T14:24:16Z_ — Claimed by combined — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Closed with evidence: PR #18464 merged 2026-12-23 adds prop:bring-enstrophy-gap (folio/quantum-observable-universe/fluid-dynamics/bring-enstrophy-gap.{ts,md}) with its proof block, lean.ref qou:QOU.Brings.EnstrophyGap.bring_enstrophy_gap in QOU/BringsSurface/BringEnstrophyGap.lean (standard axioms), DR-2424.
