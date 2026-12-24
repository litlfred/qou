---
name: fixed-d-implies-c-of-a
description: 2026-12-05 d and c(A) are one datum; fixed d=3/2 lattice gives c(3)=1.013 q0^2; L2 constant skin refuted; PR 12152
---
- Thread "Identify structure fixing bond length d", PR 12152, bean qou-mbfv, issues 12062/12125, probe computations/probes/bond_length_missing_structure/, audit docs/audits/2026-12-05-bond-length-cell-from-fixed-d.md. Scope (a), nothing wired.
- Point-site FCC sum at d=3/2 read via uniform ball: c_eff(3)=(9/5)/3^(1/3)=1.2481 (1.3% above q0^2), 0.892 at A=60, 0.840 at A=1000 (c_fcc 0.829). So c(A) is the lattice surface term; d and c are ONE free datum.
- L2 constant skin 0.403 is not the lattice skin (0.57 at A=3 falling to 0.11 at A=1000). Preregistered T1-T3 failed (small fit window).
- Round 2 (same PR 12152): strand-cluster expansion V_N=-sum(-1)^k C(k,2) y^k reproduces c=3,k'=3 lead ln(9/2)=1.504 at N=3 only; N=5,7,9 -> 1.16,0.96,0.83; all-orders -y^2/(1+y)^3 monotone, no minimum. Audit 2026-12-05-bond-cluster-expansion-minimum.md. Remaining repulsive scale needs contact/Pauli pressure + eps (U-1) + m_N/m_pi.
- Still open: scale of d (needs repulsive partner, eps U-1, mass ratio). Next: replacing L2 by lattice sum = Conditional row needing Lean class + owner call.
