---
# qou-w61k
$schema: bean/1.0.0
title: 'prop:volume-from-rigidity refs the WEAKER of two formalisations'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-23T10:38:07Z
updated_at: 2026-12-20T14:00:00Z
parent: b9cj
---

## The ref points at the weaker of two formalisations

`folio/quantum-observable-universe/quantum-observable-universes/volume-from-rigidity.ts`
has `lean.ref = "qou:QOU.volume_from_rigidity"`. That declaration exists, in
`QOU/volume_from_rigidity.lean` — but resolution takes the sibling
`volume-from-rigidity.lean` first, and the sibling declares
`VolumeFormFactorisation` + `volume_form_is_nondegen`, not
`volume_from_rigidity`. So this is the same mis-aimed-ref shape as the three
fixed in PR #5533.

**It must NOT be fixed the same way.** For those three the library held the
better formalisation. Here it holds the worse one:

- **Library** `SymplecticSelfDualContext` is a `Type`-level cartoon —
  `V : Type`, `Vdual : Type`, `rank : Type → ℕ`, and a **free** `simple : Prop`
  field — with `claim_rank_eq_two : simple → rank V = 2`. The antecedent is an
  uninterpreted `Prop`, so the conditional constrains nothing.
- **Sibling** `VolumeFormFactorisation` lives in a genuine
  `[Category C] [MonoidalCategory C]`, with real morphisms and the actual
  factorisation equation `(V ◁ phi) ≫ eval = proj ≫ epsilon`, plus
  `epsilon_epi : Epi epsilon`.

Deleting the sibling and letting the ref resolve to the library would
**downgrade** the block from a monoidal-category statement to a `Type`-level
one. That is why PR #5533 left it alone.

## The sibling is not clean either

`volume_form_is_nondegen (vff) : Epi vff.epsilon := vff.epsilon_epi` is a pure
field projection, which is why it sits in the vacuity ledger. Non-degeneracy is
independent of the factorisation, so `epsilon_epi` is a legitimate hypothesis
field and there is nothing to derive it from — the projection adds only a name.

## What would close it

Move the sibling's monoidal-category content into the library under the name
`volume_from_rigidity` (or retarget the ref to the sibling's own declaration),
drop the bare projection, and reconcile the two `simple`/`Epi` framings so the
block has one formalisation rather than two disagreeing ones.

## Round 51 Progress (PR #8206)

- [x] Unified `QOU/volume_from_rigidity.lean` and `quantum-observable-universes/volume-from-rigidity.lean`: added `VolumeFormFactorisation` + `volume_form_is_nondegen`, defined `exteriorSquareDim d = d * (d - 1) / 2` and proved `exteriorSquareDim_eq_one_iff : exteriorSquareDim d = 1 ↔ d = 2`, replaced self-assuming `claim_rank_eq_two` with `exterior_rank_eq_one` + `neg_involutive`, derived `volume_from_rigidity` and `symplectic_neg_phiDual_eq_phi`, and constructed `canonicalSymplecticSelfDualContext` on `ℤ × ℤ` (PR #8206, HEAD `aecfe3f528c442bfb5e105f53d801fa139604119`).
- [x] Verified 80-dps `mpmath` witness `round51-devacuify-6qbv.witness.json` (`allPassed: true`, `0` float64 values) and `0` findings across all 6 vacuity audits.
- [ ] Awaiting Merge Manager merge of PR #8206.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: The PR it cites (#8206) was closed unmerged. The block now lives as su2-volume-from-rigidity; the label in the title is renamed, so re-read the defect against that block.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Folded into P5: the rigidity route is replaced by the Poincare-polyhedron route for 4_1 and 5_2. Note the label is now su2-volume-from-rigidity. Revisit at P5 merge.

## 2026-12-15 — P5 delivered (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
P5 (#14934) gives Vol(4_1), Vol(5_2) via Poincare's polyhedron theorem, replacing the rigidity route for these knots. Revisit the label at merge.

## 2026-12-15 — second look (thread "Build a hyperbolic 3-space library in Lean")
Second look after P5 merged (#14934): correction to the earlier note. This bean is a mis-aimed `lean.ref` on a monoidal-category factorisation block (`volume-from-rigidity`), not a volume computation, so the Poincare-polyhedron route does not bear on it. Stays open; not hyperbolic-library work.


## 2026-12-20 — completed (EW lane drain, thread "Derive the electroweak triplet N12"); checked on origin/main
- One formalisation: `quantum-observable-universes/volume-from-rigidity.lean` now holds both `VolumeFormFactorisation` (monoidal category) and `SymplecticSelfDualContext` with `exterior_rank_eq_one` (the free `simple`/`claim_rank_eq_two` cartoon is gone; no `claim_rank_eq_two` anywhere on main).
- The ref no longer aims at the weaker one: `volume-from-rigidity.ts` lean.ref = `qou:QOU.volume_from_rigidity_conditional` (re-pointed 2026-12-18, hypotheses match the statement, RankNaturality n s 1).
- The bare projection is gone: `volume_form_is_nondegen` now derives `Epi ε` from the field `epsilon_iso : IsIso ε` (instance inference), not a copy of an `Epi` field.
