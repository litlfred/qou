---
thread: Strangle Čech/PL transcendental modules
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMKRCdC2HtEb9tQrNik9DVi1
state: blocked
updated: 2026-12-05T09:10Z
---
# Strangle Čech/PL transcendental modules

## Goal and state
This thread works bean qou-tnz4, the Čech/PL family of the per-theorem transcendental strangler. The work moves algebra out of `QOU/Transcendental` into `QOU/Core`, over a commutative ring, or over an ordered comm ring where signs matter. The old names and namespaces are kept. Each remaining module carries an `Archimedean step: T1|T2|T3 <decl>` marker.
- Six stacked batches are done. They move the Čech coefficient change, covers, simplicial H², nerve, colimit H¹, genus-4 and the split family to Core.
- The PL polygon library is restated over an ordered ring (`Polygon 𝕜 E`). Link positions, collinearity, index lemmas and vertex functions are in Core.
- Braid-word holonomy and the Hoefsmit 2×2 block are in Core.
- The eigenphase is now algebraic: `tr Mⁿ = Cₙ(tr M)`, with an eigenpair z + w = t, zw = 1. Carl asked for this at 01:17Z, msg cmsg_01CLiYvjTLE97k3bqmy2GDQM9X62xbB2HBfUogGBsD1vBd.
- Per-theorem debt went from about 8704 to about 8572 at the batch 5 head, measured on the base of the time.
- The stack is on hold. Main's rename PR #11742 (QOU.CentralExtension → CentralExtension, by S-MX) must merge first.

## Open PRs and branches (stacked, merge in this order)
- litlfred/qou#11546 Čech batch 1 — on hold
  reset; cd ~/space_cats/qou && git fetch && git switch claude/tnz4-cech-pl-batch1 && git pull
- litlfred/qou#11553 batch 2 (LinkShape, ColimitH1, Genus4GaussBonnet) — on hold
  reset; cd ~/space_cats/qou && git fetch && git switch claude/tnz4-cech-pl-batch2 && git pull
- litlfred/qou#11625 batch 3 (PL over an ordered ring) — on hold
  reset; cd ~/space_cats/qou && git fetch && git switch claude/tnz4-pl-ordered-field && git pull
- litlfred/qou#11642 batch 4 (Core/PL LinkPositions, PlaneCollinear, PolygonIndex; admit +2) — on hold
  reset; cd ~/space_cats/qou && git fetch && git switch claude/tnz4-pl-core-batch4 && git pull
- litlfred/qou#11653 batch 5 (Core/Braid/StokesBoundary, Core/Cech/SplitFamily, Core/PL/VertexFunction; admit +3) — on hold
  reset; cd ~/space_cats/qou && git fetch && git switch claude/tnz4-batch5 && git pull
- litlfred/qou#11687 batch 6 (Core/Braid/Eigenpair; admit +3 inherited) — on hold
  reset; cd ~/space_cats/qou && git fetch && git switch claude/tnz4-batch6 && git pull

## Next derivation step
1. When #11742 merges, merge origin/main into claude/tnz4-cech-pl-batch1.
   - For QOU.lean conflicts, keep both import lists.
   - For baseline JSON conflicts, take the smaller number. Never raise a baseline: the classifier blocks it, so put drift in the admit line.
2. Rename `QOU.CentralExtension` → `CentralExtension` in the files the stack adds or edits, mainly QOU/Core/Cech/*.lean. Also rewrite `open` lines (use `open _root_.X` where needed).
3. Cascade the merges up to batch6 and rebuild the Core and downstream modules with `lean -o`.
4. Tell the merge thread (cmsg_01CLiYvjTLE97k3bqmy2GDQMPmdG3X45XPNUfYKNR3AYpZ) the stack is ready.
5. Then start batch 7: the CechSubdivCover lattice lemmas (tr_inf/mono/sup) and the CechEdgeSubdiv hw weights.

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
