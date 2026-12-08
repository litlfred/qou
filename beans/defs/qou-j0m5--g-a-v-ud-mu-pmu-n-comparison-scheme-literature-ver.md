---
# qou-j0m5
$schema: bean/1.0.0
title: 'g_A / V_ud / mu_p/mu_n comparison scheme: literature verdict'
status: completed
type: task
priority: normal
created_at: 2026-12-04T09:49:27Z
updated_at: 2026-12-05T01:04:11Z
parent: qou-2tzh
---

Thread: Settle g_A and V_ud comparison (project thread cmsg_011bkBLBMGfXd4kzKFRJBWKu4KiuhaFnPXKhV5dggwE8wg). Campaign epic qou-2tzh; related qou-jbnv (no imported Delta_R in the model).

## Literature first (2026-12-04)
- Cirigliano, de Vries, Hayen, Mereghetti, Walker-Loud, PRL 129 (2022) 121801, arXiv:2202.10439, eq. (12)-(15): the measured lambda = g_A^QCD (1 + delta_RC^(lambda)), delta_RC^(lambda) in {1.4, 2.6}e-2. Lattice g_A must not be compared to lambda without removing it.
- FLAG 2024 (arXiv:2411.04268, Table 3): g_A^{u-d} = 1.263(10) Nf=2+1+1, 1.265(20) Nf=2+1. CalLat (Chang et al. Nature 558 (2018) 91): 1.271(13).
- Czarnecki-Marciano-Sirlin PRL 120 (2018) 202002, arXiv:1802.01804, eq. (1)-(2): 1/tau_n = G_mu^2|V_ud|^2 m_e^5 (1+3 g_A^2)(1+RC) f/(2 pi^3), RC = +0.03886(38), f = 1.6887; |V_ud|^2 tau_n (1+3 g_A^2) = 4908.6(1.9) s.
- PDG 2020 Vud/Vus review eq. (66.3)-(66.21): |V_ud|^2 = 0.97148(20)/(1+Delta_R^V), Delta_R^V = 0.02467(22); |V_us| = 0.2245(8); first row 0.9985(5). Hardy-Towner 2020: |V_ud| = 0.97373(31).

## Recomputed at the proton q0 = 1.10997858275 (mpmath 50 dps)
g_A^(0) = 1.254504 (G_ax = 5/3 times d = [3]/[2]^2 = 0.752702).
| target | value | rel | pull |
|---|---|---|---|
| lambda (PDG, includes EW RC) | 1.2754(13) | -1.64 % | -16.1 sigma |
| FLAG24 2+1+1 (QCD only) | 1.263(10) | -0.67 % | -0.85 sigma |
| FLAG24 2+1 | 1.265(20) | -0.83 % | -0.52 sigma |
| CalLat 2018 | 1.271(13) | -1.30 % | -1.27 sigma |
| lambda / (1+delta_RC), delta 1.4..2.6 % | 1.2578..1.2431 | -0.26..+0.92 % | inside band |

|V_ud| = 0.979060, |V_us| = 0.203573 (Cayley unitarity exact).
- vs superallowed 0.97373(31) (RC-corrected, the scheme unitarity is stated in): +0.55 %, +17.2 sigma.
- vs V_ud sqrt(1+Delta_R^V) = 0.98561 (inner RC put back): -0.66 %. vs sqrt(1+RC_n) = 0.99247: -1.35 %. No scheme closes it.
- |V_us| vs 0.2245(8): -9.32 %, -26 sigma. The V_ud row is the Cabibbo angle missing; radiative corrections to K_l3 are ~1 %, so no scheme choice touches this.

mu_p/mu_n: model G_mag = 3 - 4/[3] = 1.685813, ratio -1.492922 (-2.26 %). G implied by the measured ratio: 1.782930. G implied by g_A: 1.69443 on lambda, 1.67795 on FLAG 2+1+1, 1.6510..1.6710 on the RC-stripped band. Moving g_A to the QCD scheme WIDENS the both_close_iff gap (0.088 -> 0.105..0.132). Note the model itself uses G = 5/3 on the axial row and 1.6858 on the magnetic row, so the two rows already do not share one G.

tau_n consequence (Reading, comparison side only): the probe's tau_n = G_F^2 m_e^5 |V_ud|^2 (1+3 g_A^2) f_C / (2 pi^3 hbar) has no (1+RC) and no delta_RC^lambda. If g_A^(0) is read as g_A^QCD and the CMS RC is applied, tau_n^{f_C} = 929.82 s becomes 874.7 / 866.2 / 857.8 s for delta = 1.4 / 2.0 / 2.6 % (-0.42 / -1.39 / -2.35 % vs 878.4 s); with RC only, 895.0 s (+1.89 %). RC and delta are SM theory numbers, not derived from the corpus, so per qou-jbnv this cannot become a scored row; it is a statement about which scheme the comparison is in.

## Verdict
- g_A: scheme-consistent comparison is QCD-only g_A (lattice), since the model has no electroweak radiative content. There the row is -0.67 % / -0.85 sigma (FLAG 2+1+1), not -1.64 % / -16 sigma. Status: Reading (the scheme assignment is a reading, not derived).
- V_ud: compared correctly already. The miss is real and is a Cabibbo-angle miss (V_us -9.3 %).
- mu_p/mu_n: no scheme issue; the shared-G tension gets worse in the QCD scheme.

## Next (owner decisions; scorecard/ACCURACY change needs owner OK)
1. Rescore the g_A row against FLAG 2024 2+1+1 with a Reading label, keeping lambda as a second column.
2. Retitle the V_ud row as the Cabibbo-angle miss and add |V_us|.
3. Leave tau_n scored as is; record the scheme note.


2026-12-04 leads: outer correction probe done (0.015035062 vs CMS 0.015035; tau_n 929.82 -> 916.04 s, +4.29 %). tau_n/Ft ratio: lambda_eff 1.276393, model (1+3g^2) -2.82 % (z -34) since ratio keeps delta_RC^lambda. Lean class OuterRadiativeDressingClass written (compile check running). Inner box + axial RC split to qou-serz.


2026-12-04 13:58Z owner card: wire outer correction Conditional. Done in PR #11279 (8aab8ad75): row tau_n^{f_C,out} 916.04 s, +4.29 %.


2026-12-05: PR #11279 merged 2026-12-04 16:22Z. Follow-up research is qou-serz.
