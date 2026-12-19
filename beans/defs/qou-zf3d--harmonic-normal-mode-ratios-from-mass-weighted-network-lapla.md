---
# qou-zf3d
$schema: bean/1.0.0
title: 'Harmonic normal-mode ratios from mass-weighted network Laplacians'
status: completed
type: task
priority: high
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:15:00Z
updated_at: 2026-12-19T03:50:00Z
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

## 2026-12-19 — completed (bean triage, thread "Drain open beans and epics")
Benchmark run on main (76b4855f75): computations/benchmarks/RESULT_normal_modes_zf3d.md, every preregistered ratio scored with its residual; blind isotope ratios pass. The ~1 % low miss is anharmonicity, owned by qou-zf3c.
