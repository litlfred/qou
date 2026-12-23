---
# qou-rpl3
$schema: bean/1.0.0
title: Three beta probes no longer reproduce the production B_pred they copy
status: completed
type: bug
priority: normal
tags:
    - stabilization
created_at: 2026-12-22T22:15:00Z
updated_at: 2026-12-23T10:01:00Z
parent: qou-agvb
---

beta_conversion_strong_split_probe, mirror_placement_probe and error_attribution_probe rebuild the production binding B_pred from its pieces, and each one checks that the pieces add up to production. On main the check fails:
- beta-conversion-strong-split: the identity is off by 5.405 MeV, against a tolerance of 1e-5.
- mirror-placement: off by 73.42 MeV.
- error-attribution: reproduces_production_B_pred is false.

Production changed underneath them: the site-sum Coulomb (owner card 2026-12-07, #12889) and the shell-term Richardson extrapolation (owner card 2026-12-11). Update each probe's copy of the formula, preferably by importing the production pieces instead of copying them. Then re-run and refresh the witnesses, and re-read the audits that cite them (2026-12-05-beta-conversion-strong-split, 2026-12-04-error-attribution, 2026-12-04-layer-fold-error-attribution).

Owner card 2026-12-22 ("Refresh, work items for bugs"): these three are not refreshed until the probes are fixed. Details: /mnt/project-files/moved-results-2026-12-22/README.md.

- **2026-12-23T08:46:00Z (antigravity swarm):** Claimed (`todo -> in-progress`) by Worker 4 (branch `antigravity/rpl3-beta-probes-production-bpred-2026-12-23`): update `beta_conversion_strong_split_probe`, `mirror_placement_probe`, and `error_attribution_probe` to import/reproduce current production `B_pred` (site-sum Coulomb + shell-term Richardson extrapolation) and regenerate witnesses cleanly.

- **2026-12-23T10:01:00Z (antigravity swarm):** Ready PR **`#18218`** (`Closes #18217`, branch `antigravity/rpl3-beta-probes-production-bpred-2026-12-23`, head `3d831e59f427`, `MERGEABLE`, `KG-UPDATE: PASS`, all QA gates green, 0 overlaps across 182 open PRs): added `TetrahedralSimplicialEvaluator.strong_contact_budget_pieces()` and updated all 3 probes to import live production pieces (`strong_contact_budget_pieces` + Rule M, default site-sum `coulomb_energy_mev`, Richardson `ShellTerm`). Residuals dropped: `beta-conversion-strong-split` `5.405 MeV -> 9.2e-7 MeV` (`allPassed: true`), `mirror-placement` `73.42 MeV -> 4.994e-7 MeV` (`allPassed: true`), `error-attribution` `336.18 MeV -> 4.9993e-7 MeV` across all 2,542 nuclides (`reproduces_production_B_pred: true`, `precision: 1 -> 0`); updated both cited `docs/audits/` notes with 2026-12-23 refresh callouts.
- **2026-12-23:** PR #18218 merged onto `main` (closed #18217). Marking `completed`.
