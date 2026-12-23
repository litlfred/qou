---
# qou-lat7
$schema: bean/1.0.0
title: 'Prove the A_n coordinator polynomial (every n) and Milnor 1982 Lemma 1 (every integer n) in Lean'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-22T23:15:01Z
updated_at: 2026-12-23T03:05:14Z
parent: qou-fpjy
---

Proved by thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE) on branch claude/lattice-growth-lobachevsky-2026-12-22; owner card posted. conway-sloane1997 equation 3.7 and display p2374, arxiv-0809.5123v1 Theorem 13: MathlibExt/RootLatticeGrowthA.lean. milnor-1982 Lemma 1: QOU/Transcendental/MathlibExt/LobachevskyMultiplication.lean. After PR #17736 merges, relink the library entries. conway-sloane1997 Theorem 2.4 is EhrhartMacdonaldReciprocity (PR #17611).

2026-12-23: PR #17785 merged. Library entries relinked in PR #17825; close when it merges. Still open in the library: Conway-Sloane Theorem 2.6 and the transfer of Theorem 2.4 to a general lattice.

2026-12-23: PR #17825 merged (54e4c14b5f39). Conway-Sloane Theorems 2.4 and 2.6 and the shell formula in dimension 3 are proved for general lattices on branch claude/conway-sloane-lattices-2026-12-23 (card out). Close this bean when that branch merges.

2026-12-23: PR #17917 merged at 02:54:47Z (470e37c1eb68). Conway-Sloane Theorems 2.4 and 2.6 and the shell formula in dimension 3 are on main for general lattices. Done.
