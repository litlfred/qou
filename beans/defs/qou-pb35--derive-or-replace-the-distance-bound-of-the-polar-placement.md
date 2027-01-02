---
# qou-pb35
$schema: bean/1.0.0
title: 'Derive or replace the distance bound 135 of the polar placement'
status: in-progress
type: task
priority: normal
created_at: 2027-01-01T23:25:00Z
updated_at: 2027-01-02T01:31:00Z
parent: qou-8lxd
targets:
    - 'def:prolate-fcc-quadrupole-wkb'
---

The polar placement needs a distance bound (prop:polar-placement-needs-bound). The code uses 135, which is a choice, and the deformation at A = 234 runs from 0.154 (bound 99) through 0.289 (135) to 1.218 (none). Goal: derive a bound from the model, or show that none is forced. Never choose a bound by its miss. Summary: docs/audits/2027-01-01-four-selected-nuclear-choices.md.

2027-01-02: taken by the thread "Derive the selected choices" (https://claude.ai/code/project/chan_01CLiYvjTLE97k3bqmy2GDQM?thread=cmsg_01CLiYvjTLE97k3bqmy2GDQMKRB9gKKDGCygQsZtXMKte1), branch claude/prolate-lithium-choices-2027-01-02, Lean QOU.Nuclear.PolarBoundFree: no bound is singled out.
