---
thread: Strangle Čech/PL transcendental modules
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMKRCdC2HtEb9tQrNik9DVi1
state: done (batches merged; batch 7 not started)
updated: 2026-12-11T14:12Z
---
# Strangle Čech/PL transcendental modules

## Goal and state
This thread works bean qou-tnz4, the Čech/PL family of the per-theorem transcendental strangler. The work moves algebra out of `QOU/Transcendental` into `QOU/Core`, over a commutative ring, or over an ordered comm ring where signs matter. The old names and namespaces are kept. Each remaining module carries an `Archimedean step: T1|T2|T3 <decl>` marker.
- Six stacked batches are done. They move the Čech coefficient change, covers, simplicial H², nerve, colimit H¹, genus-4 and the split family to Core.
- The PL polygon library is restated over an ordered ring (`Polygon 𝕜 E`). Link positions, collinearity, index lemmas and vertex functions are in Core.
- Braid-word holonomy and the Hoefsmit 2×2 block are in Core.
- The eigenphase is now algebraic: `tr Mⁿ = Cₙ(tr M)`, with an eigenpair z + w = t, zw = 1. Carl asked for this at 01:17Z, msg cmsg_01CLiYvjTLE97k3bqmy2GDQM9X62xbB2HBfUogGBsD1vBd.
- Per-theorem debt went from about 8704 to about 8572 at the batch 5 head, measured on the base of the time.
- All six PRs merged into main by 2026-12-05 15:01Z. The S-MX rename PR #11742 was closed unmerged.

## Open PRs and branches
- None. #11546, #11553, #11625, #11642, #11653 and #11687 are merged.

## Next derivation step
Batch 7, from fresh main: move the CechSubdivCover lattice lemmas (tr_inf, tr_mono, tr_sup) and the CechEdgeSubdiv hw weights to Core. Before adding declarations under QOU.CentralExtension, check with the MathlibExt-namespace thread whether its rename is coming back.

## Waiting on Carl (cards and taps)
- None open.
- "Generalise PL to an ordered field" was applied through a coordinator relay under the standing rule, not Carl's own tap.

## Beans
- qou-tnz4 Čech/PL family (child of milestone qou-tnz0) — in progress.

## Notes for the next session
- Memory note: /channel_private/tnz4-cech-pl-strangler.md (recipe, traps).
- Admit reasons must be designed ones: a module moved across the boundary, or a detector widened.
- Pre-existing main growth in 4 KZMonodromy files is not ours.
- PLSampleGeom/PLParamBiLip are real inner-product geometry, so they are poor Core targets.
- Keep one archimedean statement per Transcendental module, because extra corollaries raise its debt.

## Branches
All tnz4 branches are merged; origin holds newer heads than this container, and there is nothing unpushed.
