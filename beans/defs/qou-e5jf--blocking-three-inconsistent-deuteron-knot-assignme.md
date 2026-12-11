---
# qou-e5jf
$schema: bean/1.0.0
title: 'BLOCKING: three inconsistent deuteron knot assignments block any Bloch-group magnitude'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-16T13:41:44Z
updated_at: 2026-12-05T02:40:00Z
parent: qou-10v9
---

The corpus carries three live, inconsistent deuteron knot assignments:
  braid-closure (canonical for Delta_lambda): trefoil T(2,3), Vol = 0, 2 FLAT tetrahedra, shapes {1/2, 2}
      -- computations/deltalambda/deuteron-octahedral-gluing.witness.json (SnapPy 3.3.2, 70 dps)
  census-assigned: 6_2, Vol = 4.40083251612304610144
      -- knot_volumes.py:139, binding_manybody_series.py:11, 4 probes
  linear-chain: Hopf L2a1, Vol = 0
      -- volume-binding-four-point.witness.json:87, which also flags that the +0.2% deuteron
         match came from substituting Vol(B_3) for Vol(Hopf), an unjustified substitution

The candidate Bloch term differs by the WHOLE of Vol(6_2) between frames. You cannot derive a
knot invariant while the knot is undetermined. This is upstream of every flattening question
and is where the extended-Bloch route actually stops.

The owner ruling 'assume hyperbolicity is granted' (qou-985x) does not resolve this: it is a
question about WHICH manifold, not whether it is hyperbolic, and the committed SnapPy data for
the canonical braid closure says flat with Vol = 0.

Related proved result (PR #5242, QOU.MassTheory.BlochVolumeLeg): the volume leg is identically
zero on any real-shape triangulation at ANY tetrahedron count, flattening-independent. So the
trefoil frame gives 0 no matter how the triangulation is refined.



FORMALIZE-FIRST PRUNE LANDED (2026-08-21, PR #5363, commit a32906af4a).

The scope-(b) arity exclusion in the adjudication (§2/§3 Ground 1) no longer rests on enumerating the 32 resolutions of the mass word. It is now a sorry-free theorem:

  folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/ClosureComponentsSignInvariant.lean

Content: wordPerm_eq_of_indices_eq -- the permutation a signed braid word induces depends only on its index sequence, never on the crossing signs. Specialises through resolve (position-indexed, so distinct averaged crossings may resolve differently) to closureComponents_resolve, and to the exclusion form closureComponents_ne_of_perm_ne. Braid words are List (i x Bool), which is QOU.Archimedean.BraidWord n definitionally.

This is §5 step 2's formalize-first note discharged: the knot-valued hypothesis class is pruned by theorem before any census search, and the exclusion holds without fixing a crossing convention first.

NOT proved (cited to Birman §1.2/§2.2, stated in the docstring): that wordPerm adjacentPerm is the image under B_n -> S_n, and that closure components are its orbits. Deriving those needs a formalisation of B_n with its relations, which the file does not build.

Verified: lean-direct exit 0 against the main checkout's oleans (read-only LEAN_PATH, no lake build); #print axioms clean on all 11 declarations (propext / Classical.choice / Quot.sound, no sorryAx); zero sorry / native_decide / axiom; check-sidecars clean.

The UNDETERMINED verdict is unchanged. What changed is that one of its two structural legs is now machine-checked.

- **Round 55 Progress (`2026-11-16T21:09:27Z`)**: Opened [`litlfred/qou#8202`](https://github.com/litlfred/qou/pull/8202) (`61d4706edbc97c195108082e38b072c982ba2984`, Commit 1 `842a8da69cdb997861cc48f6f16593cc33e1e707`). Keeping bean at `status: in-progress` pending owner review.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-05 — completed (PR litlfred/qou#11669, merged)
Resolved by the 2026-08-29 ruling (Option A), refined: under σ³ = h + (1+h²)σ (`H2.sigma_cube`), trefoil = deuteron, Hopf (σ²) = skein intermediate, unlink = unbound pair. 6₂ has no role.
