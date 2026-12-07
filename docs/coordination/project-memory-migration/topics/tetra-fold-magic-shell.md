---
name: tetra-fold-magic-shell
description: 2026-12-04 tetrahedral folding at magic shells, step table along N=Z; issue 11287, PR 11289
---
- Thread "Explore tetrahedron folding at magic shells". Probe computations/probes/tetra_fold_magic/, audit docs/audits/2026-12-04-tetra-fold-magic-shell.md (+ PREREGISTRATION). Branch claude/project-thread-4facdd.
- Pyramid (layer) folding = oscillator closures A 4,16,40,80,140. Production placement (build_fcc_shell_ordering) is radial about tet hole (1/2,1/2,1/2): closures 4,16,28,44,68,80,104,140, so none at 40Ca/56Ni.
- Spin-orbit magic = pyramid + one edge row of next layer; contact counting puts edge row LAST (9 vs 14 contacts) -> needs surface-favouring (spin-orbit) term, not a new fold count.
- Model rebound noise rms 9.9 MeV vs AME 2.2; model jumps at 28Si/40Ca/56Ni were post hoc, not evidence.
- No "different knot" found (readout changes every 3rd tet in a chain; no map to alpha count).
- Owner 14:15Z "Change production to fold by layers": done on PR 11289 (taxicab shells, closures 4,16,40,80,140; layers=False = old radial). Cost: binding mean 29.73% -> 31.57%; S2n gaps at N=20,28 ~3x too big, none at 50/82/126; N=Z rebound rms 9.9 -> 29.8. Recorded in owner-rulings.md. Revert/keep card offered.
- Owner kept layers, then on the card chose "Switch to F1": layers fill compactly, nearest the hole first and then by most contacts. In production at 4013f7095, binding mean 30.37% (radial 29.73%, greedy layers 31.57%). Error attribution: the loss is mostly tetrahedra (~60%) plus faces (grows with |N-Z|). No ordering gives the N=50/82 gaps, so a surface/spin-orbit term is needed (qou-jn4w). PR 11289 was handed to the merge thread.
