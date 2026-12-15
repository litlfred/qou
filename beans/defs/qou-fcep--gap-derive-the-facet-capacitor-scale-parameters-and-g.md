---
# qou-fcep
$schema: bean/1.0.0
title: 'GAP: derive the facet-capacitor scale parameters ε and g'
status: completed
type: task
priority: normal
tags:
    - binding
    - capacitor
created_at: 2026-12-05T22:15:00Z
updated_at: 2026-12-15T11:55:30Z
parent: qou-10v9
---

The user wants the facet-capacitor scale parameters ε and g derived, not fixed by hand. This bean stays open until they are.

Status (coordinator note, 2026-12-05 22:12Z; PR 12230): 0 hits in 48 preregistered trials. ε and g, together with the charge unit, are one free datum. They can be fixed only by a named premise ("one strand quantum stores E0"), and that premise would be labelled a Reading, not a derivation. Do not wire it as Derived.

Task: derive ε and g from corpus objects, or rule out a route with an explicit (a)/(b) scope. Literature first. Report negatives honestly; no fitting.

Origin: the capacitor thread had no beans CLI in its container, so this bean was opened from the handoff thread.

Try result (capacitor thread, 2026-12-05 22:50Z): g is not free in the discrete-exterior-calculus reading. With plates at the circumcentres of the two cells (premise D, a Reading), g(tet-oct) = sqrt6/4 a, g(tet-tet) = sqrt6/6 a, and area/g reproduces C = a/sqrt2 and 3a/(2 sqrt2), ratio 2/3 (sympy, exact; probe computations/probes/facet_capacitor/dec_gap_probe.py, audit Addendum 4, PR in review). Still free: epsilon (the Hodge material constant), the hinge cut-off delta, and the unit of potential or charge for forces. Corpus premises for epsilon (unit-charge energy E0 or h E0) gave 0 hits in 48 trials. Bean stays todo.

Update (capacitor thread, 2026-12-05 23:05Z): q-deformed plate ratios (10 preregistered q-number / Kennelly-weight expressions of the geometric 2/3) do not reach the contact-share candidates z_D or 1/2: 0 hits within 1 % in 9 trials (probe qplate_probe.py, audit Addendum 5). Scope (a). Does not touch epsilon, delta or the force unit.



## 2026-12-15 — reconciled (completed) in the milestone-backlog drain round 2 (qou-sfms, batch compute-binding)
Settled by owner ruling 2026-12-07 (docs/coordination/owner-rulings.md, 'The facet-capacitor permittivity ε is settled by a formal no-go only'): energies and forces are invariant under (ε, Q²) ↦ (sε, sQ²), so ε is fixed only with a named charge unit (QOU/Core/FacetCapacitorScale.lean, PR #12605 merged 8fb247d14f). g is fixed by the circumcentre premise D, recorded as a Reading (PR #12230 merged). The 'one strand quantum stores E₀' premise is not wired, per the ruling.
Thread: Reconcile the compute and accuracy backlog (session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua).
