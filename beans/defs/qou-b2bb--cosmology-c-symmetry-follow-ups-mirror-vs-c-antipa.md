---
# qou-b2bb
$schema: bean/1.0.0
title: 'Cosmology / C-symmetry follow-ups: mirror vs C antiparticle; Vol(mirror) lemma for bare_mass_invariance; density bar-parity; C-equivariance of gamma-gamma production'
status: todo
type: task
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:10:21Z
updated_at: 2026-12-22T20:53:27Z
parent: qou-ddmn
---

Extracted 2026-10-04 from the prose of session log `qou-7r6d` (work had no bean).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8472, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-21 — physics-scope re-check on main 2ae54ab40 (bean-drain sibling, issue #8810)

Untouched on main. Of the four follow-ups, the Vol(mirror) lemma is pure mathematics (hyperbolic volume is mirror-invariant) and is the cheapest; the others need scoping first. No Lean toolchain in this container, so not attempted here. Audit: `docs/audits/2026-11-21-physics-claim-scope-recheck.md` on branch `claude/physics-scope-audit-2026-11-21` (4df574c79).

## 2026-11-21 — superseded-premise check (owner instruction 2026-11-21, physics-scope sibling)

Superseded-basis risk: 'C-equivariance of gamma-gamma production' was extracted 2026-10-04, before the current photon ruling. Any work must use γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹ and no virtual photons; do not reuse earlier γγ interface letters.

## Progress 2026-12-20 (thread "Explore q phase transitions for BAO and little red dots")
- Vol(mirror) lemma written: `QOU/Transcendental/MassTheory/MirrorVolumeInvariance.lean`, `mirror_volume_eq : Σ D((z̄_k)⁻¹) = Σ D(z_k)` from `blochD_inv` + `blochD_conj`. Compiles under lean-direct; axioms propext/Classical.choice/Quot.sound only; strangler diff clean. Branch `claude/mirror-volume-2026-12-20`; math PR waits on an owner card.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

2026-12-22 (session 01Qmmkt8g4fxNdSNvS5gDFek), re-measured: the Vol(mirror) lemma is on main (mirror_volume_eq, merged 2026-12-20). Open: mirror versus C antiparticle, density bar-parity, C-equivariance of gamma-gamma production (current photon ruling).
