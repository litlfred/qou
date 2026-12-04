---
# qou-serz
title: 'Research: derive the inner gamma-W box (Delta_R^V) and axial delta_RC^lambda from the B3(C) weak vertex'
status: todo
type: task
created_at: 2026-12-04T13:38:29Z
updated_at: 2026-12-04T13:38:29Z
parent: qou-2tzh
---

Lead from qou-j0m5 (owner: "Pursue leads", 2026-12-04). Related: qou-jbnv (one B3(C) radiative factor for Ft and tau_n).

What is done (PR pending): the OUTER correction is model-side. neutron_outer_rc_and_ft_ratio_probe.py computes Sirlin's g(E,E_m) with the model alpha and recoil endpoint; spectrum average (alpha/2pi) gbar = 0.015035062 (CMS 2019 eq. 17: 0.015035). Lean: QOU/StandardModel/NeutronOuterRadiativeCorrection.lean states it as OuterRadiativeDressingClass (no instance) and proves the tau_n/Ft ratio is free of |V_ud| and Delta_in (rate_ratio_eq).

What is open (this bean):
1. Inner Delta_R^V = 0.02467(27) (PDG 2024 eq. 67.4): short-distance (alpha/2pi)(3 ln(M_Z/m_p) + ...) plus the gamma-W box C_Born + hadronic part. No B3(C) object for the box exists in the corpus (grep: no weak-vertex photon-exchange factor). Importing the number is fitting (qou-jbnv).
2. Axial delta_RC^lambda in [1.4, 2.6] % (Cirigliano et al. PRL 129 121801, eqs. 12-15): the correction that separates physical lambda from QCD g_A. Same box structure with the axial current.
Literature first: Seng-Gorchtein-Patel-Ramsey-Musolf 2018 (dispersive box), Cirigliano et al. 2022/2023 EFT, Hayen 2021.
Done when: a Lean class states the box identification (no instance), and a probe evaluates the model-side box, or a scope-(a) negative is recorded.
