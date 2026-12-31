---
# qou-q64u
title: Lean-formalize the Milnor = leading-Vassiliev bridge (Habegger–Masbaum 2000; Bar-Natan 1995; Meilhan–Yasuhara)
status: in-progress
type: task
priority: normal
tags:
    - formalization
    - knot-theory
    - reorg-2026-10-04
created_at: 2026-08-01T19:01:04Z
updated_at: 2026-12-31T17:17:50Z
parent: b9cj
---

The general proof of the exact-order Milnor law (order(D_A) = 2(A−1), i.e. leading coeff = μ̄(12…A) ≠ 0) rests on: the first non-vanishing Vassiliev invariant of an A-component Brunnian link at degree 2(A−1) is ±μ̄(12…A) = ±1. Currently CITATION-ONLY (Bar-Natan, 'On the Vassiliev knot invariants', 1995; Habegger–Masbaum, 'The Kontsevich integral and Milnor's invariants', 2000; Meilhan–Yasuhara). The Vassiliev/finite-type infra scaffold (branch claude/vassiliev-finite-type-infra-2026-08-01) states this as an instance-less conjecture class — NOT axiomatized. This task: eventually Lean-prove the bridge on top of that scaffold (chord diagrams → 4T → weight systems → finite-type invariants → Kontsevich universality → the Milnor bridge). Large multi-session effort; caveat: verify the cited theorems' exact hypotheses match our Brunnian iterated-commutator generator (papers are not infallible / may need adaptation).


## Round 81 Execution Note (2026-11-17T08:44:47Z)

- **Status**: `in-progress` (PR awaiting merge; no unilateral closure).
- **PR**: [`litlfred/qou#8288`](https://github.com/litlfred/qou/pull/8288) (`feat/qou-b9cj-6poy-q64u-regz-w3eg-xq3f`, HEAD `3f9d9bb7e2af7c3353cc2779b429d84aae572cda`).
- **Lean Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/NeumannZagierDeterminantAndVassilievMilnorBrick.lean` (wired into `QOU.lean`, compiled with Lean 4.24.0, 0 findings across all 7 static Lean audits).
- **80-dps Probe & Witness**: `computations/probes/neumann_zagier_determinant_and_vassiliev_milnor_brick_probe.py` & `computations/probes/neumann-zagier-determinant-and-vassiliev-milnor-brick.witness.json` (`scriptCommitSha = b4b438fbfa2d06efdb0e7b096ec45a7a03973e2b`, `scriptHash = cf7e93178098`, `outputHash = c7210b5eb72906d3c61c7e19a0c46a0a3457be0f703d99c7dd7475108da381b1`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8288, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope (the library is the Poincare polyhedron theorem for ideal tetrahedral gluings, P1-P5). Unchanged; stays open.

## 2026-12-26 — claimed (thread "Prove Milnor invariants are leading Vassiliev invariants")
Literature check: the theorem behind 2(A−1) is Habiro, "Finite type invariants and Milnor invariants for Brunnian links" (arXiv math/0510534), Theorems 1.1 and 1.2. It is not Bar-Natan 1995 or Habegger–Masbaum 2000.
- An A-component Brunnian link is C_{A−1}-equivalent to the unlink, so no invariant of degree < 2(A−1) separates them.
- In degree 2(A−1), any invariant minus its unlink value is a quadratic form in the length-A Milnor invariants.

The class `BrunnianVassilievBridge` on main is misstated:
- `vassiliev_trivial_below` says `val L = 0` where it should say `val L = val unlink`; a constant refutes it.
- `muBar_realized` holds for a constant, so it says nothing.

The route is put to the owner on a card. The recommended route is to fix the class, then prove the exact order of the Hecke trace deficit at the ring level.



## 2026-12-26 21:23Z claimed
Claimed by 'Update the shape-of-a-drum work for the vacuum ring'.

## 2026-12-27 progress (branch claude/milnor-exact-order, commit 88cca9396cb)
- Proved, Lean only, over commutative rings, no sorry, standard axioms: the Jones quantum-trace deficit tr(K W) − tr(K) of the (A−1)-fold nested commutator of pure-braid generators g² on A distinct strands is (q − q⁻¹)^(2(A−1)) · L over ℤ[q, q⁻¹], with L not divisible by q − q⁻¹ and 2L(q=1) = (−1)^A · N, N ≥ 1 (`MathlibExt.FlipCommutator.exact_order_jones`; the general-ring form `exact_order_qtr`). This is the exact order and the parity sign at ring level.
- BrunnianVassilievBridge fixed to compare with the unlink (Habiro 2006, Thms 1.1–1.2); it stays a cited, instance-less class (the knot-theory proof needs claspers, not in the scaffold).
- Not done: discharging `MilnorExactOrderConjecture` / `MilnorParitySignLaw` classes, which are stated over ℝ-valued D; restating them at ring level changes content, so it needs the owner.

## 2026-12-27 merged, claim released
PR #20621 merged (exact order and parity sign at ring level; bridge class fixed). Still open: a Lean proof of Habiro's theorem itself (needs claspers), and restating MilnorExactOrderConjecture / MilnorParitySignLaw at ring level (content change: ask the owner).

## 2026-12-27 PR #20724 merged
MilnorExactOrderConjecture replaced by the proved milnor_exact_order (A >= 3); milnor_parity_leading_sign proved; MilnorParitySignConjecture (every h) still open. Remaining: Habiro theorem in Lean (claspers).

## 2026-12-31 claimed (filtration worker, https://claude.ai/code/session_01EucfRq5DQ2E9WYR3PV4nNj)
Owner card tap 2026-12-31 ~17:15Z (coordinator session_01EucfRmMzrEARLFNgZfhwsQ, relayed verbatim): Q "Q7. Milnor bean qou-q64u: what next?" -> "B Formalise Habiro's theorem". Staged plan follows in the next note, before any large PR. Literature fetch of the exact statements (Habiro math/0510460; Habiro-Meilhan math/0510534; Habiro math/0001185) is running.
