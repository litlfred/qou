---
# qou-ef87
$schema: bean/1.0.0
title: 'Pathway A1 way back: derive the anchor q*Lambda_D = m_p, and prove or drop the A3 double-counting claim'
status: todo
type: task
priority: high
tags:
    - accuracy
    - selected
    - derivation-gap
    - neutron-proton
    - unstaffed
parent: qou-ef00
related: [qou-y4ay, qou-b090]
created_at: 2026-12-31T23:50:00Z
updated_at: 2026-12-31T23:50:00Z
---

Owner card tap 2026-12-31 (relayed), verbatim: *"A Selected, with a way back (Recommended)"* ("Label it 'Selected' now, and open one work item to derive its key assumption (the length scale tied to the proton mass). If that is proved, the label can go back. No number moves.").

Audit: `docs/audits/2026-12-31-pathway-a1-obstruction-check.md` (PR #22297). The Pathway A1 neutron-proton rows read Selected: A1 was the closest of five pathways scored on 2026-12-09, and the reasons against the other four were written on 2026-12-24 and are not independent.

**Two things to settle.**
1. **Derive the anchor.** `q * Λ_D = m_p` (the dipole scale tied to the proton mass) is a hypothesis of `sachs_dipole_radius_reeb_lock` and of every theorem built on it in `QOU.StandardModel.NPTwoSectorPathwayA`. Derive it from the model's own objects, with a non-vacuous Lean statement, or show why the four-Compton radius is excluded without assuming A1.
2. **A3.** Prove that the quadrupole hyperfine term is already contained in the Walker–Loud Cottingham integral (the double-counting claim), or drop the claim. Today the Lean (`pathwayA3_overshoot_obstruction`) says only that A3 is lower than A1.

**Reopening rule.** The label is reopened only if both are proved without the measured split or the neutron mass as a hypothesis or input. A reason that uses `5 * m_e < 2 * dm_net` (the measured split, as in `bare_qcd_isospin_lower_bound`) does not count. The sign of m_n - m_p may be used as a yes/no observation (owner ruling 2026-12-11), not its size.

Also open: the B reason as written rules out Borromean strong plus Walker–Loud EM, which is not the B1/B2 pathway scored on 2026-12-09.

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first (Cottingham; Walker-Loud, Carlson, Miller; Gasser, Leutwyler, Rusetsky). The Cottingham and Foldy–Darwin formulas are imported, so the rows are also candidates for External formula.

2026-12-31: filed by the scorecard-audit session (session_01EucfRoPjLK5N2ghvXT4GRo).
