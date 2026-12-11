---
name: coulomb-cell-vertex-cstar-norm
description: 2026-12-03 PR #11055 (issue #11054): C*-norm of the γγ vertex; letter norms q, vertex norm 1.1989 < q0^2; open part = path length vs composite norm
metadata:
  type: project
  modified: 2026-12-03T19:22:49.861Z
---
Thread "Derive the Coulomb cell radius c", branch claude/project-thread-dzyrlj, PR #11055, issue #11054.
- At real q>1, H_n(q) has a C*-norm (self-adjoint σ, Young seminormal orthogonal form).
- ‖σ‖ = ‖σ⁻¹‖ = q: unsigned-per-letter is derived, not a choice.
- Vertex V = σ1σ2⁻¹ in (2,1) block: trace −(1+h²), det 1 → elliptic at q0, spectral radius 1 (signed reading, c=1).
- Singular values s²+s⁻² = q⁴+q⁻⁴−h² (Lean `vertex_gram_trace`, QOU/Nuclear/CoulombCellVertexNorm.lean, sorry-free), so ‖V‖ = 1.198858 = q0^1.738 < q0².
- So the owner's unsigned ruling (#11015) = path length (sum of letter log-norms); the open part of CellFibreSteps is now "path length vs norm of the composite". Comparison only: ‖V‖ leaves 3H +3.5%, q0² +0.76%. Nothing wired.
See [[coulomb-cell-unsigned-holonomy]], [[coulomb-pshell-wired]].
