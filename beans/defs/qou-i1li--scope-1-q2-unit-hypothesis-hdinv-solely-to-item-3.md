---
# qou-i1li
$schema: bean/1.0.0
title: "Scope (1 + q^2) unit hypothesis hdinv solely to Item 3 in thm:markov-trace-ring-level-unique"
status: completed
type: bug
priority: normal
parent: qou-5vkl
tags:
  - stabilization
  - lean-equivalence
  - quantum-observable-universes
targets:
  - "thm:markov-trace-ring-level-unique"
created_at: 2026-12-30T02:05:00Z
updated_at: 2026-12-30T17:35:00Z
---

## Defect & Evidence (surfaced during S6 Wave-4 cold `proof-narrative-lean-equiv` screen, `origin/main @ 6e5cfaac6633`)

- **Content block:** `folio/quantum-observable-universe/quantum-observable-universes/markov-trace-ring-level-unique.{ts,md}` (`thm:markov-trace-ring-level-unique`).
- **Paper statement (`.md:1-9`):** States Items 1 (*Decomposition*) and 2 (*Uniqueness for any $z \in R$*) unconditionally over any commutative ring $R$ and unit $q \in R^{\times}$, and explicitly scopes *"If $1 + q^2$ is a unit in $R$"* solely to Item 3 (*Normalised uniqueness / Jones parameter*).
- **Current `lean.ref` (`.ts`):** `qou:HeckeTemperleyLieb.MarkovTraceUniqueness.markov_trace_ring_level_uniqueness` (`folio/quantum-observable-universe/lean/HeckeTemperleyLieb/MarkovTraceUniqueness.lean:273-295`) places `(hdinv : (1 + q ^ 2) * dinv = 1)` as a top-level theorem hypothesis scoping over all three conjuncts, even though the underlying proofs `span_eq_top` (line 159) and `markov_trace_unique` (line 225) do not depend on `hdinv` (a Class-B extra-hypothesis scope leak on Items 1 and 2).

## Done when
- [x] `markov_trace_ring_level_uniqueness` in `HeckeTemperleyLieb/MarkovTraceUniqueness.lean` moves `(hdinv : (1 + q ^ 2) * dinv = 1)` inside the third conjunct `(∀ dinv, (1 + q ^ 2) * dinv = 1 → ...)` so Items 1 and 2 hold without assuming $1 + q^2 \in R^{\times}$, matching `.md:1-9` (verify zero downstream callers break).
- [x] Cold independent 4-key `proof-narrative-lean-equiv` attestation passes on `thm:markov-trace-ring-level-unique`.

## Progress (`2026-12-30T11:35Z` — Owner Card `A1` Approved, Ready PR `#21715` Opened)
- Owner approved Card `A1` (`2026-12-30 ~11:23Z`) to open all 3 pairwise-disjoint Wave-13 stabilization batches.
- Opened Ready PR **[`#21715`](https://github.com/litlfred/qou/pull/21715)** (`Closes #21714`, branch `claude/bundle-wave4-omitted-conjuncts-2026-12-30` @ `a3c1d6d4db36b313a2eb09fffe60e759b0594d78` against `origin/main @ 1416b836a58`, labeled `ready-to-merge`, **`9/9 PASS`** on `merge-guard.ts`).

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21715` (`e9d18e77b58`, `d2d0bb8d87e`, owner card `A1` `2026-12-30 ~11:28Z`): scoped `(1 + q^2) * dinv = 1` solely to Item 3 in `HeckeTemperleyLieb/MarkovTraceUniqueness.lean` (`markov_trace_ring_level_uniqueness`) and recorded cold 4-key `proof-narrative-lean-equiv: pass` attestation.
