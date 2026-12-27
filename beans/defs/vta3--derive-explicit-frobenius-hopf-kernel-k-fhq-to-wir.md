---
# vta3
$schema: bean/1.0.0
title: 'Derive explicit Frobenius-Hopf kernel K_FH(q) to wire lem:mobius-energy-frobenius-kernel'
status: todo
type: task
priority: low
tags:
    - compute-wiring
    - blocked-domain
    - reorg-2026-10-04
created_at: 2026-07-06T04:31:27Z
updated_at: 2026-12-15T12:40:00Z
parent: b9cj
targets:
    - 'lem:mobius-energy-frobenius-kernel'
    - 'def:frobenius-pairing'
    - 'def:categorical-q-connection'
    - 'prop:categorical-connection-exists'
---

Blocked: needs q-Hodge-star -> classical Hodge-star reduction + Frobenius pairing -> SU(2) Killing form -> explicit K_FH kernel (q->1 gives 1/r^2). Lean is honest sorry+[manuscript]; no computations/ script. No faithful probe possible without inventing the kernel. Do NOT fabricate.

## SCOPING 2026-08-23 — the load-bearing gap is NOT the q-Hodge star

Scoped for formalisation and stopped before writing definitions. The
blocker recorded in this bean is real but is *downstream* of a more basic
one, and naming the wrong blocker sends the next agent at the wrong
object.

**The kernel claim is not type-correct as written.** The target is

    tr(Delta(gamma(s)) tensor Delta(gamma(t)))  ->  1/|gamma(s) - gamma(t)|^2

`gamma(s)` is a point in a normed space (a point on the filament in R^3).
`Delta` is a coalgebra map on the algebra A. So `Delta(gamma(s))` only
means anything given a map

    E  ->  A     (filament points -> algebra elements)

and that map does not exist anywhere in the corpus. Measured 2026-08-23:

- Every map found is algebra->algebra (`H_n(q) -> H_n(q)`: antipode S, bar
  involution) or braid-group->algebra (`B_n -> H_n(R,q)`, IwahoriHecke/Tw).
  Nothing maps SPACE into the algebra.
- The block declares exactly one dependency, `def:frobenius-pairing`
  (mba-step06). Its inputs are *Hecke normal forms* `a, b in H_n(q)`; its
  value is `<a,b>_F = tr_M(a.b)` (`QOU/Hecke/Wedderburn.lean:197`,
  `def frobPairing (a b : A) : R := MT.trace (a * b)`). Pure algebra.
- In the whole `QOU/Hecke/` and `QOU/BraidsKnots/` trees, Euclidean
  distance appears in exactly TWO files: `mobius_frobenius_kernel.lean`
  and `nsi_q_deformed_kernel.lean` — i.e. only in the *conclusions* of the
  two unproved kernel statements, never on the algebra side.

**Consequence.** The Frobenius pairing cannot produce `1/r^2` because it
has no access to `gamma` at all. The distance dependence has to enter
through the missing embedding, so that embedding — not the q-Hodge star —
is the object that has to be defined first and is where the metric content
actually lives. Formalising the q-Hodge star without it would still leave
the statement unstatable.

**Also: the .md pins nothing.** The content block is two sentences and one
display equation. There is no definition of Delta, no q-Hodge star, no
explicit K_FH. So "define it faithfully from the manuscript" is not
available either — there is nothing to be faithful to beyond the words.
This is why both beans say do not fabricate: any concrete K_FH an agent
writes down would be invented, and the limit would then be a theorem about
the invention.

**Recommended next step (NOT taken here):** decide whether the embedding
`E -> A` is (a) a real piece of the framework that is simply unwritten, in
which case it needs an owner-level statement of what it is, or (b) evidence
that the kernel blocks are informal-by-nature and should be re-scoped as
conjecture/prose rather than carried as theorem-shaped sorries. That is a
framework question, not a Lean question.

Scoped alongside `ne0m`, whose block `nsi_q_deformed_kernel.lean` is the
same pattern and the same missing object.


## OPTION-2 ANSWERED 2026-08-23 — the connection is NOT determinate, and CS is excluded BY THE FRAMEWORK

Follow-up to the scoping note above, which asked whether the missing
`E -> A` is (a) a real unwritten piece or (b) evidence these blocks are
informal. Answer: **(a), but the route that would have made it tractable is
closed.**

### Correction to my own scoping note

That note says "no such map exists in the corpus". **Too strong.** The
interface exists and is canonical-chain-sanctioned:

    -- QOU/Mathlib/NonAbelianStokes.lean:49
    structure LieValuedOneForm (M G : Type u) where
      eval : M -> M -> G          -- two points of M |-> a group element

Exactly the shape `K_FH(q; s, t)` needs. My greps keyed on
`def .*(embed|toAlgebra|...)` and `E -> A`, and missed it because it is a
structure FIELD named `eval` — the same name-gate blindness as the
CONCLUSION_FIELD miss in the vacuity detector. Recorded as a correction, not
deleted: the diagnosis (a metric-carrying map is what is missing) stands; the
claim of total absence was wrong.

Its status: an "abstract carrier" by its own docstring, and its ONLY instance
corpus-wide is `punitInstance` (NonAbelianStokes.lean:108) — the qou-6dzi /
PUnit defect. The slot exists and has never carried anything.

### Why the Chern-Simons route is closed

The tractable attack was to identify the connection with the Chern-Simons
connection: its two-point function has magnitude exactly `1/|x-y|^2`, the
Mobius kernel on the nose, and its Wilson loops give Jones, which is the
chain the framework already runs on. `witten1989` is cited in references.ts
as "the bridge between QFT and knot theory used throughout the QOU braid /
WRT material".

**The framework rejects this in writing.**
`models-of-qous/categorical-action-vs-chern-simons.md`:

- "The bulk categorical action does not recover classical Chern-Simons."
- "(Here A_cl is a g-valued connection 1-form on a 3-manifold M, DISTINCT
  from the QOU observable object A in C.)"
- CS "enters the framework separately as a geometric knot invariant for
  non-hyperbolic torus knots."

Pursuing the CS identification would not merely be fitting — it would
contradict an existing content block.

### And the base connection is a free input anyway

`def:categorical-q-connection` reads "Let nabla be a categorical connection
on A", then defines
`nabla_q = q^-1 nabla + (1 - q^-1)(iota_xi nabla) Theta_A`, with
`nabla_q = nabla` at `q = 1`. So nabla is universally quantified;
`prop:categorical-connection-exists` / `-unique` pin it only up to gauge, with
no formula anywhere. The `q -> 1` limit of any kernel built from `nabla_q` is
therefore the classical kernel built from nabla — and getting `1/r^2` out
means CHOOSING nabla to produce it. That is the fit vta3 forbids.

### The deeper reason it cannot work

`predicted-spectra/three-knot-jet-order-independence.md`: "The coloured-Jones
invariant J_K(q) acts as the holonomy of the categorical connection,
parallel-transported along the SUBSTRATE q-DEFORMATION PATH on
S = P x_G CP^1."

The framework transports along the **q-direction**, on the state fibre — not
along the filament in R^3. A connection whose holonomy is J_K(q) in q-space
has no two-point Euclidean data to give. `1/|gamma(s)-gamma(t)|^2` cannot come
from it, whatever nabla is chosen.

### Disposition

- Option 1 (instantiate Stokes with a CS connection): **DROPPED.** Excluded by
  the framework, not merely unsupported.
- Option 3 (formalise the classical Mobius / Freedman-He-Wang side,
  independent of the q-side): **live and safe.** It also unblocks
  `mobius_energy_nonneg`, whose `energy_classical` is an opaque field today.
- These beans stay open on the strength of the interface slot existing — but
  the next agent should NOT go looking for a connection to instantiate it
  with. That search is closed.

## Round 72 Progress (PR #8491)
- De-vacuified and proved genuine Lean 4.24.0 theorems in PR `litlfred/qou#8491` (C1 `0a93eba0e8b5b8ee92b4af6972a325d2dc1a28fd`, C2 `a9b922df9d2baa717878dbac10e60b5a5c341c6e`, 80-dps mpmath witness verified, 0 static audit findings).

## 2026-11-27: PR #8491 closed unmerged (stale reference)

PR #8491 was closed unmerged on 2026-11-22 as superseded, on the owner's decision. The "Round 72 Progress" block above describes work that never reached main. Checked against main `22b1f41263`. Already on main in some form: `LiTwo_neg_one` (`QCalculus/LiTwoNegOne.lean`, `MathlibExt/DilogarithmArchimedeanLimit.lean`), `chord_le_arc` (`QOU/BringsSurface/MobiusKernel.lean`), `not_subsingleton_unit_hom_of_nontrivial` (`QOU/Core/WitnessObstruction.lean`). Not on main, and only corollaries or wrappers of the above: `twelve_mul_LiTwo_neg_one`, `twelve_mul_cLiTwoExt_neg_one`, `chord_sq_le_arc_sq`, `mobiusKernel_symm`, `moduleCat_not_subsingleton_unit_hom_of_ne_zero`, `qou_eulerChar_nonzero` (a projection of a class field), and two `decide` checks on integer literals. None of it bears on this bean's open content. Nothing salvaged; status unchanged.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.
