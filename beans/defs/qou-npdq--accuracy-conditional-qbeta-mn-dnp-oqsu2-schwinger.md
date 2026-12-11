---
# qou-npdq
$schema: bean/1.0.0
title: "ACCURACY Conditional (Q_beta, m_n, Delta m_np): discharge C1-C3 & test 2-scale O_q(SU(2)) Haar KMS + Schwinger/residue closure of -0.4569 MeV split"
status: completed
type: task
priority: high
tags:
    - accuracy
    - gap-closure
created_at: 2026-11-28T15:38:39Z
updated_at: 2026-11-28T21:20:00Z
parent: qou-s028
---

2026-11-28 (Antigravity coordinator `92bff8c9-777d-458a-a380-8dd5bf5cc0f3`, assigned to `Sibling 13`): First-class `ACCURACY.md` `Conditional` gap-closure bean for `Q_beta`, `m_n`, and `\Delta m_{np}`. Discharge `C1-C3` and test 2-scale `\mathcal{O}_q(\mathrm{SU}(2))` Haar KMS + Schwinger/residue closure of the `-0.4569 MeV` proton-neutron split; strictly proton-pinned (`physical_proton`) and anti-fit.

- **2026-11-28 (merge-steward)**: Actively running on `Sibling 13` (all 6 `ACCURACY.md` `Selected`/`Conditional` gap-closure beans now actively running in parallel!).

- **2026-11-28 (progress / narrowed verdict)**: Landed PR `#10066` (`12864964686f` -> `9f90c657b910ec5158217acac78ea3fc42e98c7f`): `QBetaSixStrandHaarCatalanSynthesis.lean` discharges `C2`'s `k <= 10` cap across all $k \ge 1$, proves the exact `[CommRing R]` 6-strand $e^-\bar\nu$ trace $3q^{-4}-4(q-q^{-1})^2$, constructs the Borromean reciprocal-Catalan `StagedCut`, and verifies the 85-dps proton-pinned audit — narrowing `qou-npdq` strictly to the remaining single `C1` (`Q_beta`/`m_n`/`\Delta m_{np}` `-0.4569 MeV` split) premise.
