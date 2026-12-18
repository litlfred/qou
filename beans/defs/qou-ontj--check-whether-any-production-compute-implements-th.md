---
# qou-ontj
$schema: bean/1.0.0
title: 'Check whether any production compute implements the defective EM decomposition (start: predicted-spectra/stable-nucleus-valley stable-(Z,N) selection)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T13:05:18Z
updated_at: 2026-12-15T12:57:21Z
parent: qou-v2om
---

- **Round 87 (`https://github.com/litlfred/qou/pull/8401`, head `e8b8112ae090b9f21e8140c9696e25d7da0297c6`)**: Formalized theorem + 80-dps witness (`status: in-progress`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-12-15 — answered: no production compute implements it (milestone drain qou-sfms, round 2, batch compute-binding)
Checked on main 088284e8f4. (1) coulomb-charge.md now states the corrected split: ½(n₊−n₋)(q+q⁻¹) symmetric + ½(n₊+n₋)(q−q⁻¹) antisymmetric. (2) The production Coulomb term, b_over_a_evaluator.coulomb_b_over_a_mev, is the standard (3/5)αħc Z(Z−1)/R and uses no braid split. (3) stable-nucleus-valley has no producer computing the split. (4) A grep over computations/ (n₊ ± n₋ with q ± q⁻¹, E_cross, coulomb) finds the old split only in the exploratory probe computations/probes/coulomb_charge_is_linear_in_z_probe.py, which quotes it; PR https://github.com/litlfred/qou/pull/14675 (issue #14673) marks that premise superseded. The content blocks named in audit §3.2 (crossing-energy-intro, skein-crossing-asymmetry, torus-hopf-stability-proof, stable-nucleus-valley, strangelet-crossing-energy-proof) are content, not compute, and are outside this bean.
