---
# qou-1u28
$schema: bean/1.0.0
title: "Bundle Items 1-3 of prop:muon-lepton-relation-pre-archimedean in MuonBlochRelation.lean"
status: completed
type: bug
priority: normal
parent: qou-5vkl
tags:
  - stabilization
  - lean-equivalence
  - particles-defined
targets:
  - "prop:muon-lepton-relation-pre-archimedean"
created_at: 2026-12-30T02:05:00Z
updated_at: 2026-12-30T17:35:00Z
---

## Defect & Evidence (surfaced during S6 Wave-4 cold `proof-narrative-lean-equiv` screen, `origin/main @ 6e5cfaac6633`)

- **Content block:** `folio/quantum-observable-universe/particles-defined/muon-lepton-relation-pre-archimedean.{ts,md}` (`prop:muon-lepton-relation-pre-archimedean`).
- **Paper statement (`.md:7-9`):** Asserts three numbered items over a commutative ring:
  1. *Readout* (MuonBlochRelation implies LeptonRelation),
  2. *Nothing is lost* (conversely under unit/non-zero-divisor hypothesis),
  3. *Consistency* (existence/consistency when the denominator is a unit).
- **Current `lean.ref` (`.ts`):** `qou:QOU.MassTheory.MuonRelation.MuonBlochRelation.toLeptonRelation` (`folio/quantum-observable-universe/lean/QOU/MassTheory/MuonBlochRelation.lean:77-89`), which formalises Item 1 alone, leaving `MuonBlochRelation.of_leptonRelation` (`MuonBlochRelation.lean:92`, Item 2) and `muonBlochRelation_of_isUnit` (`MuonBlochRelation.lean:104`, Item 3) unbundled in the same file.

## Done when
- [x] `MuonBlochRelation.lean` defines a single sorry-free conjunction theorem bundling Items 1, 2, and 3 (`toLeptonRelation`, `of_leptonRelation`, and `muonBlochRelation_of_isUnit`), and `muon-lepton-relation-pre-archimedean.ts` points `lean.ref` to it.
- [x] Cold independent 4-key `proof-narrative-lean-equiv` attestation passes on `prop:muon-lepton-relation-pre-archimedean`.

## Progress (`2026-12-30T11:35Z` — Owner Card `A1` Approved, Ready PR `#21715` Opened)
- Owner approved Card `A1` (`2026-12-30 ~11:23Z`) to open all 3 pairwise-disjoint Wave-13 stabilization batches.
- Opened Ready PR **[`#21715`](https://github.com/litlfred/qou/pull/21715)** (`Closes #21714`, branch `claude/bundle-wave4-omitted-conjuncts-2026-12-30` @ `a3c1d6d4db36b313a2eb09fffe60e759b0594d78` against `origin/main @ 1416b836a58`, labeled `ready-to-merge`, **`9/9 PASS`** on `merge-guard.ts`).

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21715` (`e9d18e77b58`, `d2d0bb8d87e`, owner card `A1` `2026-12-30 ~11:28Z`): bundled Items 1–3 of `prop:muon-lepton-relation-pre-archimedean` in `QOU/MassTheory/MuonBlochRelation.lean`, wired `.ts` `lean.ref`, and recorded cold 4-key `proof-narrative-lean-equiv: pass` attestation.
