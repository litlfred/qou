---
thread: Derive the missing strong binding
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMNCsiLvQN1mQGHZEadUdXVV
state: working
updated: 2026-12-11T14:12Z
---
# Derive the missing strong binding

## Goal and state
Bean qou-h1e0: the production strong part is short by ×1.25–1.31 above A = 16. PR litlfred/qou#11745 (merged Dec 5) shows the binding complex leaves every FCC octahedron empty (χ = 1 + #octahedra, exact; Lean FccOctahedralCavities, no sorry). Under the corpus's Wigner SU(4) colouring the cavities get zero quartet weight, so the deficit is still open. Nothing is wired.

## Open PRs and branches
- None open. Branch claude/h1e0-octahedral-cells was merged via #11745; no local unpushed work.

## Next derivation step
Compute the Turaev–Viro / q-6j weight of an octahedron whose opposite corners carry the same spin–isospin label (four 6j symbols around one diagonal, repeated colour). It is an algebraic object and does not use the error.

## Waiting on Carl (cards and taps)
- None. Card cmsg_01CLiYvjTLE97k3bqmy2GDQMHn5L7YvXnKHLddrwSjXFt3 was withdrawn (no picking by error). Wiring any future reading needs Carl's own tap.

## Beans
- qou-h1e0 strong deficit: open (octahedral cavities done, weight zero under corpus rules)

## Notes for the next session
Audit docs/audits/2026-12-05-octahedral-cavities-strong-deficit.md; probes computations/probes/strong_deficit_octahedral_cells/. Coordinate with M4 thread "Derive the binding scale under U-1" (cmsg_01CLiYvjTLE97k3bqmy2GDQMNS1zWWBhziPv9Zd2ASVaRY), which owns the kinetic term. Memory note: octahedral-cavities-h1e0.
