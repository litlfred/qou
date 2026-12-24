---
name: np-typeb-kernel-results
description: 2026-12-03 n–p Type-B/JM pair kernel, pole, EM unit, electron-EM-only results (PR #10923 merged, issue #10910)
metadata:
  type: project
  modified: 2026-12-03T13:42:16.578Z
---
PR #10923 merged 2026-12-03 13:42Z (issue #10910). All scope (a), no fit.
- Type-B T₀ not forced (scalar or charge-changing, Q free; duplicates bridge_b H5).
- Pole strand σ₀² fixes Q; hydrogen electron strand is the only ruled pole (state traced); left/right placement open (V³ n−p −0.6945 vs −0.7143 at q=1.11).
- Kernel shape: 4 of 6 survive; only pair-monodromy K6 invariant, gives word-independent −(q⁴+1)/(3q²).
- EM unit: α·m_N = 6.847 MeV (Compton criterion; E07 used it). Open part = trace normalisation ([2]³ vs sector, 3/8) + form factor ⟨λ̄/r⟩; values −0.76 to −2.63 MeV.
- Electron not EM-only in ruled model (Ř² swaps e/quark u/d label); Cartan-only breaks type-B; side dependence is JM-chain anchoring, not the electron.
Audits: docs/audits/2026-12-03-typeb-boundary-pair-kernel.md, 2026-12-03-pole-identity-and-kernel-shape.md. Related: [[c9-lambda-scale]]
