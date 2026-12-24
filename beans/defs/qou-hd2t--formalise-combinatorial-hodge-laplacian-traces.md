---
# qou-hd2t
$schema: bean/1.0.0
title: Formalise the combinatorial Hodge Laplacian traces (Tr Delta_0 = 2E, Tr Delta_2 = 3F, 3F + 4N_alpha) for rem:equatorial-polar-simplicial-hodge-trace-reading
status: completed
type: task
priority: low
created_at: 2026-12-18T15:34:47Z
updated_at: 2026-12-24T00:50:26Z
parent: qou-rtxm
---

2026-12-18 (fix f3, branch claude/fix14-f3-2026-12-18): item 2 of thm:equatorial-polar-kinetic-and-simplicial-hodge now states only the linear face-incidence identities (Lean simplicial_hodge_general_face_grading, whose rfl conjunct 2*E = 2*E was removed). The trace reading (diagonal entry of the unit-weight combinatorial Laplacian = number of faces + number of cofaces; Eckmann 1944, Horak-Jost 2013) moved to the cited remark rem:equatorial-polar-simplicial-hodge-trace-reading. To close: define the incidence data of a finite simplicial complex over Finsets (no Matrix: strangler pre-transcription ratchet), the up and down Laplacian diagonal entries as sums of squared +-1 incidence coefficients, and prove the trace identities by double counting; then the remark can cite the Lean.



2026-12-20 (drum thread): proved, uncited, on branch claude/qou-hd2t-hodge-traces (b9952371ae4): lean/QOU/FluidDynamics/SimplicialHodgeDiagonal.lean — trace_hodge0 (2E), trace_hodge1 (2E+3F), trace_hodge2 (3F+4N_alpha with N_alpha = #tetrahedra), trace_hodge2_hollow (3F). Next: owner card to cite it from the remark.


2026-12-22 (thread "Prove cited descent and Bring results in Lean", session_01Qmmkt5SFscHwDpFEuB2awc): claimed (round-5 lane R5-N2, second half).

2026-12-22 (same thread): Lean redone for the actual operators on branch claude/project-thread-o8iu95 (c5ee325e2a): `QOU/FluidDynamics/SimplicialHodgeLaplacian.lean` defines the signed coboundary of a finite simplicial complex over any commutative ring, proves dd = 0, adjointness, the diagonal entries and Tr Delta_0 = 2 f_1, Tr Delta_{k+1} = (k+2) f_{k+1} + (k+3) f_{k+2} (so 3F + 4N and the hollow 3F). It supersedes claude/qou-hd2t-hodge-traces (b9952371ae), whose definitions were the counts themselves. Remark cites it. Waits for the owner card.

2026-12-24: closed after a reread of its conditions on main 6dec31ca1a8 (thread "Clear the stabilization platform chores"); no sorry, axiom or native_decide in the files named (text scan). MathlibExt/SimplicialHodgeLaplacian.lean: trace_laplacian_zero, trace_laplacian_succ, trace_laplacian_two and trace_laplacian_two_hollow. Whether the remark cites them was not checked.
