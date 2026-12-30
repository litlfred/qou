---
# qou-066y
$schema: bean/1.0.0
title: "Bundle Item 1 and restore 20*q <= 23 domain on Item 3 in prop:proton-identity-second-mass-functional"
status: completed
type: bug
priority: normal
parent: qou-5vkl
tags:
  - stabilization
  - lean-equivalence
  - mass-archimedean-realisation
targets:
  - "prop:proton-identity-second-mass-functional"
created_at: 2026-12-30T02:05:00Z
updated_at: 2026-12-30T17:35:00Z
---

## Defect & Evidence (surfaced during S6 Wave-4 cold `proof-narrative-lean-equiv` screen, `origin/main @ 6e5cfaac6633`)

- **Content block:** `folio/quantum-observable-universe/mass-archimedean-realisation/proton-identity-second-mass-functional.{ts,md}` (`prop:proton-identity-second-mass-functional`).
- **Paper statement (`.md:3-5`):** States three numbered items:
  1. $P$ is not a ruled-tower rest mass (`ProtonTowerPoleOrder.identity_ne_tower_mass`);
  2. $P$ is not a paired-tower mass on $1 < q \le 21/20$, $v \ge 2$;
  3. The cleared inequality $12 q^2 (q^2 - 1) \le ([2]_q^2 - 1)(q^4 + 1)$ holds on $1 < q \le 23/20$ (and hence covers our local ambient patch benchmark $q_0 \approx 1.110 < 1.15 = 23/20$).
- **Current `lean.ref` (`.ts`):** `qou:QOU.MassTheory.MTower.ProtonSecondFunctional.identity_split` (`folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/ProtonSecondFunctional.lean:348-356`):
  1. Omits Item 1 (`ProtonTowerPoleOrder.identity_ne_tower_mass`) completely; and
  2. Places `(hq21 : 20 * q ≤ 21)` as a top-level hypothesis outside both conjuncts, narrowing Item 3 from `twelve_tower_sized`'s proved domain `20 * q ≤ 23` (line 310) down to `20 * q ≤ 21` ($q \le 1.05$, which excludes $q_0 \approx 1.110$!).

## Done when
- [x] `ProtonSecondFunctional.lean` exposes a sorry-free bundled theorem covering all three items with `(hq21 : 20 * q ≤ 21)` scoped to Item 2 and `(hq23 : 20 * q ≤ 23)` on Item 3 (`twelve_tower_sized`), and `proton-identity-second-mass-functional.ts` points `lean.ref` to it.
- [x] Cold independent 4-key `proof-narrative-lean-equiv` attestation passes on `prop:proton-identity-second-mass-functional`.

## Progress (`2026-12-30T11:35Z` — Owner Card `A1` Approved, Ready PR `#21715` Opened)
- Owner approved Card `A1` (`2026-12-30 ~11:23Z`) to open all 3 pairwise-disjoint Wave-13 stabilization batches.
- Opened Ready PR **[`#21715`](https://github.com/litlfred/qou/pull/21715)** (`Closes #21714`, branch `claude/bundle-wave4-omitted-conjuncts-2026-12-30` @ `a3c1d6d4db36b313a2eb09fffe60e759b0594d78` against `origin/main @ 1416b836a58`, labeled `ready-to-merge`, **`9/9 PASS`** on `merge-guard.ts`).

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21715` (`e9d18e77b58`, `d2d0bb8d87e`, owner card `A1` `2026-12-30 ~11:28Z`): bundled Item 1 and restored `20 * q <= 23` domain on Item 3 in `QOU/MassTheory/MTower/ProtonSecondFunctional.lean`, wired `prop:proton-identity-second-mass-functional`, and recorded cold 4-key `proof-narrative-lean-equiv: pass` attestation.
