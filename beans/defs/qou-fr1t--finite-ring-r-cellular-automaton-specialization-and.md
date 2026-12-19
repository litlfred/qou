---
# qou-fr1t
$schema: bean/1.0.0
title: "Finite-ring R cellular-automaton specialization and q=1 't Hooft cogwheel collapse"
status: todo
type: task
priority: normal
parent: qou-spz0
created_at: 2026-12-08T19:02:38Z
updated_at: 2026-12-19T14:40:00Z
---

Prove `[CommRing R] [Fintype R]` `GL_d(R) -> Equiv.Perm (Fin d -> R)` finite-orbit permutation dynamics retaining Hecke interference `h = q - q^-1 != 0` when `q != +-1`, collapsing to basis permutations (`'t Hooft 2016` contrast) only at `q = 1`; update `q-game-of-life-interpretation` / `models-of-qous/`.

Verified quantum-walk / Dirac-CA literature anchors (2026-12-08):
- `ibialynicki-birula1994` (*Phys. Rev. D* 49:6920 — distinct key from `bialynicki1973`), `dimolfetta-brachet-debbasch2014`, and `dariano-perinotti2014`.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: gist formalisation. Verdict: open; math, goes on theme card G. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 drain (thread "Close Lean backing gaps and formalise gists")

Ring-level part done on branch claude/project-thread-byavpu, file `QOU/Core/FiniteAutomatonHeckeInterference.lean` (sorry-free): over a domain, for a unit q, q - q^-1 = 0 iff q = 1 or q = -1 (`hecke_interference_eq_zero_iff`); at h = 0 the Hecke relation becomes sigma^2 = 1; every permutation of a finite set has finite order. The GL_d(R) -> Perm(Fin d -> R) injection was written over LinearEquiv and dropped from this file because it raises the module to pre-transcription stage T3 (strangler ratchet); it is near-trivial (LinearEquiv.toEquiv is injective) and can go in a T3 module if wanted. Still open: the content-block updates (q-game-of-life-interpretation, models-of-qous) and the 't Hooft contrast prose. Stays todo.

## 2026-12-19 — bean hygiene (qou-w3yy)

Front matter carried `id: qou-fr1t`, which beans does not read, in place of the `# qou-fr1t` line; replaced (no other change).
