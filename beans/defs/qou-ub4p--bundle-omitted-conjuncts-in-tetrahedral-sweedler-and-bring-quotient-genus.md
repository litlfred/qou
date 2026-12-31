---
# qou-ub4p
$schema: bean/1.0.0
title: "Bundle omitted already-proved conjuncts in tetrahedral_sweedler_euler_package and bring_quotient_genus"
status: completed
type: bug
priority: normal
parent: qou-5vkl
tags:
  - stabilization
  - result-completeness
  - lean-equivalence
targets:
  - "prop:tetrahedral-drift-sweedler-mean-and-euler-operator"
  - "prop:bring-quotient-genus"
created_at: 2026-12-30T00:46:00Z
updated_at: 2026-12-31T15:35:00Z
---

## Defect (surfaced during S2 Wave-3 cold `proof-narrative-lean-equiv` review, 2026-12-30)

Two `proved here` propositions point `lean.ref` at package/main theorems that omit already-proved sibling conjuncts from the same module or directory:

1. **`folio/quantum-observable-universe/appendix-standard-model/tetrahedral-drift-sweedler-mean-and-euler-operator.ts` (`prop:tetrahedral-drift-sweedler-mean-and-euler-operator`):**
   - `QOU.StandardModel.TransferChannelCalculus.tetrahedral_sweedler_euler_package` (`folio/quantum-observable-universe/lean/QOU/StandardModel/TransferChannelAndQuantumPressureCalculus.lean:293-310`) omits four sub-claims of `.md` that are already proved right above it in the same file:
     * `unimodular_uniaxial_cometric` (line 139: Item 1 uniaxial cometric determinant $t_{\mathrm{Inv}}^2 t_{\mathrm{Inv}}^2 t^4 = 1$);
     * `(sweedler_geometric_mean_unique ...).1` (line 160: Item 2 forward square $(M_Z s^7)^2 = M_Z M_R$, only `.2` uniqueness was projected);
     * `euler_quantum_pressure_identities.2.1` (line 241: Item 3 $Q_{\mathrm{bulk}} = -q\,\hbar_q^2$);
     * `euler_quantum_pressure_identities.2.2.2.2.2` (line 245: Item 3 $-Q_{\mathrm{bulk}}\,q^{-2} = (q - 1)^2 q^{-3}$).

2. **`folio/quantum-observable-universe/brings-surface/bring-quotient-genus.ts` (`prop:bring-quotient-genus`):**
   - Current `lean.ref`: `qou:RiemannSurfaceField.bring_quotient_genus` (`folio/quantum-observable-universe/lean/QOU/Transcendental/BringsSurface/BringForms/QuotientGenus.lean:33-40`) states Item `(ii)` and the 19-subgroup table (`quotientGenus`), while Item `(i)` (`RiemannSurfaceField.invariant_forms` in `QOU/Transcendental/MathlibExt/RiemannSurfaceQuotient/InvariantForms.lean`) and Item `(iii)` (`strand_forms` in `QOU/Transcendental/BringsSurface/BringForms/StrandForms.lean`) are separate unbundled theorems.

## Done when
- [ ] `tetrahedral_sweedler_euler_package` includes all four omitted sub-conjuncts from `TransferChannelAndQuantumPressureCalculus.lean`.
- [ ] `prop:bring-quotient-genus` points `lean.ref` to a bundled theorem conjoining `(i)` `invariant_forms`, `(ii)` `bring_quotient_genus`, and `(iii)` `strand_forms`.
- [ ] Both blocks pass `result-completeness-ratchet.py` and receive cold independent 4-key `proof-narrative-lean-equiv` attestations.

## Progress (`2026-12-30T11:35Z` — Owner Card `A1` Approved, Ready PR `#21717` Opened)
- Owner approved Card `A1` (`2026-12-30 ~11:23Z`) to open all 3 pairwise-disjoint Wave-13 stabilization batches.
- Opened Ready PR **[`#21717`](https://github.com/litlfred/qou/pull/21717)** (`Closes #21716`, branch `claude/ub3r-ub4p-bundle-omitted-conjuncts-2026-12-30` @ `b52facc7c1b64161051579e2e8c8e8f65139f8f6` against `origin/main @ 1416b836a58`, labeled `ready-to-merge`, **`9/9 PASS`** on `merge-guard.ts`).

## 2026-12-31 — Verified Closed
PR `#21717` (`f708c473cb`, merged 2026-12-30) bundled omitted already-proved conjuncts in `tetrahedral_sweedler_euler_package` and `bring_quotient_genus` and recorded cold 4-key reviews.
