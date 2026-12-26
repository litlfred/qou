# Results
See `docs/audits/2026-12-23-bond-network-limit-and-weight.md`. P1, P2 and P3 hold; that is evidence for a
limit at q₀, not a proof. Nothing wired.

* T1: `network_arb.py t1` (57 cases, about 15 minutes on three processes), output `t1.out.json`.
* T2: orders and values in `t2_search.out.json`; extremes with error bounds in `t2_extremes.out.json`
  (`network_arb.py case`). Nine of 119 orders were too large to contract.
* T3: `cell_ratio.py` (30 s), output `cell_ratio.out.json`.
