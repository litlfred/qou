---
# qou-9vac
$schema: bean/1.0.0
title: Discrete Ampère on the braid-word network tower (link to Kirchhoff thread)
status: todo
type: task
priority: normal
created_at: 2026-11-29T17:29:31Z
updated_at: 2026-12-15T12:40:00Z
parent: qou-tpzf
---

Once the Kirchhoff thread's level-k networks of braid words (electrical generators, Kron-compatible) land, add the 2-cell structure where it exists (planar networks have faces) and check that the DiscreteAmpere lemmas apply level by level: Kirchhoff's current law is d₀ᵀJ = 0, the same total-current lemma one degree down, and the wire field is d₁ᵀ G₂ I on each level. Decide whether the face Green functions are compatible under the tower maps (Kron reduction on the dual).
## Done when
A statement of which tower levels carry a 2-complex, and the Ampère lemmas instantiated on at least one level in Lean.

## 2026-11-29 progress (PR #10424)
WeightedAmpere.lean: Ampère/Biot–Savart with conductances over any commutative ring, and ring homs (level maps) carry solutions to solutions. Waiting on a concrete γγ network in Lean (qou-8xus/qou-nlit, Kirchhoff thread #10391) to instantiate.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.
