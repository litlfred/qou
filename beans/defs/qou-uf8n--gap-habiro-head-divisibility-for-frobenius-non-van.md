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
updated_at: 2026-12-27T19:15:00Z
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
