# The model's strong part per β⁻ conversion: the +3 MeV constant, and a mirror-symmetry break (2026-12-05)

Bean `qou-ymc9` (parent `qou-2tzh`). Diagnostic only: nothing wired, no number in ACCURACY.md
changes, no coefficient is used anywhere. Preregistration (committed before any number):
`computations/probes/beta_conversion_strong_split/PREREGISTRATION.md`. Probe and witness are next to it.
AME2020 values are the comparison side only.

> **Update, 2026-12-23 (`qou-rpl3`).** Both probes were updated to import the current production binding
> pieces (`strong_contact_budget_pieces` / `strong_contact_budget_mev` with Rule M mirror placement,
> default site-sum `coulomb_energy_mev`, and Richardson-extrapolated `ShellTerm`), restoring exact
> production reproduction: `beta-conversion-strong-split` identity max residual **`9.2e-7 MeV`**
> (baseline M6 constant `+3.06 -> +4.41 MeV`, RMS `2.96 -> 3.09 MeV`; preregistered verdict unchanged:
> scope-(a) negative, `traced_to = []`, with total `ΔS` now passing T2 at `const = 0.44 MeV`,
> `coeff = 0.957`, RMS `1.58 MeV`) and `mirror-placement` identity max residual **`4.994e-7 MeV`**.
> Because production `strong_contact_budget_mev` now incorporates Rule M (`Z > N` diff `4.933e-7 MeV`),
> production and Rule M coincide: M1 mirror-pair median error dropped to **`0.326 MeV`** (mean
> `0.447 MeV`), M2 **`16.14 %`**, M3 **`189.57 %`**, and M4 **`16.22 %`**. The tables below preserve
> the 2026-12-05 pre-adoption baseline.

## 1. Literature and corpus first

* Semi-empirical mass formulas (Weizsäcker–Bethe; Myers–Swiatecki 1966; Duflo–Zuker 1995) carry the
  isospin dependence of the strong binding at fixed A in a symmetry energy that is quadratic in
  N−Z, a_A (N−Z)²/A with volume and surface parts. The only term with a cusp at N = Z is the Wigner
  energy W|N−Z|/A, and W/A is small: W ≈ 30–47 MeV, so about 0.5 MeV per unit of |N−Z| at A = 100.
  Neither shape gives a per-conversion change that stays constant in A.
* Corpus: `2026-12-04-composite-qbeta-error-ablation.md` §3 reads the constant as the A-dependence of
  the missing symmetry energy. `2026-12-04-binding-error-anatomy.md` lists "FCC placement, proton
  sublattice" as an unflagged choice but does not measure what it does. Charge symmetry on a
  single edge (pp = nn = np, T = 1) is proved in #10965. No earlier audit measures the per-conversion
  change of the strong part, or tests it for mirror symmetry.

## 2. Preregistered result: negative (scope a)

1009 measured β⁻ transitions. The pieces add back to production `B_pred` to within 9.8e-7 MeV.

Mean change in each piece per n→p conversion (MeV), by A band:

| A band | n | edge | face | tetra | hinge | strong total | corpus Coulomb |
|---|---|---|---|---|---|---|---|
| 1–19 | 37 | 0.63 | 3.31 | 1.15 | 0.11 | 5.20 | 2.43 |
| 20–59 | 180 | 0.58 | 3.57 | 1.86 | 0.34 | 6.34 | 5.62 |
| 60–149 | 493 | 0.69 | 4.69 | 2.06 | 0.46 | 7.89 | 10.86 |
| 150+ | 299 | 0.71 | 5.23 | 2.15 | 0.51 | 8.59 | 16.05 |

* **T1** (a piece with a constant component: band means agree within 1 MeV, size 1.5–6 MeV). Only the
  tetra piece passes (common value 1.80, spread 0.99).
* **T2** (adding the piece next to the asymmetry, pairing, Coulomb and constant shapes brings the
  constant within ±1 MeV of 0, with the piece's coefficient in [0.5, 2]). Only the face piece passes
  (constant 0.92, coefficient 1.06; rms 2.96 → 1.58 MeV).
* No single piece passes both. **Verdict, as preregistered:** no one piece of the production strong
  part, on its own, supplies the per-transition constant.

## 3. Found after the preregistration (labelled post-hoc; not a test result)

1. **The whole strong change acts as an excess.** Regressing the residual on the shapes plus the
   total strong change ΔS gives a ΔS coefficient of **0.9995**, and the rms drops from 2.96 to
   **1.28 MeV**. Read: the data fit best when the model's own isospin dependence is removed entirely
   and replaced by a quadratic asymmetry shape (coefficient 15.5, comparison only).
2. **ΔS has a constant component that does not follow the asymmetry shape.** Regressed on
   Δ[(N−Z)²/A] plus a constant, ΔS has a constant of **+6.57 MeV**; the face piece alone has
   +3.62 MeV.
3. **Cause: at fixed A, B_strong(Z) has a cusp at N = Z and is not mirror-symmetric.** At A = 100,
   steps of 5 in Z:

   | Z | 40 | 45 | 50 | 55 | 60 |
   |---|---|---|---|---|---|
   | B_strong (MeV) | 797.4 | 840.5 | 873.8 | 789.5 | 699.7 |

   The slope is +6.7 MeV per conversion just below N = Z and −16.9 just above. Both a quadratic
   symmetry energy (zero slope at N = Z) and the Wigner term (≈ 0.5 MeV per unit at A = 100) are far
   smaller. Mirror pairs differ: ⁴⁰Ar / ⁴⁰Ti strong part 320.08 / 289.99 MeV, ¹⁴C / ¹⁴O 95.13 / 98.73,
   A = 100 Z = 40 / 60: 797.4 / 699.7. A = 3 is symmetric.
4. **Mechanism (read from the code, not tested by a separate run).** `TetrahedralSimplicialEvaluator.evaluate` puts protons on
   the preferred sublattice `p_pref` first and on `n_pref` only once it is full. For Z > N the
   neutrons are therefore not on the mirror sites, so swapping p and n is not a symmetry of the
   placement. Face and tetra caps count only mixed simplices, so on a sublattice their count
   grows roughly with min(Z, N), which is linear in |N−Z|: hence the cusp, and a per-conversion
   change that does not shrink with A.

So the +3 MeV constant has a model-side source: the placement rule, through the face and tetra
counts, gives the strong part a linear |N−Z| dependence and breaks the charge symmetry that the
edge rule has. This matches the ablation reading (the model is missing the right symmetry-energy
shape) and names where the wrong shape comes from.

## 4. What changing it would mean (owner call; nothing done)

A placement whose rule commutes with p ↔ n (for example, choose the proton set for Z and take its
complement's mirror for A − Z, or average the two orderings) would restore mirror symmetry, which
the corpus already asserts for the edge (#10965). That is a corpus-derived consistency argument, but
it moves every production `B_pred` number with Z ≠ N, so it waits for the owner (ask-before-changing).
It would not by itself supply a quadratic symmetry energy; the cusp at N = Z would remain unless the
mixed-simplex counts are replaced. Of the 1013 measured β⁻ transitions only 1 has Z+1 > N, so a
mirror-symmetric placement leaves the +3 MeV constant unchanged; the constant needs the |N−Z|
shape on the neutron-rich side replaced. Bean `qou-ymc9` records both points.

## 5. Light-nucleus side note for `qou-oy1r` (same probe, comparison only)

| transition | Δ strong (model) | Δ Coulomb (model) | ΔB model | ΔB AME |
|---|---|---|---|---|
| ³H → ³He | 0 | 0.9482 | −0.9482 | −0.7638 |
| ¹⁴C → ¹⁴N | −0.0177 | 3.3250 | −3.3427 | −0.6259 |

³H: the whole gap is Coulomb (+24 %, bean `qou-922d`). ¹⁴C: the model's strong part barely moves,
while the data need about +2.7 MeV of extra strong binding in ¹⁴N (T = 0 ground state) relative to
¹⁴C (T = 1). That is an isospin (T(T+1)) term, which `QOU/Nuclear/IsospinCasimirTwist.lean` (G2 twist)
already states but production does not use. Production is not changed here.

## 6. Mirror-symmetric placement as a probe (owner tap 2026-12-05 09:54Z)

Preregistration: `PREREGISTRATION-mirror.md` (own commit, before the run). Rule M evaluates the
production strong part with min(Z, N) protons, so p ↔ n is a symmetry; Coulomb is unchanged.
Probe `mirror_placement_probe.py`, witness `mirror-placement.witness.json` (2/2 checks; production
reproduced for Z ≤ N to 9.7e-7 MeV). Production is not changed.

| measure | n | production | rule M |
|---|---|---|---|
| M1 mirror-pair split, median abs error | 226 pairs | 16.00 MeV | **1.41 MeV** |
| M1 same, mean abs error | 226 pairs | 18.80 MeV | 1.71 MeV |
| M2 binding of Z > N nuclei, median rel. error | 227 | 31.56 % | 26.72 % |
| M3 composite β⁻ Q, median rel. error | 1009 | 166.78 % | 166.78 % |
| M4 all nuclei with AME binding, median rel. error | 3547 | 31.94 % | 31.67 % |

Both predictions held: M1 drops (×11), and M3 is unchanged. Under M the mirror split is the corpus
Coulomb difference alone. Its remaining error changes sign with A: for A ≤ 17 the model is above
AME (⁷Be/⁷Li 2.10 vs 1.64 MeV, ¹⁵O/¹⁵N 3.79 vs 3.54), for A ≥ 23 below (³⁹Ca/³⁹K 6.85 vs 7.31, ⁴¹Sc/⁴¹Ca
7.09 vs 7.28). That crossover is the Coulomb shape and radius question of `qou-922d` / PR #10975,
not a strong-part question. Rule M does not touch the +3 MeV β⁻ constant (§4).
