---
# qou-f8rr
$schema: bean/1.0.0
title: 6 B-population producers are blocked on absent upstream witnesses
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-28T15:43:21Z
updated_at: 2026-11-29T10:24:39Z
parent: qou-5vkl
---

delta_n2_placeholder_audit, deuteron_delta_i_audit, build_six_term_substrate_model_b, d_from_scratch, neutron_error_diagnostic and compound_binding_via_differences all refuse to run because an upstream witness is missing. These are GUARDS WORKING CORRECTLY, not defects - several say 'Run its producer first.' Two of the named upstreams do not exist anywhere in the tree: probe-sdp-canonical-paper-formula* and atomic-braid-mass-table*. Their own witnesses carry the OLD-MUON value B and cannot be drained until the chain is regenerated from the top. PR #5889.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.
