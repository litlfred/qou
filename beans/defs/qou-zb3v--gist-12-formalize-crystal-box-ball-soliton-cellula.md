---
# qou-zb3v
$schema: bean/1.0.0
title: 'Gist §1.2: Formalize crystal Box-Ball soliton cellular automaton deterministic two-soliton phase delay'
status: completed
type: task
priority: normal
tags:
    - qca
    - crystals
    - lean
created_at: 2026-12-08T14:04:37Z
updated_at: 2026-12-22T16:06:47Z
parent: qou-o9iw
---

From Gist `35e9fe5c41880fc549b66e553a6bc00b` §1.2. Formalize the deterministic combinatorial `R`-matrix / tropical carrier Box-Ball System two-soliton scattering phase-shift identity (Takahashi–Satsuma 1990, DOI `10.1143/JPSJ.59.3514`; Hatayama–Kuniba–Okado–Takagi–Yamada 2002, `arXiv:math/0007175`) as an integrable-systems precedent for deterministic resonant collision linger steps without stochastic amplitudes.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: gist formalisation. Verdict: open; math, goes on theme card G. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 drain (thread "Close Lean backing gaps and formalise gists")

On branch `claude/project-thread-byavpu` (not yet merged): `QOU/Core/BoxBallTwoSoliton.lean` defines the carrier step of the box-ball system on `List Bool` and checks by `decide` one instance of two-soliton scattering: blocks of length 3 (cells 0–2) and 1 (cell 8) on 40 cells, after 8 steps, sit at 26–28 and 14, i.e. shifted by +2 and −2 = ±2·min(3,1) from free motion. The free-motion prediction (24–26, 16) is refuted by `decide`; ball count is conserved. No axioms.
Still open: the general phase-shift theorem ±2·min(ℓ₁, ℓ₂) for arbitrary lengths (needs the carrier / tropical R-matrix argument of Hatayama et al.), and the bridge to QOU's collision linger steps. Stays open.

## 2026-12-19 progress (thread "Close Lean backing gaps and formalise gists")

Added to `QOU/Core/BoxBallTwoSoliton.lean`, for all lengths: `carrier_balls`, `carrier_zero_empty`, `carrier_empty` (k ≥ c empty boxes empty the carrier) and `one_soliton_step`: a soliton of length ℓ with at least ℓ empty boxes ahead moves exactly ℓ cells in one step, for every a, ℓ, b. These carrier lemmas also give free motion of any number of well-separated solitons.
Still open: the collision itself, i.e. the general ±2·min(ℓ₁, ℓ₂) phase shift. It needs a conserved quantity through the interaction steps (Takahashi–Satsuma's invariants, or the KKR / rigged-configuration bijection of Hatayama et al. or Kuniba–Takagi–Takenouchi). Not in library/; ingesting one of them is the next honest step.

## 2026-12-19 — general phase shift proved (commit on `claude/project-thread-byavpu`, not merged)
`QOU/Core/BoxBallTwoSoliton.lean`, no conserved-quantity machinery needed: a two-block configuration
stays two blocks under one carrier step (`step_free` if gap ≥ first length, `step_collide` otherwise).
`approach` (n free steps closing the gap by L − s each), `collide_one` (entry gap = s, one step),
`collide_two` (s < entry gap < L, two steps), and `two_soliton_phase_shift_general`: for all L > s,
all a, and starting gap e + n(L − s) with s ≤ e < L, after T steps the short soliton leads, delayed by
2s against free motion, and the long one is advanced by 2s. Axioms: propext, Quot.sound.
`phase_shift_instance` ties it to the earlier 8-step check.
Remaining: merge (owner PR card pending); equal lengths L = s never collide and are not covered.
The interpretive bridge to QOU collision linger steps is prose, not part of this bean's math.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 completed (thread "Clear stalled milestone items, part 2", https://claude.ai/code/session_01Qmmkt8g4fxNdSNvS5gDFek)
The general phase-shift theorem is on main 8e2a805994: `QOU.Core.BoxBallTwoSoliton.two_soliton_phase_shift_general`. Re-checked with lean-direct today: exit 0, axioms propext and Quot.sound only. Not claimed: equal lengths (they never collide) and the prose reading as collision linger steps.
