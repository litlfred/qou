# Charge-symmetric placement rules, and the strong-term asymmetry that masks a weak Coulomb column

**Date:** 2026-12-05 · **Beans:** `qou-1pig`, `qou-o16c`, `qou-r6r0`, `qou-h1e0` context · **Follows:** PR 12045 (strong term not charge symmetric)
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/charge_symmetry_rules/PREREGISTRATION.md), written before the run. **Probe/witness:** `charge_symmetry_rules_probe.py`, `charge-symmetry-rules.witness.json` (mpmath 50 dps, proton pin, 562 AME2020 nuclei with 5 ≤ A ≤ 60, 92 mirror-type pairs). Scope (a): diagnostic of the evaluator; nothing wired.

## Literature first
Charge symmetry of the NN force holds to a few percent; mirror and isobaric displacement energies are Coulomb plus small Nolen–Schiffer corrections (Nolen & Schiffer 1969; Auerbach, Phys. Rep. 98 (1983) 273). The strong part must therefore be invariant under p↔n relabelling; this is a structural requirement, not a fit.

## Rules tested (fixed before the run, none picked by accuracy)
R0 production; R1 minority-first, S(min(Z,N), max(Z,N)); R2 mirror average. R1 and R2 are exactly charge symmetric by construction.

## Results
| metric | R0 production | R1 minority-first | R2 mirror average |
|---|---|---|---|
| mean abs relative error, all 562 | 39.4 % | 53.6 % | 48.5 % |
| binding-weighted error Σ\|ΔB\|/ΣB, all | 8.66 % | 7.16 % | 11.42 % |
| binding-weighted, A ≥ 17 | 8.47 % | 6.87 % | 11.36 % |
| mean error, N>Z (365) / N<Z (169) | 12.2 % / 103.7 % | 12.2 % / 150.9 % | 15.8 % / 126.1 % |

The unweighted mean is dominated by weakly bound proton-rich nuclei (relative error against a small B), so quote the weighted row.

**P1** holds (exact by construction). **P2 fails**: the rules move the weighted error by 1.5 to 3 points, not under 1. **P3 holds**: R0's error is very asymmetric between N>Z (signed −0.7 %) and N<Z (signed +87 %).

## The finding that matters: the asymmetry masks a weak Coulomb column
For the 92 pairs (Z<N, same A) the model displacement B(Z,N) − B(N,Z) is, with a symmetric strong part, only the Coulomb difference. Mean absolute error against AME2020:

* symmetric S (R1/R2, Coulomb column only): **19.7 MeV**, the model gives roughly one tenth of the measured displacement (A=5: 0.40 vs 6.59 MeV; A=21: 2.5 vs 22.9; A=49: 6.8 vs 60.6).
* production S (asymmetric): **8.4 MeV**.

So production's charge asymmetry in S supplies most of the displacement energy that the lattice Coulomb column (`coul_cas`) lacks. This is the same cancellation recorded in the binding error anatomy (Coulomb ×10 too weak), now located: a charge-symmetric rule alone does not improve binding, it exposes the Coulomb deficit. The 7.2 % weighted figure for R1 should not be read as an improvement, since it is a different cancellation.

## Implication for the beans
* `qou-1pig` / `qou-o16c`: a symmetric placement rule is required by charge symmetry, but cannot be adopted before Coulomb is repaired, otherwise the mirror pairs get worse (displacement error 8.4 → 19.7 MeV). Order of work: Coulomb scale (unit), then symmetric placement, then asymmetry/pairing terms.
* `qou-r6r0` pairing and `qou-jn4w` shell are untouched by this probe.
* The choice between R1 and R2 is not decided by derivation (both are symmetric); the preferred one is an owner call and must not be chosen by the weighted error.

Not established: that coul_cas is the Coulomb term of the corpus now in production for A ≥ 5 (the p-shell derived f(Z) is wired in other PRs); the displacement test should be repeated with that column.
