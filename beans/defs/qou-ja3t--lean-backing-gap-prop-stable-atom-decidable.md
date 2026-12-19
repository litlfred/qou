---
# qou-ja3t
$schema: bean/1.0.0
title: 'Lean backing gap: prop:stable-atom-decidable'
status: todo
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-07T21:00:00Z
updated_at: 2026-12-19T08:00:00Z
parent: qou-j79y
---

Block `knots-particles-confinement/stable-atom-decidable`, Lean `QOU.BraidKnot.StableAtom.decidable` proves only `Nonempty (StableAtom R)` with `feasible := false` (vacuous). The narrative algorithm: (1) Hecke normal form by Gröbner-Shirshov reduction, (2) confinement level, (3) Gram matrix G(q), (4) check x >= 0 and G x >= 0.

Missing: a computable formalisation. Step 4 alone is a decidable predicate on finite data; steps 1-3 need a computable Hecke normal form and the confinement-level search. In classical Lean every Prop is decidable, so a `Decidable` instance is not the content; the content is computability (an algorithm with a termination proof), or a citation. Owner decision: formalise, cite, or re-kind. Dependents: stable-atom-properties, ilp-solution-count-unwrap.

## Update (2026-12-07): steps 2-4 backed; narrowed to step 1 and the Wedderburn data

Owner ruling 2026-12-07: keep the statement, fund decidability with content. On branch `claude/lean-atom-knot-stable-1207`, `knots-particles-confinement/stable-atom-decidable.lean` gives a computable `decideStable : Bool` (runs under #eval over Q) built from the normal-form coefficient vector and the computed confinement level, with `StabilityDatum.decideStable_iff : decideStable D = true <-> Stable D` and the constructive instance `decidablePredStable`. The confinement level is computed and proved least (`isLeast_levelValue`) and bounded by the number of distinct positive energies (`levelValue_le_card`). Hypothesis stated: R is a linearly ordered commutative ring with a floor.

Still missing (why this stays open): (1) step 1 in Lean, a computable Hecke normal form (Bokut-Shiao completion, Bergman diamond lemma; cited bergman1978, bokut2001); (2) computing from H_n(q) the change of basis to the primitive Wedderburn-block operators, their energies E(lambda, q) and the Frobenius Gram matrix G(q), which enter `StabilityDatum` as data.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: Lean backing gap. Verdict: open; math, goes on theme card L. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 progress (thread "Close Lean backing gaps and formalise gists")

Step 1 (the Hecke normal form) now has a computable carrier, on branch `claude/project-thread-byavpu` (not yet merged): `QOU/Core/HeckeNormalForm.lean`. For every n and any commutative ring R with a free parameter h = q − q⁻¹, it defines the right action of σᵢ on coefficient vectors over S_{n+1} by the descent rule `(v·σᵢ)(u) = v(u sᵢ) + [u(i) > u(i+1)] h v(u)` (Iwahori; Geck–Pfeiffer §4.4), and `nf h word = act h T_1 word`. Proved for every n, sorry-free: `ms_quad` (σᵢ² = hσᵢ + 1), `ms_far` (far commutativity), `ms_braid` (σᵢσᵢ₊₁σᵢ = σᵢ₊₁σᵢσᵢ₊₁). So nf respects every defining relation of H_{n+1}(q). It evaluates by `decide` over ℤ (checked in H₃ and H₄, with a negative control).
Not done: (a) the basis property, i.e. linear independence of the T_u, so that nf is injective on H_{n+1}(q) (classical, cited; ranks 3 and 4 are proved by tables in HeckeThreeBasis / HeckeH4Model); (b) inverse generators σᵢ⁻¹ = σᵢ − h; (c) steps 2–4 (confinement level, Gram matrix, feasibility check) wired on top. Stays open.

## 2026-12-19 later (same thread): basis proved, step 1 wired in

On branch `claude/project-thread-byavpu` (not merged): commit 4090e7f49 adds `QOU/Core/HeckeNormalFormBasis.lean`. For every n, over any CommRing: the (n+1)! Jones coset words span the presented H_{n+1}(q) (`span_eq_top`), the rank count plus Orzech's theorem make `ev` a linear isomorphism (`bijective`), so `nf_eq_iff`: two braid words are equal in H_{n+1}(q) iff their computable normal forms agree. Sorry-free. The cited basis step is gone. Strangler flags the file as a new T3 (post-transcription) module; owner card asks admit / restate at T2 / leave unmerged.
Commit 03fe799f6 wires step 1 into `stable-atom-decidable.lean`: `ofWord` (datum with nf = computable normal form), `ofWord_nf`, `ofWord_congr` (verdict depends only on the Hecke element), H_2(q) #eval examples.
Still open (why the bean stays open): computing the Wedderburn data `toPrim`, `energy`, `gram` from H_n(q) for general n; they are inputs of the datum.
