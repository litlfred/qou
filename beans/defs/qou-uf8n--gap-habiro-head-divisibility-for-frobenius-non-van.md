---
# qou-uf8n
$schema: bean/1.0.0
title: 'LEAN: prove Frob_p != 0 at every prime for the atomic Markov trace (six-factor cyclotomic non-divisibility; computed in habiro_frobenius_all_primes_probe)'
status: in-progress
type: task
priority: normal
tags:
    - 13a-sweep
created_at: 2026-12-27T18:05:00Z
updated_at: 2027-01-01T22:40:31Z
parent: qou-rtxm
---

From qou-lwyo: non-vanishing of frobenius_at p at every prime reduces to whether a0 + a1(1-zeta) is divisible by (1-zeta)(1-zeta^2) in Z[zeta_2p], for the first two Habiro coefficients of the atomic Markov trace. Not closed and no instance given there. Done when: the divisibility is decided from the coefficient data and, if it fails for every p, the non-vanishing is stated and proved in Lean.

Opened by the 13a sweep (qou-7sin) because qou-lwyo is completed while this residue had no live tracker.

## 2026-12-27T18:45Z — the divisibility question is already answered; rescoped to the Lean leg

I opened this bean without a full corpus grep. `computations/probes/habiro_frobenius_all_primes_probe.py` (witness `habiro-frobenius-all-primes-probe.witness.json`, 2026-10-05) settles the question this bean asks, more strongly:

- the head criterion `(z;z)_j | head_j` is equivalent to `(z;z)_j | P(zeta)` (158 cells, 0 disagreements), so it is strictly weaker than asking `P(zeta) != 0`;
- decided directly: `P = NUM/G` with `G` a monomial and `NUM` a product of powers of six fixed polynomials (tau_p deg 44, tau_n 36, positive 6, negative 0, averaged 8, averaged_weighted 20). `Phi_2p` divides none of the six at any prime up to the degree bound, and cannot above it, so `frobenius_nonzero_at_every_prime: true` for every (Z, N);
- `G(-1) = 1` is derived, so the `A` closed form is derived.

All exact, no float. So nothing is left to compute. What is left is the Lean half of the done-when: the six-factor cyclotomic non-divisibility is a Python certificate only. Lean has the criterion (`habiroEval_ne_zero_of_head_not_dvd`) and `MotivicGaloisCharacter.frobenius_realize_ne_zero` as a class field, but no theorem proving `Frob_p != 0` for the atomic trace. Retitled to that.

- 2026-12-27T19:15Z claimed by thread "Drain stability epic, fourth sibling".

## 2026-12-27T20:10Z — Lean leg written and checked; waiting on the owner's PR call

`QCalculus/AtomicTraceFactorCyclotomic.lean` (not yet on any branch; copy at /mnt/project-files/uf8n/). For every prime p it proves that the cyclotomic polynomial Phi_{2p} does not divide the numerators of tau_p, tau_n, averaged, averaged_weighted or positive, in u with q = u^2. The negative numerator is a constant, so it needs no proof. The proof has two steps. Degree: Phi_{2p} | F with F != 0 forces phi(2p) <= deg F, so p <= deg F + 1. Then, for each of the 42 remaining (factor, prime) cases, a prime l = 1 mod 2p and a primitive 2p-th root r in ZMod l with F(r) != 0, all checked by `decide`. lean-direct exit 0 in about 10 s; `#print axioms` shows only propext, Classical.choice and Quot.sound; no sorry, no native_decide. Not covered: the step P = NUM / G with NUM a product of these factors is still only in the probe. Per AGENTS.md (ask before a math PR), the PR is offered on a card.

## 2026-12-27T18:30Z — PR #20933 opened (owner card: separate PR)

https://github.com/litlfred/qou/pull/20933, branch claude/uf8n-trace-factor-cyclotomic-2026-12-27, head 5b57f2a136. lean-direct exit 0, KG PASS, preflight pass, strangler clean. Close this bean when it merges.

## 2027-01-01T22:04:17Z — PR #20933 merged; bean left open (thread "Drain public release and backlog epics")
The six-factor cyclotomic non-divisibility (AtomicTraceFactorCyclotomic.lean) is on main. The bean stays open, because its full subject, Frob_p != 0 for the atomic Markov trace, still needs the step P = NUM / G with NUM a product of these factors, which is only in habiro_frobenius_all_primes_probe. Released to todo; no one holds it.

## 2027-01-01T22:05:58Z — claimed (thread "Drain public release and backlog epics")
Coordinator handed it here: land the P = NUM / G step in Lean so Frob_p != 0 closes.


## 2027-01-01T22:40Z — Lean done on branch, PR awaiting owner card

Branch claude/uf8n-frobenius-nonzero-2027-01-01 (8e15071c8a): QCalculus/AtomicTraceFrobeniusNonzero.lean. Ring-first (CommRing R, no division). Proves atomicDen*T = NUM(u) (P = NUM/G cleared), Phi_2p divides no NUM, T != 0 at every primitive 2p-th root (char-0 domain), every prime, every (Z,N); no pole. lean-direct exit 0 on v4.35.0, standard axioms only, strangler ratchet clean. Still taken as input (not Lean): the closed-form shape of the trace (closed_form_tau_M) and the tau_p/tau_n numerator/denominator data from the probe witness. KG check fails on main for an unrelated platform import (meqou-standard-model compositePublication).
