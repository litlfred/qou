---
# qou-mtwr
$schema: bean/1.0.0
title: 'EPIC: M_tower from the categorical Markov tower (Wedderburn blocks, Frobenius pairing, characters, q-exponentials, polylogs)'
status: in-progress
type: epic
priority: high
parent: qou-10v9
created_at: 2026-11-30T12:10:00Z
updated_at: 2026-12-30T00:01:49Z
---

Owner, 2026-11-30, verbatim: "We should be able to go from the categorical definition of a mouse [Markov] Tower and look it down through the whataburn [Wedderburn] blocks and what not and the frobenius bearing [pairing] and get something like the mass Tower formula that we have or something akin to it. We just need to make sure that we break up all the operators and figure out the characters that are being represented and keep track of all the explanation [exponentials] and poly logarithms. What do we need to do? What gaps do we need to close?" Then "go" (probes P1-P3 before the principles) and "dispath multple agens?" (parallelise).

Fronts (one child bean each): F1 P1+A1+A2 (q-base, Jensen shift, vacuum subtraction, p_minus vs shape parameters); F2 P2+A3 (exact 2-slot cumulant on H3 vs z^2 and [2]_q^-2); F3 P3 (grouped vs Borromean R_k invariance); F4 A4 (closures of (s0 s1^-1)^k, volume additivity); F5 Track B.3 (stabilization-invariance audit).

Established at dispatch (from the code, computations/_li_2_q_util.py li_2_q + li_2_q_negative_continuation): the code's tower term is -Li_2^q(-x) with symmetric [n]_q, which equals h * ln prod_{m>=0} (1 + x q^{-1-2m}), h = q - q^{-1}. q-step q^{-2}, offset q^{-1}, prefactor h. And mass_from_tower_safe adds |prod V| (a partition function) to sum -Li_2^q (log-partition terms): G2 chart mixing is present in the code.

## Children (interactive sessions; owner, 2026-11-30: "i want you to use internactive child siblings for research so i can engage directly. not hidden sessions.")
- F1 q-base / Jensen / vacuum / p₋: session_01EucfRqDLJjMCwMihFjrrTo
- F2 H₃ cumulant vs z²: session_01EucfRnegiSH2V7QWZnkPTc (WIP branch claude/mtower-f2_cumulant_h3-wip; draft: Markov cumulant κ = 0, code pair term not connected)
- F3 presentation invariance: DONE (background agent before the ruling), merged into #10489 at ed803b413. The slot sum S is not a function of the element (ΔS = −0.757 on two words for the same element); Σf(R_k) is a function of the element but not conjugation/Markov invariant. Owner call pending: A/B/C replacement.
- F4 closures / volume: session_01EucfRmX1LDumvLsf5Mw2j2
- F5 stabilization audit: session_01EucfRpZ3hPkK4Pyq7Dnf4b
- F3b (the three slot-sum candidates side by side; owner "try all..."): session_01EucfRmdPJPaA1LWfsZ3Gyd
- F1 DONE, merged (Lean QDilogCoeffHasSum.lean closed; Ursell-connected pair form makes B/A flat; owner card pending in F1).
- F3b DONE, merged (Σf(R_k) values; dual (a) R_k via e = q − σ in TL, (b) theta inversion exact; owner card on duals pending in F3b).
- F5 DONE, merged. Owner: "Markov moves only (Recommended)".
- F6 Markov-invariant Σf(R_k): session_01EucfRnpdm1iB57ReL7upht (owner: "Research invariant form (Recommended)").
- Precision fix: background agent, branch claude/mtower-precision-fix (owner: "fix precision").
- LEMMAS (owner: "Record (a),(b) as lemmas"): (a) R_k = τ(y†y)/τ(e y† e y), y = E_k x, e = q − σ (TL quotient); (b) theta inversion f(x)+f(1/x) = 2f(1) + (h/4 ln q) ln²x + O(e^{−π²/ln q}). Lean follow-up: F3b child.
- F2 DONE, merged (Lean markovWeights_two_slot_factor: grouped Markov cumulant ≡ 0; z² = disconnected moment). Owner: pair term from word order → F2b (same session).
- 12:45Z: this epic is now under milestone qou-mfx1 ("Fix the mass formula"); the def → polylog work moved to sibling epic qou-mfx2.
- 17:45Z: P1–P3 and A1–A5 are done (see docs/audits/2026-11-30-mtower-open-questions.md); B.3 done; B.1 partly (e = q − σ is the Jones projection inside R_k, Lean on TL₂/TL₃). #10489 is going to main.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-mfx1` to nearest legal milestone ancestor `qou-10v9` (`epic` requires a `milestone` parent).
