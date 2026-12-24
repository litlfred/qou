---
thread: Derive the bound replacing fitted C_q
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMMYCm33hZei7iRyLKXgVAzT
state: blocked
updated: 2026-12-11T14:12Z
---
# Derive the bound replacing fitted C_q

## Goal and state
This is front D of the physics-gap closure (red-team gap 8, bean qou-alds). Merged to main via merge train #11812 (Dec 5):
- **C_q = 0, proved.** The Ocneanu weights are coherent on the whole Young graph, so the branching fraction is the same at every level, at every z. Files: `QOU/MassTheory/OcneanuCoherentTower*.lean` and `QOU/Transcendental/MassTheory/OcneanuCoherentTowerReal.lean`.
- **Non-trivial Δ⁽ⁿ⁾.** Under Hecke inclusion Δ⁽ⁿ⁾ is constant (1 − z for the pair (1, σ₀)). This holds on the named reading that the level-n mass is the trace after n inclusions.
- **Mayer cut at b₃.** Penrose tree-graph bound at 4 sites: |b₄^corpus| ≤ 16γ³ + 3γ². File: `QOU/MassTheory/MayerPenroseFourSite.lean`.

The α_em Form B loop tail was already exact on main (AlphaEmDysonChain, about 4×10⁻⁴ ppb).

## Open PRs and branches
None open. #11638 and #11640 were closed after their commits landed in train #11812. The branches are kept and pushed:
  reset; cd ~/space_cats/qou && git fetch && git switch claude/cq-coherent-tower-bound && git pull
  reset; cd ~/space_cats/qou && git fetch && git switch claude/mayer-b3-penrose-tail && git pull

## Next derivation step
Formalise Penrose for general n, using the same BFS / smallest-label partition scheme. That bounds b_n for A ≥ 5. Also decide whether binding uses the Ursell or the Boolean inversion.

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQM3oCfVpKU6JYA6q4YhjrXYA, "Form B α ladder: keep the two-term cut or use the all-loop sum?" (recommended: all-loop sum Hα/(1+h²α)). Status: OPEN, with no tap from Carl. This is the only blocker. After a tap, find the production α path and wire the chosen form.

## Beans
- qou-alds (C_q fitted). The derivation is on main, so the bean can close. Confirm on the beans branch.

## Notes for the next session
- Memory note: cq-coherent-tower-bound.
- Audits: docs/audits/2026-12-04-cq-coherent-tower-bound.md and docs/audits/2026-12-04-mayer-b3-penrose-and-alpha-loop-tail.md.
- The queue gate is scripts/strangler-ratchet-diff.py --base origin/main.
- Form C has no rule for loops ≥ 3, so it has no tail bound.
