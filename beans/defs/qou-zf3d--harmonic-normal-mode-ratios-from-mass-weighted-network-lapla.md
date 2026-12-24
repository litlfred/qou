---
# qou-zf3d
$schema: bean/1.0.0
title: Harmonic normal-mode ratios from mass-weighted network Laplacians
status: completed
type: task
priority: high
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:15:00Z
updated_at: 2026-12-19T13:52:10Z
parent: qou-zfe3
---

Source: Carl 2026-12-11 19:05Z (electrical network spectral properties). Normal modes are the spectrum of a mass-weighted spring
Laplacian, which is the same object as a weighted electrical network, and Kron reduction is the Schur complement that eliminates
coordinates. Zero-fit harmonic ratios where the force constants cancel by symmetry: H2O nu3/nu1 from the valence (central-force) model
uses only the QOU angle (Table 3.3b) and the mass ratio m_H/m_O, and gives about 1.015, against 1.027 measured. CO2 nu3/nu1 =
sqrt(1 + 2 m_O/m_C) gives about 1.91, against 2349/1388 = 1.69 (nu1 is in Fermi resonance). Isotopologue ratios use QOU nuclear masses.
These are expected to miss at the few-percent level from stretch-bend coupling and anharmonicity, which is why they are preregistered
as harmonic-limit tests and reported with every residual. Anharmonicity stays with qou-zf3c.

Preregistration rule: see milestone qou-zfm0.

## 2026-12-19 status fix
Done on main since 2026-12-11: computations/benchmarks/RESULT_normal_modes_zf3d.md. Blind B1 -1.36 %, B2 -1.10 % (pass, bar 3 %); A1 -1.17 %, A2 +8.66 % (not blind). Anharmonicity residual stays with qou-zf3c. Bean was left at todo; marked completed (benchmark task, no conjecture).
