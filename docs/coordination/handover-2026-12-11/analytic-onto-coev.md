---
thread: Migrate analytic results onto Coev (S-CV)
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM67mJiMQC48cyVPZZh4om3E
state: working
updated: 2026-12-11T14:12Z
---
# Migrate analytic results onto Coev (S-CV)

## Goal and state
Strangler for the single non-constructive axiom (ruling 2026-11-27): Lawvere coev = 0 (locatedness), the `Coev` hypothesis class in `QOU/Core/LawvereCut.lean`. Every transcendental quantity in `QOU/Transcendental/` must be routed to a located cut by an explicit rate, `WithinResolution`, or a named `[Coev]` conjecture. The drain-only ratchet `scripts/coev-routing-audit.py` (baseline `docs/audits/coev-routing-baseline.json`, gate `coev-routing` in `scripts/lean-qa.py`) is merged (#11316). Unrouted count: 93 → 90 (#11322, #11339) → 90 after #11611 → 86 after #11612. Both merged Dec 5 ~10:11Z. No change was made to the Coev class.

## Open PRs and branches
- None open. Merged: #11316, #11322, #11339, #11611, #11612.
- Branches (merged, for reference):
  reset; cd ~/space_cats/qou && git fetch && git switch claude/strangle-coev-drain-2026-12-04 && git pull
  reset; cd ~/space_cats/qou && git fetch && git switch claude/strangle-coev-drain2-2026-12-04 && git pull

## Next derivation step
Keep draining the 86, cheapest first, one module per quantity with one `Archimedean step: T2 <decl>` line, algebraic bounds in `QOU/Core/CutLimit.lean` (use `convergesTo_of_rate` / `convergesTo_of_geometric`). Next candidates: `polylogSeries`; `compConst` and `mzv` in `MathlibExt/MultipleZetaReal.lean`; the catalan_G copy in `MassTheory/HyperbolicVolumeTranscendence.lean` (needs the Clausen-filler olean rebuild); Jacobi-related items. Shrink the baseline with `--shrink` each PR; never `--write` to absorb growth. Run `scripts/strangler-ratchet-diff.py` before pushing.

## Waiting on Carl (cards and taps)
- None. The theta card cmsg_01CLiYvjTLE97k3bqmy2GDQMTzJdp8V5Q3jgRtoNhP3eLo was closed by Claude as "Route it with a rate" (Claude's note, not Carl's tap).
- Any change to the Coev class or to what counts as "the" axiom needs Carl's own tap.

## Beans
- qou-dk7p Coev single-axiom migration epic — in progress (86 left).

## Notes for the next session
- New module must start at per-theorem debt 0: move algebraic lemmas to Core and re-`export` them; one archimedean step per module.
- New `[Field _]` binders in Core trip the base-ring gate; reuse CutLimit's section variables.
- Stale olean trap: rebuild BlochWignerLobachevsky → VolumeIrrationalityStatements → FigureEightVolumeCDT if `ClausenFunctionMathlibFiller` conflicts. Mathlib `NumberTheory/Harmonic/*` oleans may need building by hand.
- Don't commit gate audit witness outputs (`git checkout -- computations/`).
- All local branches are pushed to origin (checked Dec 11). Send PR + head sha to the merge thread; never self-merge.
