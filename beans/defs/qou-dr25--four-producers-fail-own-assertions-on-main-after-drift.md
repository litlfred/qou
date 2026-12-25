---
# qou-dr25
title: 'Four producers fail their own assertions on main after input drift (2 SM f29, heavy-isotope p-shell, phi_k reproduction)'
status: todo
type: bug
priority: normal
tags:
    - witness
    - compute-accuracy
created_at: 2026-12-25T15:49:52Z
updated_at: 2026-12-25T15:49:52Z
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
