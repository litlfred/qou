---
# qou-jkyz
$schema: bean/1.0.0
title: 'Fidelity chart: R̂_k is not invariant under Markov stabilisation; find a stabilisation-invariant chart'
status: completed
type: task
parent: qou-mfx2
created_at: 2026-11-30T23:45:06Z
updated_at: 2027-01-01T20:20:00Z
targets:
    - 'def:mass-tower-colour-fidelity'
---

Owner card answer on F10k (2026-11-30): 'Keep, record defect, fix (Recommended)'. Evidence: F10k PR #10550 (claude/mtower-f10k-levels-vacuum-2026-11-30 @ ab97c963e; f10k_probe.out.txt, f10k_levels_vacuum.lean). Acknowledged in def:mass-tower-colour-fidelity (PR #10538). R̂_1(Wσ^±1) = R̂_1(W) × 3.0051383 or × 5.6202037, the same universal per-crossing factor for every word; closure(σ) has R̂_1 = 3.005. So the provisional chart is not a braid-class invariant.

2026-11-30 (owner on F10l #10551: "Keep, flag presentation-dependent (Recommended)"): no candidate passes both Markov moves at real q > 1. Stabilisation factor universal (c+ = (q^2+1)(q^4+1)/q^6, c- = q^6 c+; Lean stab_factor_plus/minus); conjugation is the obstruction (no unitary dagger at real q > 1, Lean unitary_dagger_obstruction). Chart kept, flagged presentation-dependent in def:mass-tower-colour-fidelity (claude/mtower-presentation-flag-2026-11-30). Remaining: a conjugation-invariant chart (central / character data) or accept presentation dependence.


2026-12-04 (M5, PR #11420): the conjugation half is closed by the centre chart E_Z (owner ruling 18:09Z; N23 retired). The stabilisation half is NOT: on the centre chart the stabilisation ratio is word-dependent (k=1: Hopf sigma0^2 1.929, electron 2.159, trefoil 2.228, G cell 1.344; herm's universal c+ = 3.0051 reproduced as a check), so it cannot be normalised away and the chart is not a link invariant. Probe computations/probes/mtower/m5_centre_stab_probe.py. Lead: E_Z composed with the tower conditional expectation E_n: TL_{n+1} -> TL_n (E_n(x sigma_n) = z x). Production pieces have no stabilisation, so numbers are unaffected. Stays open.

## 2026-12-15 — reconcile note (batch E, session https://claude.ai/code/session_01Qmmkt5DCoqzswwWafzPcYV)
Not recorded here before: PR #11701 (merged 2026-12-05) proves a no-go via markov_weights_eq_qdim (#11693): a tower trace whose block weights are Clebsch–Gordan consistent and Markov-scaled has the quantum dimensions as weights, so every Markov-compatible chart is the Markov trace (x = 1) and E_Z (f^λ-normalised) is not one. What is left is a choice, not a search: use the Markov trace, or keep E_Z and accept presentation dependence. That choice is the owner's; left todo.

## 2027-01-01 closed (thread "Narrow the mass tower's unknowns")
Nothing is left to search or choose. The search ended with the no-go of PR #11701: the only Markov-compatible chart is the Markov trace. The choice was already made by the owner's card of 2026-11-30 (~23:55Z, "Keep, flag presentation-dependent (Recommended)", owner-rulings row). That ruling stands, and no later ruling replaces it. The flag is on the page: `def:mass-tower-colour-fidelity` item 2 on main says the averaged chart "is not a Markov invariant ... so it is not a link invariant ... no production piece contains a stabilisation". Reopen it only if the owner revisits that card.
