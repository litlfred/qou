---
# qou-zb3v
$schema: bean/1.0.0
title: 'Gist §1.2: Formalize crystal Box-Ball soliton cellular automaton deterministic two-soliton phase delay'
status: todo
type: task
priority: normal
tags:
    - qca
    - crystals
    - lean
created_at: 2026-12-08T14:04:37Z
updated_at: 2026-12-19T05:45:00Z
parent: qou-o9iw
---

From Gist `35e9fe5c41880fc549b66e553a6bc00b` §1.2. Formalize the deterministic combinatorial `R`-matrix / tropical carrier Box-Ball System two-soliton scattering phase-shift identity (Takahashi–Satsuma 1990, DOI `10.1143/JPSJ.59.3514`; Hatayama–Kuniba–Okado–Takagi–Yamada 2002, `arXiv:math/0007175`) as an integrable-systems precedent for deterministic resonant collision linger steps without stochastic amplitudes.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: gist formalisation. Verdict: open; math, goes on theme card G. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 drain (thread "Close Lean backing gaps and formalise gists")

On branch `claude/project-thread-byavpu` (not yet merged): `QOU/Core/BoxBallTwoSoliton.lean` defines the carrier step of the box-ball system on `List Bool` and checks by `decide` one instance of two-soliton scattering: blocks of length 3 (cells 0–2) and 1 (cell 8) on 40 cells, after 8 steps, sit at 26–28 and 14, i.e. shifted by +2 and −2 = ±2·min(3,1) from free motion. The free-motion prediction (24–26, 16) is refuted by `decide`; ball count is conserved. No axioms.
Still open: the general phase-shift theorem ±2·min(ℓ₁, ℓ₂) for arbitrary lengths (needs the carrier / tropical R-matrix argument of Hatayama et al.), and the bridge to QOU's collision linger steps. Stays open.
