---
# qou-iext
$schema: bean/1.0.0
title: Formalise Schur-Weyl and Hecke semisimplicity behind cor:descartes-knot-eigenbasis
status: completed
type: task
priority: low
tags:
    - lean
    - brings-surface
created_at: 2026-12-11T21:21:04Z
updated_at: 2026-12-22T22:28:58Z
parent: qou-59vq
---

Owner ruling 2026-12-11 (Formalise now). QOU/BringsSurface/DescartesKnotEigenbasisInputs.lean proves the Hecke relation, invertibility and braid relation of the U_q(sl2) braiding on V^{(x)2}, V^{(x)3}, and that positive q != 1 is not a root of unity with all quantum integers positive. Remaining (cited, jimbo1986, via prop:knot-eigenbasis-complete): semisimplicity of H_n(q) from nonvanishing quantum factorials, Schur-Weyl decomposition of V^{(x)n}, detection of summands by Jones-Markov trace, Alexander's theorem. Block: brings-surface/descartes-knot-eigenbasis.


2026-12-22 (thread "Prove cited descent and Bring results in Lean", session_01Qmmkt5SFscHwDpFEuB2awc): claimed (round-5 lane R5-N2, second half).

2026-12-22 (same thread): Not re-proved here. "Work the backlog, lane 2 of 3" has the theorem (`QuantumGL.quantum_schur_weyl_duality`, any field, q not a root of unity) on branch lane2-markov-weights, PR to open after 17092. When it lands: re-point lean.ref of cor:descartes-knot-eigenbasis and close. Alexander's theorem is qou-1js9.


## 2026-12-22, backlog lane 2 (evening)

Every remaining item is on main or has its own bean. Quantum Schur-Weyl duality: `quantum_schur_weyl_duality` (BraidKnotOctonion/QuantumGLNotRootOfUnity.lean:571, any field, q not a root of unity). Semisimplicity, decomposition and detection for the corollary: `descartes_knot_eigenbasis_schurWeyl`, the lean.ref of cor:descartes-knot-eigenbasis. Alexander's theorem is qou-1js9. The version at a general parameter is qou-qy9v (PR 17711). Closed.
