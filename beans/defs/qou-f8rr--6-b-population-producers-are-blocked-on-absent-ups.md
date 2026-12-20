---
# qou-f8rr
$schema: bean/1.0.0
title: 6 B-population producers are blocked on absent upstream witnesses
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-28T15:43:21Z
updated_at: 2026-12-19T04:16:19Z
parent: qou-5vkl
---

delta_n2_placeholder_audit, deuteron_delta_i_audit, build_six_term_substrate_model_b, d_from_scratch, neutron_error_diagnostic and compound_binding_via_differences all refuse to run because an upstream witness is missing. These are GUARDS WORKING CORRECTLY, not defects - several say 'Run its producer first.' Two of the named upstreams do not exist anywhere in the tree: probe-sdp-canonical-paper-formula* and atomic-braid-mass-table*. Their own witnesses carry the OLD-MUON value B and cannot be drained until the chain is regenerated from the top. PR #5889.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.



## 2026-12-19 re-measured on main (thread Drain witness hygiene beans)
The block is gone. Of the six producers, neutron_error_diagnostic and compound_binding_via_differences are no longer in the tree. The other four (delta_n2_placeholder_audit, deuteron_delta_i_audit, build_six_term_substrate_model_b, d_from_scratch) now run to completion, and each reproduces its committed witness; only the recorded upstream hashes and timing change. None of the four witnesses carries a muon pin any more (no retired 1.1099785955573347 and no CODATA-2022 muon string); each is proton-stamped. Witnesses were left as committed. Closing.
