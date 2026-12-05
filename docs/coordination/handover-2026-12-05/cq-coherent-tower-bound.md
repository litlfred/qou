---
thread: Derive the bound replacing fitted C_q
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMMYCm33hZei7iRyLKXgVAzT
state: review_ready
updated: 2026-12-05T09:10Z
---
# Derive the bound replacing fitted C_q

## Goal and state
Front D of the physics-gap closure (red-team gap 8, bean qou-alds). Proved: the Ocneanu (Markov-trace) weights are coherent on the whole Young graph, so the branching fraction is the same at every level and the sharp C_q is 0. Also proved: Δ⁽ⁿ⁾ is constant under Hecke inclusion (1 − z for (1, σ₀)), which gives a non-trivial JetTowerUniformDeltaMax and the closed sum Δ·r/(1−r). Mayer cut at b₃: a Penrose tree-graph bound at 4 sites, |b₄^corpus| ≤ 16γ³ + 3γ². The α_em Form B loop tail is already exact on main (AlphaEmDysonChain, about 4×10⁻⁴ ppb). The c_k ladder belongs to front E (PR 11616).

## Open PRs and branches
- litlfred/qou#11638 qou-alds: C_q = 0 for the Markov-trace weights; non-trivial Δ⁽ⁿ⁾. Open, in the merge queue, CI green on 001ebe691; strangler-ratchet-diff clean. The PR body has a `Strangler-admit: base-ring 1` line.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/cq-coherent-tower-bound && git pull
- litlfred/qou#11640 Mayer cut at b₃: Penrose tree-graph bound. Open, in the merge queue; strangler-ratchet-diff clean.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/mayer-b3-penrose-tail && git pull

## Next derivation step
Penrose for general n: the same BFS / smallest-label scheme, formalised combinatorially. This bounds b_n for A ≥ 5. Also open: whether binding uses the Ursell or the Boolean inversion. Optional: give α_em Form C a tail bound. That needs a rule for its loops ≥ 3, and none exists.

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQM3oCfVpKU6JYA6q4YhjrXYA "Form B α ladder: keep the two-term cut or use the all-loop sum?" (recommended: all-loop sum). Open, with no tap from Carl yet. The production α path has not been located; find it before wiring anything.

## Beans
- qou-alds (C_q fitted). Ready to close when #11638 merges.

## Notes for the next session
Memory note cq-coherent-tower-bound. Audits: docs/audits/2026-12-04-cq-coherent-tower-bound.md and docs/audits/2026-12-04-mayer-b3-penrose-and-alpha-loop-tail.md. The queue gate is scripts/strangler-ratchet-diff.py --base origin/main, not check-sidecars. Lean: put ~/.elan/toolchains/leanprover--lean4---v4.24.0/bin on PATH. The Mayer generator is /tmp/mayer/*.py and was not kept; it is easy to rewrite (the Penrose classes were checked by brute force).
