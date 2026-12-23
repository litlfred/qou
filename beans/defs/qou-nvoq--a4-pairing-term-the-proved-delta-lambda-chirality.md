---
# qou-nvoq
$schema: bean/1.0.0
title: 'A4: pairing term = the proved Delta_lambda chirality sign'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-07T08:37:42Z
updated_at: 2026-12-23T15:37:00Z
parent: qou-v2om
---

**ROAST:** a single Z/2 from n(lambda) cannot carry the TWO independent parities (N,Z) that the BW pairing term needs (+ / 0 / -). The naive version may be structurally dead. Check whether A-parity supplies the second bit BEFORE running. Insertion point: nowhere -- may already be proved. Cheapest option (hours, bookkeeping).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-05 — housekeeping check (thread "Tidy binding and beta beans")
Cross-reference, route untested. The pairing thread (PR #11746, bean qou-r6r0) found the j = 0 bond channel cannot carry pairing (single bond ≤ 0.48 MeV, seniority 10–14 % of need, both scope (a)), and that the isospin-triplet interface scalar μ₊ gives P = −U-1·ln μ₊ = 1.2785 MeV vs 1.16–1.22 needed for A > 56 (not blind; light band 40 % short); a Conditional row is being written. That is a different object from the Δ_λ chirality sign, so this bean's route is neither confirmed nor excluded. The ROAST above (one Z/2 cannot carry the two parities N, Z) is still the first check. Offered to the pairing thread as a sibling; until it claims, unowned. Stays todo.

## 2026-12-05 — first check answered by bookkeeping (pairing thread, PR #11746)
`QOU/Nuclear/T1InterfacePairing.lean` (sorry-free) proves the β⁻ pairing shift is +P (odd-odd parent), −P (even-even), 0 (odd A). That is three values fixed by two bits: A parity (zero vs nonzero) and, at even A, N parity (sign). So a single Z/2 sign cannot carry it alone; a Δ_λ sign could supply the second bit only together with an A-parity factor. The ROAST's worry is confirmed as stated, and this bean's route survives only as "Δ_λ sign × A-parity". The μ₊ route (conj:t1-interface-pairing) is now wired as a Conditional row (median 59.0 %); it is a different object and does not settle this bean. Not claimed by the pairing thread; stays todo.

## 2026-12-15 — Lean check on main 6fcf4f721e (milestone drain, batch D)
`QOU/Nuclear/T1InterfacePairing.lean` compiles lean-direct: 9 theorems, standard axioms, no sorry. As the 2026-12-05 note says, a single Delta_lambda sign cannot carry the pairing term alone (it needs the A-parity bit too). That is a partial negative answer, which needs an owner reading before the bean closes.

## 2026-12-23 claimed (thread "Derive the asymmetry and pairing energy", session https://claude.ai/code/session_01Qmmkt7Esad6VGmhmBH7qnK)
Question taken: can the packed one-nucleon-per-site network give the missing symmetry energy or any pairing strength? Lean first, over commutative rings; no measured value enters. Not taken: qou-qve5 and qou-8d6i (other threads), the bond weight, the shell term.

## 2026-12-23 result (thread "Derive the asymmetry and pairing energy")
Settled in Lean, negative: for N > Z the sign (-1)^n(lambda) of the spin-isospin diagram does not depend on the parities of N and Z (`sign_ignores_parity`), and for the conjugate diagram it flips between N = 2a+1 and 2a+3 (`conjugate_sign_alternates`). It is not a pairing term, with or without an A-parity factor. Close when the PR merges.
On branch claude/project-thread-tlhozq, 802a3f71d1; audit docs/audits/2026-12-23-packed-network-asymmetry-pairing.md. Owner card pending on the PR.

## 2026-12-23 PR 18356 with the merge steward
Head b3988ff79f, issue #18350, owner tap 13:55:25Z covers the merge. Close this bean when the PR merges.

## 2026-12-23 closed
PR 18356 merged (65a63aff19). The sign of Delta_lambda is not a pairing term: for N > Z it does not depend on the parities of N and Z (`ExchangeRatio.sign_ignores_parity`, `conjugate_sign_alternates`). The pairing strength itself stays open in qou-r6r0.
