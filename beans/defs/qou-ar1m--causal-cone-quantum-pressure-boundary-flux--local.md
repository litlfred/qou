---
# qou-ar1m
$schema: bean/1.0.0
title: 'Causal-cone quantum-pressure boundary flux, local-aeon jet-residual glide, and q -> 1+ sign reconciliation'
status: in-progress
type: task
priority: high
parent: qou-spz0
created_at: 2026-12-08T20:06:35Z
updated_at: 2026-12-24T00:50:54Z
---

`[CommRing R]` theorem on finite filtered causal cones $\mathcal{K}_{N,k}$ proving interior relational quantum-pressure pairs cancel (`RelationalQuantumPressureGradient.lean`) while net outward rebound equals the causal-horizon boundary flux across $\partial\mathcal{K}_{N,k}$; wire surviving degree-$\ge 1$ aeon-boundary jets (`aeon-boundary.md`) into formal-group glide $F(0,\varepsilon)=\varepsilon \neq 0$ (`bigbang-heatdeath.md:19`); and reconcile the inverted `Big Bang = q -> 1+` row in `gravity-spacetime/lqg-adm-ashtekar-comparison.md:26` (`0` JWST claims in main monograph; pairs with `qou-qs4d`).

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: gist formalisation. Verdict: open; math, goes on theme card G. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 — bean hygiene (qou-w3yy)

Front matter carried `id: qou-ar1m`, which beans does not read, in place of the `# qou-ar1m` line; replaced (no other change).

## 2026-12-20 (thread "Explore q phase transitions for BAO and little red dots")
- Part 3 done in PR #16100 (issue #16099): the lqg-adm table row now reads Big Bang = q→∞, heat death = q→1⁺, per the owner ruling of 2026-11-28. No other paper block carries the inverted reading on main.
- Parts 1–2 (boundary-flux theorem, aeon-jet glide) still open.
- Part 1 done on branch `claude/causal-cone-boundary-flux-2026-12-20`: `QOU/FluidDynamics/CausalConeBoundaryFlux.lean` (`interior_flux_eq_zero`, `net_flux_eq_boundary_flux`, `net_qpGrad_flux_eq_boundary_flux`), CommRing, symmetric κ, no division by 2. Compiles, standard axioms, strangler clean. Math PR waits on an owner card.
- Part 2 (aeon-jet glide F(0,ε)=ε) is stale-referenced: `bigbang-heatdeath.md:19` no longer carries that text on main (the block was redrafted for the 2026-11-28 direction ruling, PR #10182). F(0,ε)=ε is the formal-group unit axiom, so the open content is only the reading that degree-≥1 aeon-boundary jets "glide"; that is a content choice for the owner, not a missing proof.

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. CausalConeBoundaryFlux.lean is on main. Next: part 2 is a content choice for the owner (the aeon-boundary glide reading); PR 16100 is open.
