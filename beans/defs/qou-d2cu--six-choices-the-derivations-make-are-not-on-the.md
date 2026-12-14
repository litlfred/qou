---
# qou-d2cu
$schema: bean/1.0.0
title: 'Six choices the derivations make are not on the N-table'
status: completed
type: task
priority: high
tags:
    - structural-gap-audit-2026-12-07
parent: qou-nt00
created_at: 2026-12-07T21:10:00Z
updated_at: 2026-12-14T23:46:29Z
---

Gaps 3, 7, 10, 11, 12 (undeclared choices). (1) 3D FCC placement of nucleons (A3≅D3 link via conj:wigner-su4-from-spin-isospin); (2) the Dirac lift of ι_ξ to spinors: orbital m=1, Levi-Civita m=½, Kosmann m=0 (docs/audits/2026-12-07-spinor-module-categorical-dirac.md §7); the Levi-Civita ½ matches N43(a) and deserves a preregistered check; (3) production shell spin-orbit C = −(q₀−1) vs N43's (q₀−1)/2; (4) the strong second-neighbour cutoff; (5) m_π as the only nuclear length (CAL-3, no q-identity ties m_π/m_e to q₀); (6) rank two (separate bean). Counted honestly the register is about 26 choices, not 20.

Done when each is derived or put to the owner on a card as a named choice; the ratchet conflict (count would rise) is raised on the same card.

Source: structural gap audit 2026-12-07 (thread "Audit QOU for remaining structural gaps"; doc https://claude.ai/artifact/P1Ajfn69jUYY4i5jsLomqk), read on main afc93dfbd. Owner 2026-12-07 21:02Z: "Make sure there's an agent dispatch to try to address these gaps and that they are in a milestone, one of the existing ones".

## 2026-12-14 — reconciled (milestone drain batch E, thread "Work the strangler and mass-formula beans", session https://claude.ai/code/session_01Qmmkt5DCoqzswwWafzPcYV)
Done when is met. Items 1–4 went to the owner on the card of 2026-12-07 22:10Z ("All three as recommended": N48 FCC placement, N49 contact locality, N43(a) restated as the Dirac-lift multiplier; register 19 → 21 admitted on the same card; owner-rulings row 2026-12-07). Applied in PR #13181 (merged 2026-12-11). Items 5 and 6 were already handled (N47, and N46 with rank two derived): docs/audits/2026-12-07-qou-d2cu-undeclared-choices.md §Items 5 and 6.
