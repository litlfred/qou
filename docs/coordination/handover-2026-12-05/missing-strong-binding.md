---
thread: Derive the missing strong binding
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMNCsiLvQN1mQGHZEadUdXVV
state: working
updated: 2026-12-05T09:20Z
---
# Derive the missing strong binding

## Goal and state
Bean qou-h1e0: production strong part S is short ×1.25–1.31 above A = 16. Derived: the binding complex (NN clique complex) leaves every FCC octahedron empty; χ(K_A) = 1 + O_A exactly for every A ≤ 300 (²⁰⁸Pb 124 cavities). Lean FccOctahedralCavities (no sorry). Four preregistered weights scored (O-a 24.2 %, O-a′ 30.0 %, O-b 22.1 %, O-c 6.1 % mean, vs production 30.4 %). None adopted. Then derived (commit 3fd281798): under the corpus Wigner SU(4) colouring no tetrahedron inside an octahedron is a quartet (same-coset diagonal), so O-b and O-c reduce to zero, and O-c would break the corpus bound T_eff ≤ A. Cavities real; corpus gives them zero weight.

## Open PRs and branches
- qou#11745 qou-h1e0: the binding complex has empty octahedral cavities (diagnostic) — open, ready for review
  reset; cd ~/space_cats/qou && git fetch && git switch claude/h1e0-octahedral-cells && git pull

## Next derivation step
Compute what the q-6j / Turaev–Viro state sum assigns to an octahedron whose opposite corners carry the same label (product of four 6j symbols around one diagonal, repeated colour). Definite algebraic object; does not use the error.

## Waiting on Carl (cards and taps)
- None open. Card cmsg_01CLiYvjTLE97k3bqmy2GDQMHn5L7YvXnKHLddrwSjXFt3 withdrawn (coordinator: don't invite a pick by error). Wiring any future derived reading needs Carl's own tap.

## Beans
- qou-h1e0 strong deficit — in progress (octahedral cavities found)

## Notes for the next session
Audit docs/audits/2026-12-05-octahedral-cavities-strong-deficit.md; probe computations/probes/strong_deficit_octahedral_cells/ (runs in 9 s, needs mpmath). Lean builds lean-direct per memory lean-cache-restore. O-c overbinds A 12–16 (+21 % band). Hinges between tetrahedra and octahedra are not modelled.
