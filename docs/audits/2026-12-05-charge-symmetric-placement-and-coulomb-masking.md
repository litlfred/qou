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

## Displacement test, two Coulomb columns (REVISED after sibling correction)
For 92 pairs (Z<N, same A) the model displacement B(Z,N) − B(N,Z) with a symmetric strong part is the Coulomb difference alone. Mean absolute error against AME2020:

| Coulomb column | symmetric S (R1/R2) | production S (asymmetric) |
|---|---|---|
| lattice `coul_cas` (evaluator column) | 19.7 MeV (model gives ~1/10 of AME) | 8.4 MeV |
| corpus `coulomb_energy_mev` (production since 2026-12-04) | **5.0 MeV** (model/AME ≈ 0.7 to 0.8) | 17.1 MeV (overshoots) |

**First version of this audit was wrong.** It used the lattice column, concluded that production's asymmetry masks a Coulomb that is ten times too weak, and recommended waiting for a Coulomb repair. The Coulomb-unit sibling pointed out that production uses the corpus column; repeated with it (`charge-symmetry-rules-corpus-coulomb.witness.json`), the sign of the conclusion reverses: the charge-asymmetric strong term now *adds* an unphysical displacement (17.1 MeV error) and a symmetric rule cuts the displacement error from 17.1 to 5.0 MeV. The remaining shortfall (ratio 0.75 at A ≈ 45 to 59) is the known radius A-dependence (beans usft/922d), not a placement issue.

Binding-weighted error with the corpus column: R0 20.9 %, R1 18.8 %, R2 23.9 % (A ≥ 17: 21.0 / 18.9 / 24.1). Caveat: this combines the raw evaluator strong term with the corpus Coulomb, which production's pipeline may rescale, so the absolute 20 % is not the production figure; the displacement figures are unaffected by that since S cancels in R1/R2.

## Implication for the beans
* `qou-1pig` / `qou-o16c`: a charge-symmetric placement rule is supported by data on the production Coulomb column (displacement error 17.1 to 5.0 MeV), and is required by charge symmetry. R1 (minority-first) and R2 (mirror average) both achieve it; the choice between them is not derived and is an owner call, not to be made by the weighted error (R1 18.8 % vs R2 23.9 %).
* `qou-r6r0` pairing and `qou-jn4w` shell are untouched.
* Not wired: adopting a rule changes production binding and needs the owner's go and a Conditional row with a Lean class.
