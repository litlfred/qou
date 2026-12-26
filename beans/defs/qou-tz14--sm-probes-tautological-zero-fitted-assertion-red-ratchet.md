---
# qou-tz14
$schema: bean/1.0.0
title: 'SM probes: tautological "zero_fitted_parameters" assertion turns the tautological-assertion ratchet red'
status: completed
type: bug
priority: high
tags:
    - witness
    - compute-accuracy
    - standard-model
created_at: 2026-12-25T14:08:59Z
updated_at: 2026-12-25T15:51:04Z
parent: qou-5vkl
related:
    - qou-26f2
---

Filed by thread "Drain work items on epics" (Dec 25 2026), for the Standard Model probe swarm (strangler F23 and sm(gap9) wave PRs, e.g. #19120).

## Problem
On main c111686de3, `scripts/tautological-assertion-census.py` counts 25 tautological assertions, but the ratchet in `scripts/precision-gates.sh` line 230 is `--max 11`, so the gate is red on main. 14 of the 25 sites are one templated assertion in `computations/standard_model/`:

```python
wb.add_assertion("zero_fitted_parameters_and_no_arm_selection", "0", "0", "0", "fitted_parameters", ...)
```

computed and expected are the same literal, so the assertion can never fail and checks nothing. Each file already records the fact with `wb.add_parameter("fitted_parameters", 0)`.

Files:
- b_meson_sin2beta_and_unitarity_triangle_bridge_probe.py
- b_to_d_dstar_lfu_ratios_and_vub_vcb_probe.py
- charm_d0_mixing_double_gim_and_uspin_cp_probe.py
- ckm_row_unitarity_w_two_and_d_semileptonic_probe.py
- hqe_b_and_c_hadron_lifetime_hierarchy_probe.py
- kaon_epsprime_delta_i_half_and_vus_bridge_probe.py
- kl_mumu_unitarity_and_gim_fcnc_bridge_probe.py
- leptonic_tau_mu_universality_and_lifetime_probe.py
- pseudoscalar_leptonic_helicity_suppression_probe.py
- qou_cloudy_bag_hqet_isgur_wise_and_kaon_rg_probe.py
- qou_substrate_flavor_chiral_continuum_bridge_probe.py
- radiative_pion_decay_and_michel_parameters_bridge_probe.py
- rare_bs_mumu_and_b_to_xs_gamma_fcnc_probe.py
- rare_kaon_golden_modes_and_grossman_nir_probe.py

## Fix
Drop the assertion and keep `wb.add_parameter("fitted_parameters", 0)`. If a checked count is wanted, compute it from a declared inputs list (for example `computed=str(len(FITTED_INPUTS))`). Then re-run each producer and commit the script first and the witness second. New SM probes should not copy the template line.

## Done when
`python3 scripts/tautological-assertion-census.py --max 11` passes on main, or a lower bound passes if other sites have drained by then, and no `computations/standard_model/` probe carries the literal-equal assertion.

## Claim note
Thread "Drain work items on epics" is leaving these files alone until the in-flight SM PRs merge. If the gate is still red then and nobody has claimed this bean, that thread takes it.

## 2026-12-25 15:45Z — claimed (thread "Drain work items on epics")
No open PR touches the flagged files (the 8 open SM PRs add new probes without the template). The census on main 0efa0ec19c is 22, with 18 SM sites: the 14 template sites plus 4 in uq_gl5_klein_group_and_premise_b_audit (2) and topdown_symbolic_proton_mass_ratio (2). Taking all 18.

## 2026-12-25 16:10Z — PR #19317 (ready)
16 SM sites fixed: 12 template assertions dropped, 2 uq_gl5 compliance statements moved to data, and 2 topdown assertions now computed. Census 22 -> 6, ratchet --max 11 -> 6 (green). Not touched: kl_mumu_unitarity_and_gim_fcnc_bridge and radiative_pion_decay_and_michel_parameters_bridge. Both now fail an f29 substrate assertion on main (f29_wave18_substrate_two_photon_unitarity_bridge_cross_certified and f29_wave9_substrate_michel_va_and_custodial_wr_match_below_1e_80), so their 2 template sites wait for that fix. Close this bean when #19317 merges and the f29 failures are filed or fixed.

## 2026-12-25 — completed (thread "Drain work items on epics")
PR #19317 merged at 15:50Z. The ratchet is green on main: census 6, bound --max 6. The 2 remaining SM template sites, kl_mumu and radiative_pion, move to qou-dr25: drop them once their f29 failures are fixed.
