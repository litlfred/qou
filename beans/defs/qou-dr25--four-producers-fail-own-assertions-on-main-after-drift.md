---
# qou-dr25
$schema: bean/1.0.0
title: 'Four producers fail their own assertions on main after input drift (2 SM f29, heavy-isotope p-shell, phi_k reproduction)'
status: completed
type: bug
priority: normal
tags:
    - witness
    - compute-accuracy
created_at: 2026-12-25T15:49:52Z
updated_at: 2026-12-27T15:00:00Z
parent: qou-5vkl
related:
    - qou-tz14
    - qou-26f2
---

Found by thread "Drain work items on epics" (Dec 25 2026) while re-running producers for qou-26f2 and qou-tz14. These producers ran on main 0efa0ec19c at the precision recorded in their committed witness. Each committed witness still says passed, so the drift is hidden until somebody re-runs the producer.

| producer | assertion that now fails | note |
|---|---|---|
| computations/standard_model/kl_mumu_unitarity_and_gim_fcnc_bridge_probe.py | f29_wave18_substrate_two_photon_unitarity_bridge_cross_certified | SM swarm (Anti-gravity) |
| computations/standard_model/radiative_pion_decay_and_michel_parameters_bridge_probe.py | f29_wave9_substrate_michel_va_and_custodial_wr_match_below_1e_80 | SM swarm (Anti-gravity) |
| computations/probes/heavy_isotope_binding_error_anatomy.py | model_lacks_the_pshell_dip | variance ratio exp/model over A=4..16 is now 2.497, against a threshold of 3: the binding model now varies more than when the probe was written |
| computations/probes/phi_k_weight_family_discriminator.py | reproduces_committed_producer_under_dq2_over_D2 | no longer reproduces fr_pullback_k3_test to < 1e-13 |

## Done when
For each producer, either the cause is found and the producer is fixed with its witness regenerated, or the assertion is restated with the owner's consent (a model change, not a chore). After that, the two SM files can also drop their templated zero_fitted assertion, which is qou-tz14's remainder.

## 2026-12-25 17:30Z — causes found (thread "Drain work items on epics")
- **phi_k** (stale reader, the claim holds). Since PR 6771 (qou-oots), fr_pullback_k3_test reports two weight arms, and its top-level rows are the Molien arm. The probe compared its d_q²/D² sweep against those rows. Fix: read weight_family_arms.dimq2_selfnorm. It then agrees to ~1e-50 and 8/8 pass. PR #19353 (ready).
- **kl_mumu** (stale upstream witness, the claim holds). PR 19185 (commit 179315d5de, 11:58Z) restamped the EW witness with the full-precision q0 pin, which moves M_W etc. at ~1e-15. That came after qou-substrate-rare-kaon-and-recombination-bridge was stamped (10:06Z). Regenerating that substrate witness, then kl_mumu, gives all pass (checked locally, not committed).
- **radiative_pion** (stale upstream witness plus a broken producer upstream). Same EW restamp. The upstream qou_substrate_chiral_anomaly_and_michel_bridge_probe.py crashes on main with KeyError 'witten_veneziano_and_eta_etap_nonet': PR 19149 (F29 Wave 13) renamed that section of strong-cp-and-eta-prime-anomaly-bridge.witness.json to 'u1a_topological_anomaly_and_eta_etap_nonet', with the same keys. Four more readers still use the old name: abj_anomaly_wzw_two_photon_decays_probe, vector_meson_leptonic_radiative_and_ksrf_probe, thermal_freeze_out_and_strong_cp_cosmology_bridge_probe (2 sites) and qou_kaon_bag_parameter_bk_and_topological_bridge_probe. PR 19190 fixed one reader, pseudoscalar_hlbl. Fix: read the new key, then regenerate in order: substrate chiral, then radiative_pion. These are F29 (the N/F-table swarm), so they are left to them.
- **heavy_isotope** (the claim no longer holds). The production binding table changed twice: PR 10208 (Nov 28, 3D tetrahedral alpha-simplex) took D from 2.2488 to 2.1023 MeV, and PR 11751 (Dec 5, per-state Q_β reading) took it to 2.2602 MeV. The model's 4He→6Li B/A fall went from 0.21 to 0.48 MeV/A, so the variance ratio exp/model over A=4..16 fell from 5.92 to 2.50, below the probe's threshold of 3. The model now carries part of the p-shell dip. The probe's diagnosis is of the Aug 30 model. Owner card for what to do with it.

## 2026-12-25 16:15Z
PR #19353 (phi_k) merged. Left: heavy_isotope (owner card) and the F29 pair (for the F-table swarm).

## 2026-12-25 17:55Z
heavy_isotope: owner card tap 17:30Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM4jT4qiYWDCeTHM8gbq1WWL) chose "Retire it to fsh-guts". Copied to fsh-guts/retired-probes/probes/ (bee33e23de); removal is PR #19429 (ready). Once it merges, only the F29 pair (kl_mumu, radiative_pion) is left, for the F-table swarm.

## 2026-12-25 19:45Z
PR #19429 (heavy_isotope retired to fsh-guts, owner tap 17:30Z) merged 17:50Z. Remaining: the two F29 producers (kl_mumu, radiative_pion), left to the N/F-table swarm.

## 2026-12-26 claimed (thread "Diagonalise the ΔN=2 deformed oscillator")
The F-table swarm is stopped, so the F29 pair is free. Taking kl_mumu and radiative_pion: rename the stale 'witten_veneziano_and_eta_etap_nonet' readers to 'u1a_topological_anomaly_and_eta_etap_nonet', then regenerate the substrate witnesses and the two producers in order. Check that no claim moves beyond the EW restamp's ~1e-15.

## 2026-12-26 F29 pair fixed: PR #19846 (ready)
Four stale readers were moved to the renamed section. Regenerated in order: substrate rare-kaon, then kl_mumu; substrate chiral-anomaly, then radiative_pion; plus abj, kaon bag and vector-meson. Every assertion passes, and the values move ≤ 6.3e-15 relative. Close this bean when #19846 merges. qou-tz14's remainder (dropping the templated zero_fitted assertion in the two SM files) is still open.


## 2026-12-27T15:00:00Z (thread "Drain stability beans, slice 5 of 5", status-lag pass for qou-y48h)
Closed: its own condition is met. PR #19846 (the F29 pair, kl_mumu and radiative_pion) merged 2026-12-26 18:02Z. The other two producers were settled earlier: phi_k by PR #19353 (merged 2026-12-25) and heavy_isotope retired to fsh-guts on the owner's tap (PR #19429, merged 2026-12-25 17:50Z). qou-tz14, which held the templated zero_fitted remainder, is already completed.
