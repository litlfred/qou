---
# qou-0uga
$schema: bean/1.0.0
title: 'Physics: Standard Model and named choices'
status: in-progress
type: milestone
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:09:56Z
updated_at: 2026-12-22T09:31:16Z
---

Standard-Model / eightfold-way derivation and physics-claim scope audits.

2026-11-27 (thread 'Get QOU site running on harness'): owner asked that stability, eightfold+SM and accuracy show on the work-plan milestones dashboard (milestone-rollup.ts rolls up milestones only). Status todo -> in-progress: its child epics qou-8lxd and qou-sm8w are in progress.


- **2026-12-01:** Added child Epic **`qou-ijm3`** (*Quantum Electrical Networks, SU_q(2) Electrodynamics, Network Rerouting & Collisions*) with children `qou-spgf`, `qou-aspu`, `qou-h8wz`, `qou-94jv`, `qou-bb5h`.

- **2026-12-01 (`16:05 EST`):** Added Child F **`qou-1ltn`** (`S13`, Section 5 `Q_EM` projection & DEC Reeb Hodge-star Maxwell/Poynting) under Epic **`qou-ijm3`**.

- **2026-12-02 (`00:38Z`):** Added Child H **`qou-mpzw`** (`S06`, high-energy impact topological folding & stiffened rebound) under Epic **`qou-ijm3`**.

- **2026-12-02 (`01:25Z`):** Added Child I **`qou-clkh`** (`S08`, 3D $q$-tetrahedral electrical-Stokes simplicial binding network $A = 2..238$) under Epic **`qou-ijm3`**.


- **2026-12-02T05:44Z (`merge-steward`):** Landed **`PR #10833`** (`S07`, `cae70a1d39b2` -> **`04dcc49645c437fbe01b23cf9a1d91f4f2bf5ca3`**, `merge`): `QOU/Core/HuygensQGeodesicAndTetrahedralReggeBridge.lean` + Monograph Section 7 (`sec:huygens-q-geodesic-belt-folding` in `quantum-networks-and-entanglement`, `0 sorry`, `0` `ℝ`/`ℂ` imports).


- **2026-12-02T05:49Z (`merge-steward`):** Landed **`PR #10835`** (Child I `qou-clkh` `completed`, `Closes #10834`: `QOU/Nuclear/ThreeDimTetrahedralVsOneDimChainSaturation.lean` + `tetrahedral-simplicial-network-saturation` monograph blocks + 85-dps `AME2020` benchmark witness + `ACCURACY.md` `41` rows, `2d1c90832766` -> **`f9840a31d9f01ad36c743984bfa2fa2fc0049cab`**, `merge`).


- **2026-12-02T06:10Z (`merge-steward`):** Landed **`PR #10839`** (Child G `qou-rmkn` `completed` — all `9/9` children `A..I` of `qou-ijm3` now `completed`!: `QOU/Nuclear/TetrahedronPlaquetteAndSpectralBindingBridge.lean` + 85-dps $K_4$ colour-tower probe + `ACCURACY.md` `26` witnesses, `0f93880c2eeb` -> **`dd763bc8c968ddee1b9e85987a3002224ce85611`**, `merge`).


- **2026-12-02T06:26Z (`merge-steward`):** Landed **`PR #10841`** (`S04`, `940d71df6de3` -> **`d2c4efc351c2e3476edc5e18aa4b4f5f9354649a`**, `merge`): `QOU/Nuclear/TetrahedronEdgeQWeylBridge.lean` (`805` lines, `[CommRing R]`, `0` `ℝ`/`ℂ`) + `tetrahedron-edge-q-weyl-bridge` & `tetrahedron-compact-vs-noncompact-duality` blocks + `kashaev1998` & `chekhov-fock1999`.


- **2026-12-02T06:41Z (`merge-steward`):** Landed **`PR #10843`** (`S06`, `bef0fa0fc2de` -> **`653da60476a9ef429f38eeed89201ded6f9f4828`**, `merge`): `QOU/MassTheory/QTetrahedronAlgebraBridge.lean` (`0 sorry`, `0` `ℝ`/`ℂ` imports) + `q-tetrahedron-algebra-leonard-hinge-bridge` monograph blocks + 85-dps $K_4$ Onsager hinge probe (`3/3` assertions) + `hartwig-terwilliger2007`, `ito-terwilliger2007`, `ito-rosengren-terwilliger2014` (`outside boundary: 0`, `26` scorecard witnesses, `.jsonld`, and `QOUBlocks` `100%` green on `origin/main`).


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Retitled from "Physics scope (SM / eightfold way)"; now hosts SM closure, N-table, forces table and the physics epics formerly under Stability.
