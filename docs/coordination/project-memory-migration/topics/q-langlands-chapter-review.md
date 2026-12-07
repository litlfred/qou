---
name: q-langlands-chapter-review
description: q-geometric-langlands chapter review (2026-12-03), its move to the speculations paper (#11014) and Lean cleanup (#11018)
metadata:
  type: project
  modified: 2026-12-03T16:50:00Z
---
Review: /mnt/project-files/q-langlands-review/review.md. Chapter has no Langlands result; 8 math errors.
Owner tapped "Move whole chapter to speculations" (2026-12-03). Done in PR #11014 (issue #11011): chapter now folio/speculative-open-problems/q-geometric-langlands/. MEQOU Volume III is now just "Bring's Surface".
Lean cleanup PR #11018 (issue #11017), merged 2026-12-03: vacuous QGeometricLanglandsConjecture class + 2 projections removed (conj block has no lean.ref), QFlatConnection.total_curvature tautology removed, false docstrings fixed, six `def X := trivial` siblings re-export library structures (q-local-system/q-flat-connection now point at route-2 QOU.QLanglands.QDifferenceConnection from the For-mathematicians thread).
Route-2 prose repair (q0 as q-difference parameter) is owned by the For-mathematicians thread.
"Tao prime invariants" work: not found in corpus.
