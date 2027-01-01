---
# qou-raqp
$schema: bean/1.0.0
title: 'quantum-ideal-gas-law: derive the V-dependent boundary term for the q-anomaly correction'
status: todo
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:52Z
updated_at: 2026-12-28T05:08:41Z
parent: qou-uisz
---

prop:quantum-ideal-gas-law now proves P_qV_q = N T_q and states the corrected form N T_q(1 + ħ_q^2⟨S_q⟩/[2]_q) as expected but unproved: a V-independent shift of ln z_q drops out of ∂F/∂V. Derive a V_q-dependent boundary contribution from d_q^2 ≠ 0 at ∂U with volume derivative N T_q ħ_q^2⟨S_q⟩/([2]_q V_q), or mark the correction as conjectural in hydrogen-partition-function, stat-mech-computational-horizon and the other blocks that quote it.

From the narrative-proof owner-items pass, 2026-11-29.



## 2026-12-28 03:41Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations' (session_01Qmmkt6dpvByZmfxNxuzADw).



# qou-raqp: PR 21179 merged; bean stays open on the conjecture
- Proved (QOU/Information/SiteCountPowerLaw.lean, prop:site-count-power-law): a polynomial site count f with U f' = (1+c) f is a U^d, 1+c = d. So no count of sites, boundary sites included, gives a constant non-integer correction to PV = NT.
- The correction ħ²⟨S^ex⟩/[2] stays a conjecture in prop:quantum-ideal-gas-law. Every quoting block links the obstruction. Closing the bean needs a mechanism other than site counting, or retiring the conjecture (owner's call).

## 2026-12-28 05:09Z
litlfred/qou#21179 merged. It proves that a site count with U f′ = (1+c) f is a single monomial, so no site count gives the corrected gas law. The blocks that quote the law are relabelled. The bean stays open on the conjecture itself. Claim released.
