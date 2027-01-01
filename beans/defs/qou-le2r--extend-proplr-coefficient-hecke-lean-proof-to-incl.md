---
# qou-le2r
$schema: bean/1.0.0
title: Extend prop:lr-coefficient-hecke Lean proof to include q = 1 and the two vanishing clauses
status: completed
type: task
priority: normal
created_at: 2026-12-30T01:02:07Z
updated_at: 2026-12-30T17:35:00Z
parent: qou-5vkl
---

## Defect & Evidence (`origin/main @ 5927ad3d795`)

Cold 3-round-trip `proof-narrative-lean-equiv` review of `prop:lr-coefficient-hecke` (`folio/quantum-observable-universe/mass-habiro-plancherel/lr-coefficient-hecke.{md,ts}`, currently `NEW ... agreement:stale` in `scripts/result-completeness-ratchet.py --check`) found a Class B domain & conjunction gap between `.md` and `lean.ref`:

- `lr-coefficient-hecke.md:1,9` asserts the branching-multiplicity theorem for *"Let $q \in \mathbb{C}^\times$ be **either $1$ or** not a root of unity"* across `n_1, n_2 >= 0` (`n = n_1 + n_2`), and asserts *"It is zero if $\mu \not\subseteq \lambda$ or $|\lambda| - |\mu| \neq |\nu|$."*
- `lr-coefficient-hecke.ts:16,19` points `lean.ref` at `qou:QOU.SchurWeyl.HeckeLR.pairMult_eq_lrCoeff` (`folio/quantum-observable-universe/lean/BraidKnotOctonion/HeckeLittlewoodRichardson.lean:288-294`), which requires `(hq2 : GenericParameter.NotRootOfUnity q)` — **excluding `q = 1`** (acknowledged in `.ts:19`: *"The point $q = 1$ (Step 5 of the proof) is proved in the text only"*), assumes nonempty sizes `m + 1, m' + 1`, and omits the two vanishing conjuncts.

## Done when
1. Without narrowing `lr-coefficient-hecke.md`, prove a bundled Lean theorem covering `(q = 1 \/ GenericParameter.NotRootOfUnity q)` (via the `q = 1` specialization `H_n(1) = C[S_n]` or character specialization), general `n_1, n_2 : Nat`, and the two vanishing conjuncts (`not (mu <= lambda) \/ |lambda| - |mu| != |nu| -> lrCoeff = 0`).
2. Update `lr-coefficient-hecke.ts` `lean.ref` + `.jsonld`, verify single-threaded Lean compilation (`0 sorry`), and record an independent cold `proof-narrative-lean-equiv` review.

## Progress (`2026-12-30T11:35Z` — Owner Card `A3` Approved, Ready PR `#21723` Opened)
- Owner approved Card `A3` (`2026-12-30 ~11:28Z`).
- Opened Ready PR **[`#21723`](https://github.com/litlfred/qou/pull/21723)** (`Closes #21722`, branch `claude/le2r-hecke-lr-q1-and-vanishing-2026-12-30` @ `fc4b1a948eedc2059c75a57f1f40d8cce6e0d709` against `origin/main @ 1416b836a58`, labeled `ready-to-merge`, **`9/9 PASS`** on `merge-guard.ts`), extending `HeckeLittlewoodRichardson.lean` (`lr_coefficient_hecke_complete`) to cover $q = 1$, $0$-strand boundary cases, and both degree and size-mismatch vanishing clauses.

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21723` (`04ffe4d76ad`, `f19b3cc34aa`, owner card `A3` `2026-12-30 11:28Z`): extended `prop:lr-coefficient-hecke` in `BraidKnotOctonion/HeckeLittlewoodRichardson.lean` (`lr_coefficient_hecke_complete`) to cover `q = 1`, `0`-strand boundary cases, and both vanishing clauses, and recorded cold 4-key `proof-narrative-lean-equiv: pass` attestation.
