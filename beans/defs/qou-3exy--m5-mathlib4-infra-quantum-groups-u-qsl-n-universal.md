---
# qou-3exy
$schema: bean/1.0.0
title: 'M5 [Mathlib4 Infra]: Quantum Groups U_q(sl_N), Universal R-Matrix, Ribbon/Modular Categories & GPMT Modified Traces'
status: in-progress
type: feature
priority: high
tags:
    - lean
    - mathlib-gap
    - quantum-groups
    - modular-categories
created_at: 2026-11-19T08:19:50Z
updated_at: 2026-12-24T00:50:54Z
parent: qou-dxbw
targets:
    - 'rem:q-casimir-eigenvalue'
---

## Scope & Audit Metrics (`M5_QUANTUM_GROUPS_RIBBON_GPMT`)

- **Source Witness:** `computations/audits/lean-axiom-field-and-mathlib-gap-audit.witness.json`
- **Mathlib4 Target Surface:** Drinfeld–Jimbo quantum groups U_q(sl_N) & quantum Casimir, universal R-matrix & Yang–Baxter, Jimbo quantum Schur–Weyl duality, pivotal / spherical / ribbon / modular tensor categories, Reshetikhin–Turaev tangle functor, and Geer–Patureau-Mirand–Turaev (GPMT) modified traces & modified quantum dimensions
- **Cross-Linked Existing Beans:** `qou-o9ge`, `rtqd`, `rtrb`, `bwrt`, `hkmt`, `qou-ga7i`, `qou-xsmr`, `qou-c8p8`, `qou-rtxm`
- **Uninstantiated / Toy Carriers:** **28** (`14` uninstantiated `class`es, `13` uninstantiated `structure`s, `1` `TOY_ONLY_INSTANCE`) across `23` `.lean` files
- **Total `Prop` Fields:** `65`  |  **Downstream Theorem/Def Consumers:** `100`
- **Standalone `axiom` / `opaque` Declarations in Cluster:** `2` `axiom`, `1` `opaque`

---

## Concrete Mathlib4 / QOU Build Plan

1. **Concrete $U_q(\mathfrak{sl}_2) / U_q(\mathfrak{sl}_N)$ & Quantum Casimir Realization:** Construct concrete weight-module instances of `QuantumSu2` (`CasimirShared.lean`, 24 consumers) and `QuantumSu2Relations` (`braids-and-knots/q-casimir.lean`, 12 consumers), eliminating `QCasimir_comm_E_axiom` / `QCasimir_comm_F_axiom`.
2. **Universal $R$-Matrix, Vassiliev Chord Diagrams & Jimbo Schur–Weyl Duality:** Instantiate `RMatrix`, `BraidRelation`, and concrete finite-type `ChordDiagram` (4T relation) on $V^{\otimes n}$ commuting with $H_n(q)$.
3. **Pivotal / Spherical / Ribbon Categories & GPMT Modified Quantum Dimensions:** Build `PivotalCategory` $\to$ `SphericalCategory` $\to$ `RibbonCategory` over Mathlib's `MonoidalCategory` + `BraidedCategory`, replace the toy instance of `RootOfUnityMTCTruncation`, and connect ambiprojective ideal traces to `gpmt_dmod`.

---

## Top Priority Uninstantiated / Toy Carriers (Ranked by Consumer Count)

| Status | Kind | Carrier (`class` / `structure`) | Consumers | Prop Flds | Data Flds | Location (`folio/quantum-observable-universe/...`) |
|---|---|---|---:|---:|---:|---|
| `UNINST` | `structure` | `QOU.QuantumSu2` | 24 | 3 | 6 | `lean/QOU/BraidKnot/CasimirShared.lean:56` |
| `UNINST` | `structure` | `QOU.KnotTheory.Vassiliev.ChordDiagram` | 21 | 1 | 2 | `lean/QOU/KnotTheory/Vassiliev/ChordDiagram.lean:46` |
| `UNINST` | `class` | `QOU.QuantumSu2Relations` | 12 | 3 | 0 | `braids-and-knots/q-casimir.lean:98` |
| `SHIM_UNIN` | `structure` | `QOU.Torsion.CategoricalTransferMatrix` | 9 | 3 | 3 | `lean/QOU/Torsion/MassGap.lean:142` |
| `UNINST` | `class` | `QOU.BraidKnot.BraidRelation` | 5 | 2 | 0 | `lean/QOU/BraidKnot/YangBaxterBlowupTruncation.lean:22` |
| `UNINST` | `structure` | `QOU.PathIntegrals.RMatrix` | 4 | 3 | 3 | `lean/QOU/PathIntegrals.lean:260` |
| `TOY_ONLY` | `class` | `QOU.BraidKnot.RootOfUnityMTCTruncation` | 3 | 4 | 1 | `lean/QOU/BraidKnot/RootOfUnityMTCTruncation.lean:45` |
| `UNINST` | `structure` | `QOU.QuantumSu2` | 3 | 3 | 6 | `braids-and-knots/quantum-su2.lean:45` |
| `UNINST` | `structure` | `QOU.Archimedean.TransferMatrixOperator` | 3 | 2 | 3 | `lean/QOU/Archimedean/TransferMatrixOperator.lean:25` |
| `UNINST` | `class` | `QOU.Interactions.TransferMatrixEigenphase` | 3 | 2 | 0 | `nuclear-interactions/q-beta-cos-resummation.lean:318` |
| `UNINST` | `structure` | `QOU.PAdicQuantumGroups.FiniteFieldQOU` | 2 | 3 | 3 | `lean/QOU/PAdicQuantumGroups.lean:88` |
| `UNINST` | `class` | `QOU.BraidKnot.YangBaxterRule` | 2 | 1 | 1 | `mass-theory/ck-extraction-from-algebraic-rules.lean:71` |
| `UNINST` | `class` | `QOU.Archimedean.SkeinPolynomialTransferMatrixContext` | 1 | 3 | 7 | `lean/QOU/Archimedean/skein_polynomial_transfer_matrix.lean:25` |
| `UNINST` | `class` | `QOU.Information.ToffoliTransferMatrixContext` | 1 | 3 | 6 | `lean/QOU/Information/toffoli_transfer_matrix.lean:41` |
| `UNINST` | `structure` | `QOU.KnotTheory.Vassiliev.VassilievSetup` | 1 | 3 | 1 | `lean/QOU/KnotTheory/Vassiliev/FiniteTypeInvariant.lean:62` |
| `UNINST` | `class` | `QOU.KnotTheory.Vassiliev.BrunnianVassilievBridge` | 1 | 2 | 0 | `lean/QOU/KnotTheory/Vassiliev/MilnorVassilievBridge.lean:85` |
| `UNINST` | `class` | `QOU.MassTheory.MilnorVassilievGrading.BarSymmetricDegreeDoubling` | 1 | 2 | 0 | `lean/QOU/MassTheory/MilnorVassilievGrading.lean:88` |
| `UNINST` | `class` | `QOU.Atomicity.RankOneToSingleObject.TannakianRankOneSingleGenerator` | 1 | 1 | 0 | `lean/QOU/ParticleInteractions/AtomicityRankOneToSingleObject.lean:211` |
| `UNINST` | `class` | `QOU.Atomicity.SelfDualToSymplectic` | 1 | 1 | 0 | `lean/QOU/ParticleInteractions/AtomicitySelfDualToSymplectic.lean:102` |
| `UNINST` | `structure` | `QOU.Torsion.TwoPointFunction` | 1 | 1 | 3 | `lean/QOU/Torsion/MassGap.lean:171` |

---

## Standalone `axiom` / `opaque` Declarations in `M5_QUANTUM_GROUPS_RIBBON_GPMT` (Sample up to 15)

- `axiom QOU.QCasimir_comm_E_axiom` (`braids-and-knots/q-casimir.lean:547`)
- `axiom QOU.QCasimir_comm_F_axiom` (`braids-and-knots/q-casimir.lean:565`)
- `opaque QOU.KnotTheory.JonesPolynomial.jonesAt` (`lean/QOU/KnotTheory/JonesPolynomial.lean:85`)

## Progress Update (2026-11-28)
- Landed `MathlibExt/HasseSchmidtAndQDividedPowerRMatrix.lean` (854 lines) via PR #10211 (`e59ec7846865`) (`e59ec78468657da1f288a135be3821bb7521d8d5`).

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T23:31:27Z)
- **Holder:** ws15-p3-p5-p6 (`62596b78`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws15-p3-p5-p6`
- **Branch:** `claude/drain-rttg-framed-tangle-ribbon-functor-20261128`



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

Progress update (post-merge): Framed tangle category, spin-1/2 RT functor & Kauffman invariants over CommRing landed in PR #10262 (5a623d623fd, closing leaf beans rttg & rtep); remaining M5 carriers stay open.

## 2026-12-22 — QuantumSu2Relations instantiated; Casimir eigenvalue proved (thread "Prove cited quantum-group results in Lean", local branch k-columns-local, third batch)
Re-measured on main: the two `QCasimir_comm_*_axiom`s and the `jonesAt` opaque of the table are gone. Most carriers moved directories.
- `weightSu2Relations` (`braids-and-knots/q-casimir.lean`): `QuantumSu2Relations` holds on every weight module of U_q(sl_2) over Q(q). It had no instance before.
- `exists_QCasimir_eigenvalue`: for every j >= 0 the module V_j exists and C_q acts on it by [j]_q[j+1]_q. The remark rem:q-casimir-eigenvalue recorded this as not formalised.
- `QWt.casimir_highest_even` (`MathlibExt/QuantumCasimirEigenvalue.lean`): the same over any commutative ring with q and q - q^-1 units.
Axioms: propext, Classical.choice, Quot.sound. Bundle: /mnt/project-files/quantum-group-lane/k-columns.bundle.
Claimed only for this part; next carriers looked at: `BraidRelation`, `RMatrix` (PathIntegrals), `YangBaxterRule`, `TransferMatrixEigenphase`.

## 2026-12-23 - universal R-matrix and Yang-Baxter for every finite type
See qou-86jb: proved on branch claude/project-thread-ulzdgk f357984bc69, owner's card posted. Includes the twist (ribbon element on weight modules) and its value on highest-weight modules. Remaining carriers in the table above are untouched.

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next: the other carriers in its table, with the thread "Prove cited quantum-group results in Lean".
2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next: the other carriers in its table, with the thread "Prove cited quantum-group results in Lean".

2026-12-26 (Wenzl thread): claimed on the coordinator's assignment, then released. A spin-½ instance of `QuantumSu2Relations` was written (issue #19581) but `weightSu2Relations` on main (2026-12-22) already covers every weight module, so it was dropped, no PR. The thread "Prove cited quantum-group results in Lean" owns the remaining carriers. Open items not listed above: a ribbon category with a non-trivial twist as a category instance; the general GPMT ambidextrous trace; surjectivity onto the U_q(gl_d) commutant (`JimboGL` does not claim it).
