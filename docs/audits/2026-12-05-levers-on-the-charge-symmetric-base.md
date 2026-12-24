# Which lever moves binding error on the charge-symmetric base

**Date:** 2026-12-05 · **Beans:** `qou-o16c`, `qou-1pig`; context `qou-h1e0`, `qou-r6r0`, `qou-jn4w`, `qou-brng` · **Follows:** PR 12049
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/symmetric_base_levers/PREREGISTRATION.md) (before the run; **6 trials**, 561 AME2020 nuclei, 5 ≤ A ≤ 60). **Probe/witness:** `symmetric_base_levers_probe.py`, `symmetric-base-levers.witness.json`. Scope (a), diagnostic, nothing wired.

## Literature first
Charge symmetry of the NN force (Nolen–Schiffer 1969; Auerbach 1983). Kinetic symmetry energy of a degenerate Fermi gas, a_kin = ε_F/3 (Bethe–Weizsäcker lineage), taken as derived from the corpus (PR 11262, not retuned).

## Setup
Production formula as in `mass_table_comprehensive.py`: B = S(Z,N) − E_C(corpus) + shell(B_pre). Trials: T0 production; T1 minority-first S; T2 mirror-average S; T3 T0 + Pauli ladder −a_kin(N−Z)²/A; T4 = T1 + ladder; T5 = T2 + ladder.

## Results (binding-weighted |ΔB|/B; signed in brackets)
| trial | all | A ≥ 16 | \|N−Z\| ≥ 4 | \|N−Z\| ≤ 1 |
|---|---|---|---|---|
| T0 production | 21.4 % (−20.8) | 21.5 (−21.3) | 20.9 | 21.5 |
| T1 minority-first | **19.3 %** (−18.6) | 19.4 (−19.1) | 18.7 | 20.7 |
| T2 mirror average | 24.5 % (−24.1) | 24.7 | 25.4 | 21.4 |
| T3 ladder | 25.1 % (−25.1) | 25.3 | 26.2 | 21.5 |
| T4 R1 + ladder | 22.9 % | 23.2 | 23.8 | 20.8 |
| T5 R2 + ladder | 28.4 % | 28.7 | 31.0 | 21.5 |

For A 5–15 the signed error is near zero (+1.4 % production) and the ladder helps there (T0 17.0 % → T4 11.7 %).

## Reading against the predictions
* **P1** (placement changes weighted error < 3 points): holds for T1 (−2.1), marginally fails for T2 (+3.0).
* **P2** (ladder beats placement for |N−Z| ≥ 4): **fails**. The ladder lowers the *unweighted* mean error (44.9 → 29.2 %) but raises the weighted one (21.4 → 25.1 %), because it subtracts binding from a base that is already under-bound.
* **P3** (the leading lever is not placement): **holds, more sharply than predicted.** For A ≥ 16 the signed error is −21 % *even for |N−Z| ≤ 1* (−21.4 %): production under-binds N ≈ Z nuclei by the same fraction as neutron-rich ones. So the dominant error is a **uniform strong deficit** (`qou-h1e0`), not asymmetry, pairing or placement. The asymmetry ladder is a second-order term that only pays off after the uniform deficit is closed.

## Implications
* Order of work for the beans: h1e0 (uniform deficit) first; then ladder (o16c) and symmetric placement (1pig) are correctly signed corrections; pairing (r6r0) and shell (jn4w) after.
* Placement: T1 improves, T2 worsens on this metric. Not used to choose between them (owner call, see PR 12049).
* Ladder wiring now would worsen the weighted error; it should wait for the strong-deficit repair, or ship together with it.

## Caveats
* **Baseline gap traced.** The committed `mass-table-comprehensive.witness.json` (computed 2026-12-04T20:06Z) gives 24.8 % weighted on the same 558-561 nuclei; current code gives 21.4 %. Cause: the witness carries the corpus Coulomb at `cell="one"` (c = 1), exactly: 16O E_C = 14.868286 MeV, 40Ca 67.900610, which equal `coulomb_energy_mev(Z, A, cell="one")` to 8 digits; the code default is now `cell="q0sq"` (c = q0²: 12.0679, 55.1118). Swapping only the Coulomb cell in the witness rows gives 21.453 %, against 21.448 % from the full recomputation (the shell term, recomputed from each pre-shell binding, accounts for the remaining 0.005 points). So the witness is stale against the code by one Coulomb-cell change, nothing else. Not regenerated here: it is a derived artifact of another arc, and any number quoted from it (24.8 %) is the c = 1 value. Beans: flag for the owner.
* A ≤ 60 only, for evaluator cost. The shell term is the corpus's float64-intentional one.
