---
# qou-nqy2
$schema: bean/1.0.0
title: "Bundle Items 1-3 of prop:chern-simons-orientation (mirror, translate, exists_add_eq, amphichiral)"
status: completed
type: bug
priority: normal
parent: qou-5vkl
tags:
  - stabilization
  - lean-equivalence
  - appendix-surreals
targets:
  - "prop:chern-simons-orientation"
created_at: 2026-12-30T02:05:00Z
updated_at: 2026-12-30T17:35:00Z
---

## Defect & Evidence (surfaced during S6 Wave-4 cold `proof-narrative-lean-equiv` screen, `origin/main @ 6e5cfaac6633`)

- **Content block:** `folio/quantum-observable-universe/appendix-surreals/chern-simons-orientation.{ts,md}` (`prop:chern-simons-orientation`).
- **Paper statement (`.md:3-8`):** States three numbered items:
  1. Complex volume under reflection $\mathbb{H}^3/\bar{\Gamma}$ gives $\overline{V}$ and under conjugation $\mathbb{H}^3 / g \Gamma g^{-1}$ gives $V$;
  2. An orientation-reversing isometry $M \to M'$ gives $\mathrm{CS}(M') = -\mathrm{CS}(M) \pmod{\pi^2}$;
  3. If $M$ is amphichiral, $2\,\mathrm{CS}(M) = 0 \pmod{\pi^2}$.
- **Current `lean.ref` (`.ts`):** `qou:QOU.HyperbolicVolume.Neumann.IsChernSimons.exists_add_eq` (`folio/quantum-observable-universe/lean/QOU/Transcendental/HyperbolicVolume/Neumann/Orientation/ExistsAddEq.lean:27-33`), which formalises Item 2 alone, leaving `IsComplexVolume.mirror`, `IsComplexVolume.translate` (Item 1), and `IsChernSimons.amphichiral` (Item 3) unbundled across sibling `Orientation/*.lean` files.

## Done when
- [x] An aggregator theorem in `QOU/Transcendental/HyperbolicVolume/Neumann/Orientation/` bundles Items 1 (`mirror` + `translate`), 2 (`exists_add_eq`), and 3 (`amphichiral`) without `sorry`, and `chern-simons-orientation.ts` points `lean.ref` to it.
- [x] Cold independent 4-key `proof-narrative-lean-equiv` attestation passes on `prop:chern-simons-orientation`.

## Progress (`2026-12-30T11:35Z` — Owner Card `A1` Approved, Ready PR `#21715` Opened)
- Owner approved Card `A1` (`2026-12-30 ~11:23Z`) to open all 3 pairwise-disjoint Wave-13 stabilization batches.
- Opened Ready PR **[`#21715`](https://github.com/litlfred/qou/pull/21715)** (`Closes #21714`, branch `claude/bundle-wave4-omitted-conjuncts-2026-12-30` @ `a3c1d6d4db36b313a2eb09fffe60e759b0594d78` against `origin/main @ 1416b836a58`, labeled `ready-to-merge`, **`9/9 PASS`** on `merge-guard.ts`).

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21715` (`e9d18e77b58`, `d2d0bb8d87e`, owner card `A1` `2026-12-30 ~11:28Z`): bundled Items 1–3 (`mirror`, `translate`, `exists_add_eq`, `amphichiral`) of `prop:chern-simons-orientation`, wired `.ts` `lean.ref`, and recorded cold 4-key `proof-narrative-lean-equiv: pass` attestation.
