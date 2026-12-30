---
# qou-3zu1
$schema: bean/1.0.0
title: "Bundle all 5 claims of prop:q-laplacian-diagonal-by-degree in QuantumPlaneCovariant"
status: completed
type: bug
priority: normal
parent: qou-5vkl
tags:
  - stabilization
  - lean-equivalence
  - dynamics-of-the-vacuum
targets:
  - "prop:q-laplacian-diagonal-by-degree"
created_at: 2026-12-30T02:05:00Z
updated_at: 2026-12-30T17:35:00Z
---

## Defect & Evidence (surfaced during S6 Wave-4 cold `proof-narrative-lean-equiv` screen, `origin/main @ 6e5cfaac6633`)

- **Content block:** `folio/quantum-observable-universe/dynamics-of-the-vacuum/q-laplacian-diagonal-by-degree.{ts,md}` (`prop:q-laplacian-diagonal-by-degree`).
- **Paper statement (`.md:1-5`):** Asserts five distinct mathematical claims:
  1. Monomial action formula for $\Delta_q(v^a u^b)$;
  2. The monomials $v^a u^b$ span $\mathcal{O}_q$;
  3. $\Delta_q$ acts by the stated scalar on the homogeneous degree-$k$ part;
  4. The homogeneous degree-$k$ parts exhaust $\mathcal{O}_q$;
  5. $\Delta_q$ acts by the same scalar on the $(k+1)$-dimensional irreducible representation.
- **Current `lean.ref` (`.ts`):** `qou:QOU.QuantumGroup.QuantumPlaneCovariant.casimir_on_degree` (`folio/quantum-observable-universe/lean/BraidKnotOctonion/QuantumPlaneCovariantEnd.lean:456-462`), which states claim (3) alone, leaving `casimir_monomial` (line 393, claim 1), `monomial_span` (line 445, claim 2), `iSup_Q` (line 465, claim 4), and `CovariantQLaplacian.casimir_irrep` (`QuantumSl2CovariantLaplacianEnd.lean`, claim 5) unbundled.

## Done when
- [x] A single sorry-free bundled theorem combines `casimir_monomial`, `monomial_span`, `casimir_on_degree`, `iSup_Q`, and `casimir_irrep` matching all 5 claims of `.md:1-5`, and `q-laplacian-diagonal-by-degree.ts` points `lean.ref` to it.
- [x] Cold independent 4-key `proof-narrative-lean-equiv` attestation passes on `prop:q-laplacian-diagonal-by-degree`.

## Progress (`2026-12-30T11:35Z` — Owner Card `A1` Approved, Ready PR `#21715` Opened)
- Owner approved Card `A1` (`2026-12-30 ~11:23Z`) to open all 3 pairwise-disjoint Wave-13 stabilization batches.
- Opened Ready PR **[`#21715`](https://github.com/litlfred/qou/pull/21715)** (`Closes #21714`, branch `claude/bundle-wave4-omitted-conjuncts-2026-12-30` @ `a3c1d6d4db36b313a2eb09fffe60e759b0594d78` against `origin/main @ 1416b836a58`, labeled `ready-to-merge`, **`9/9 PASS`** on `merge-guard.ts`).

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21715` (`e9d18e77b58`, `d2d0bb8d87e`, owner card `A1` `2026-12-30 ~11:28Z`): bundled all 5 claims of `prop:q-laplacian-diagonal-by-degree` (`casimir_monomial`, `monomial_span`, `casimir_on_degree`, `iSup_Q`, `casimir_irrep`), wired `.ts` `lean.ref`, and recorded cold 4-key `proof-narrative-lean-equiv: pass` attestation.
