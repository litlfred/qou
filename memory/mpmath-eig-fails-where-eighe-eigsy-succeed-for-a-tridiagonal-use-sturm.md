---
$schema: folio-memory/v1
id: mpmath-eig-fails-where-eighe-eigsy-succeed-for-a-tridiagonal-use-sturm
label: trap
summary: "mpmath `eig` fails where `eighe`/`eigsy` succeed; for a tridiagonal use Sturm"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`mpmath.eig` runs a generic nonsymmetric QR and raises
`RuntimeError: qr: failed to converge after N steps` on matrices the Hermitian
routine handles without complaint — measured on a **12x12 real symmetric
tridiagonal** and a **52x52 Hermitian** momentum block, both fine under
`eighe(H, eigvals_only=True)`. A probe that builds a Hermitian matrix and calls
`eig` is one size increase away from a crash that looks like a physics wall.
For a symmetric tridiagonal go further: Sturm-sequence bisection counts
eigenvalues below `lam` in O(n) per evaluation and reaches any single eigenvalue
to full working precision, which is what makes n ~ 2000 cheap.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
