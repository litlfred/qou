---
# qou-ewhv
$schema: bean/1.0.0
title: ACCURACY.md section 5.1 frontier table is stale (binding 4.48 % mean predates the corpus Coulomb)
status: completed
type: bug
tags:
    - compute-accuracy
created_at: 2026-12-04T09:40:22Z
updated_at: 2026-12-05T09:55:00Z
parent: qou-2tzh
---

Row 4 quotes 4.48 % / 3.61 % binding and 59.9 % composite beta from the lattice-Coulomb model; production is 29.7 % mean since PR 11205. Replace with the ranked gap table from docs/audits/2026-12-04-accuracy-gap-campaign.md. Template scripts/templates/accuracy-scorecard.md.tmpl; owner approval needed (reader-facing).

## 2026-12-05 — housekeeping check (thread "Tidy binding and beta beans")
Fixed on main by PR #11266: ACCURACY.md §5.1 is now the ranked frontier from docs/audits/2026-12-04-accuracy-gap-campaign.md (8 rows: strong deficit, asymmetry+pairing, shell/Coulomb shape, free-neutron Q_β, g_A/V_ud, μ–p, deuteron, measurement-limited). The 4.48 % / 3.61 % figures survive only in scorecard row 2, labelled as the 3D β-gap Table 3.2c comparison, not the production binding (30.37 %). Checked against main 3e553d3ac. Completed.
