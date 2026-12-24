---
name: np-em-unit-magnetic
description: 2026-12-03 EM energy unit is not open (α·m_π ≡ α·m_N, only the cell c matters); magnetic term excluded by sign; PR #11056 merged
metadata:
  type: project
  modified: 2026-12-03T19:40:00.312Z
---
PR #11056 merged 2026-12-03 ~19:39Z (issue #11053, beans qou-tcl1/qou-mbfv notes pushed).
- Unit: α·m_π (nucleus, CAL-3) and α·m_N (#10923) are one unit; only α·ħc⟨1/r⟩ is physical. Open number = cell c (ruled q₀², Conditional). H-cell at c=q₀²: Coulomb EM(n−p) = −0.3700 MeV.
- Magnetic contact term: same −1/3 charge-spin factor but opposite operator sign → raises m_n−m_p (scope b). Lean QOU/Nuclear/NucleonEMMagneticSign.lean `magnetic_opposes_coulomb` (any charges with b²<a²). Arm Gaussian, m_N/3: +0.0101 MeV, total −0.3599.
- Remaining routes to lit band −0.58..−1.30: self-energy r ≥ 0.58 (#10974 has r=1/2), or H-cell wrong (nucleon cell smaller).
Related: [[np-em-shared-cell]], [[np-typeb-kernel-results]], [[coulomb-cell-unsigned-holonomy]]
