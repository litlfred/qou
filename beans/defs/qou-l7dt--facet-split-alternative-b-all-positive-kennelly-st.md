---
# qou-l7dt
$schema: bean/1.0.0
title: 'Facet split alternative B: all-positive Kennelly star with assigned area shares'
status: todo
type: task
priority: normal
created_at: 2026-12-03T22:18:15Z
updated_at: 2026-12-14T23:38:49Z
parent: qou-10v9
---

Alternative kept open by owner ruling 2026-12-03 (option A adopted for now: signed cotangent split, positivity in per-triangle energy). B: use the all-positive Kennelly star for the network and assign each child its area fraction of the parent energy as a fixed rule. Known: star_share_const (FacetStellarCotan.lean) proves no child's own legs give an area share for every field unless weights are equal, so B makes the area split a convention. Work if picked up: a short Lean lemma stating the assigned-share energy decomposition and its sum, plus a reading paragraph. Recorded in facet-stellar-area-split-reading.md 'Alternatives kept open'. PR #11122.

## 2026-12-04 note
Re-checked in issue #11170: nothing new; star_share_const still makes B an assigned-share convention. Left open.
