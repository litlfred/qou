---
# qou-ibx1
$schema: bean/1.0.0
title: 'GAP: inner radiative box Delta_R^V needs model M_Z, m_A, C_Born, A_g (Y handled separately)'
status: todo
type: task
priority: normal
created_at: 2026-12-05T09:56:00Z
updated_at: 2026-12-05T10:30:00Z
parent: qou-2tzh
---

Opened on the owner's ask ("open bean", 2026-12-05 09:54Z) at the end of qou-serz (PR #11766).

State: Delta_R^V = (alpha/2pi)[3 ln(M_Z/m_p) + 6 Qbar ln(M_Z/m_A) + 2 C_Born + A_g] + rest.
The model fixes alpha/2pi and the log coefficients; 6 Qbar = 3Y is being derived in its own thread
(quark hypercharge Y = 1/3), not here. Lean: QOU/Transcendental/StandardModel/NeutronInnerRadiativeBox.lean,
InnerRadiativeBoxClass (no instance). Audit: docs/audits/2026-12-05-neutron-inner-gamma-w-box.md.

Open, independent of Y (each needs its own model object; importing any is fitting):
1. A model electroweak scale for M_Z (needs sin^2 theta_W running; sm8w_ewsb_vew_mh_mz_rg is 48 % off).
   Not v_weak by choice: swapping moves Delta_R^V by 0.0046 (deltaRV_scale_shift).
2. Nucleon elastic form factors (magnetic Sachs, axial) for C_Born; dipole masses are fitted in the literature.
3. The structure function F_3^(0) below 2 GeV^2 (Seng et al. 2018 eqs. 12-17) for A_g / m_A.
4. Axial delta_RC^lambda (Cirigliano et al. PRL 129 121801): same box with the axial current.
Also independent of Y (from qou-jbnv): Gram-inverse dual pairing of the axial operator on TL_3(q0)
as a g_A functional; pre-register before computing.

Done when: one of items 1-4 has a model object with a Lean statement, or a scope-(a)/(b) negative is recorded for it.

## 2026-12-05 note from the beta rate-law thread (qou-g0jn, PR #11810)
- Neutron phase-space factor now computed term by term: f = 1.688813 (model arm 1.688976); tau_n moves -0.016 %, so the tau_n miss is not in f. It sits in g_A, V_ud and the radiative factors; Delta_R^V is the largest open piece.
- When the tau_n producer is next changed, its literal f = 1.6887 can read neutron-phase-space-factor-probe.witness.json -> f_model.f_model.

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d: every PR this item cites is closed (merged or superseded), and nothing landed since its last entry that settles the open part. Status stays todo; no claim taken.
