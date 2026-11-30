---
# qou-mtwr
title: 'EPIC: M_tower from the categorical Markov tower (Wedderburn blocks, Frobenius pairing, characters, q-exponentials, polylogs)'
status: in-progress
type: epic
priority: high
created_at: 2026-11-30T12:10:00Z
updated_at: 2026-11-30T12:10:00Z
---

Owner, 2026-11-30, verbatim: "We should be able to go from the categorical definition of a mouse [Markov] Tower and look it down through the whataburn [Wedderburn] blocks and what not and the frobenius bearing [pairing] and get something like the mass Tower formula that we have or something akin to it. We just need to make sure that we break up all the operators and figure out the characters that are being represented and keep track of all the explanation [exponentials] and poly logarithms. What do we need to do? What gaps do we need to close?" Then "go" (probes P1-P3 before the principles) and "dispath multple agens?" (parallelise).

Fronts (one child bean each): F1 P1+A1+A2 (q-base, Jensen shift, vacuum subtraction, p_minus vs shape parameters); F2 P2+A3 (exact 2-slot cumulant on H3 vs z^2 and [2]_q^-2); F3 P3 (grouped vs Borromean R_k invariance); F4 A4 (closures of (s0 s1^-1)^k, volume additivity); F5 Track B.3 (stabilization-invariance audit).

Established at dispatch (from the code, computations/_li_2_q_util.py li_2_q + li_2_q_negative_continuation): the code's tower term is -Li_2^q(-x) with symmetric [n]_q, which equals h * ln prod_{m>=0} (1 + x q^{-1-2m}), h = q - q^{-1}. q-step q^{-2}, offset q^{-1}, prefactor h. And mass_from_tower_safe adds |prod V| (a partition function) to sum -Li_2^q (log-partition terms): G2 chart mixing is present in the code.
