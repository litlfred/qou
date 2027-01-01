---
# qou-phb0
$schema: bean/1.0.0
title: Derive or retract the count-to-energy maps for isospin weight count and nucleon shells
status: completed
type: task
priority: normal
created_at: 2026-11-29T23:15:00Z
updated_at: 2026-12-27T16:01:23Z
parent: qou-qdpz
---

#10474 proves the (N−Z)²/(6A) log shape and the closed-shell identity, but FlavourCountEnergy and the shell energy map are named hypotheses with no instance.

Source: thread "Map the open problems behind the accuracy gap" (2026-11-29), map https://claude.ai/artifact/KZbKapybNbD2uVwDsFjwgx, notes /mnt/project-files/accuracy-gap-problems-2026-11-29/.

## Done when
Each map derived, or the route recorded as closed.



## 2026-12-15 — re-checked against the V(2)³ bond ruling (milestone drain qou-sfms, batch A, theme card 'bond' option A)
Still open: the count-to-energy map is not derived here. For V(2)³ the energy unit is the ruled E₀ (2026-11-25, 2026-12-04); an impact map of changing it is in /mnt/project-files/v23-bond-size/energy-unit-downstream-impact.md.
Context: owner ruling 2026-12-14 (V(2)³ is the bond letter, read on spin); PR https://github.com/litlfred/qou/pull/14511 (isospin gap is order h³: (16/9)h³ ≤ Δw ≤ 4h³ on (1, 111/100], leading term ε³ times the q = 1 exchange expectation of s₂₃). Status unchanged.
Thread: session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua



## 2026-12-15 — bond theme, manager option A (milestone drain qou-sfms, round 2, batch compute-binding)
RE-SCOPED, stays open: letter-independent; the count-to-energy maps are still hypotheses.
Context: owner ruling 2026-12-14 (V(2)³ is the bond letter); PR https://github.com/litlfred/qou/pull/14511 (V(2)³ isospin gap is order h³); bond-switch check, draft PR https://github.com/litlfred/qou/pull/14588 (production already uses V(2)³; the spin reading made binding worse, median 0.556% → 3.37%, so production keeps its j-parity split; this corrects the 'read on spin' wording of the earlier note). Session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua



## 2026-12-27 08:08Z claimed
Claimed by 'Derive shell closures and magic numbers': derive FlavourCountEnergy and the shell energy map, or record each route as closed.



## 2026-12-27 08:11Z result (Lean, no data)
Isospin map (FlavourCountEnergy): the route is closed for the energy laws in the corpus.
- In a normalised state the count cancels (already proved).
- In the ruled law E0 log(tr_free/tr_bound), a count that appears a times in the free trace and b times in the bound trace gives E0 (a − b) log(count). Free and bound have the same isospin sector, so it cancels. If only the bound trace carries it, the sign is the opposite of what the class asks.
- The isospin energy of one braid word, which does not depend on A, is not a count energy for any fixed unit.
- A lowest energy does not see how many states a level has: the log of a count is an entropy and would need a temperature.
Shell map: the counts carry no energy information, since the closures are the same for every increasing list of levels. If the energy is additive over quanta (a hypothesis), it is N·ω, and closed shells have 4E = ω n(n+1)(n+2)(n+3). ω stays free; it needs the energy of motion (the energy thread's boundary).
Status: the isospin half is 'route recorded as closed'; retracting FlavourCountEnergy goes on the text-fix owner card. The shell half stays open with one named number, ω. Local in batch 2 at 16d7e8ac61; bundle and note in /mnt/project-files/count-energy-2026-12-27/.



## 2026-12-27 16:02Z: litlfred/qou#20706 merged (97609e3bc0)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
