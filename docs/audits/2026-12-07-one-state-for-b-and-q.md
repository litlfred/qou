# One state for binding and for the β⁻ / α Q steps

**Date:** 2026-12-07 (runs finished 2026-12-08) · **Bean:** qou-s1gi (gaps 4 and 5), milestone qou-mfx1 · **Scope:** (a) comparison probe plus six elementary Lean statements; nothing wired, nothing fitted, production unchanged · **Preregistration:** `computations/probes/one_state_b_and_q/PREREGISTRATION.md` (commit 9ba352833f, before any number) · **Probe:** `states.py` (G, E, H), `thermal.py` (T), `score.py` (B, Q, checks), `diag_step.py` (post hoc); outputs `strong-by-state.json`, `thermal-by-nuclide.json`, `binding-by-state.json`, `result.json`, `diag-step.json`, `timing.out.txt`, logs `*.out.txt` · **Lean:** `QOU/Nuclear/OneStateBAndQ.lean`.

Builds on `2026-12-07-beta-average-vs-arranged.md` (the hybrid S_H and `hybrid_step`), `2026-12-07-strong-fixes-and-isoscalar-slope.md` (the C\* base), `2026-12-07-chart-as-trace.md`, `2026-12-07-class-cut-chart.md` and `2026-12-07-bulk-edge-share-derivation.md`. AME2020 enters only on the comparison side.

## Literature checked

* `scripts/library-question-scan.py` on "Gibbs KMS state temperature nuclear binding ordered alloy ground state ensemble average": held `pusz-woronowicz1978` (passive and KMS states; ground states are the zero-temperature limit of KMS states), `kuwahara-saito2020` (ensemble equivalence), `moller1995` (ground-state masses). Reference entries, cited for the frame only: a placement temperature is not fixed by any of them.
* `docs/audits/2026-12-07-kms-versus-uniform-state-literature.md`: the uniform state is the β = 0 KMS state; it concerns the weak vertex and fixes no placement temperature. So arm T's τ_A (the Pauli ladder level spacing) is this probe's preregistered choice, not a derived value.
* Order–disorder frame (Bragg–Williams; Kanamori; Richards–Cahn), as cited in the β-average audit: the random alloy is the uniform average, the ordered FCC ground states are the zero-temperature states.

## The question

On C\* the strong part was read in the arranged state G for binding and in the S_A average E for the β⁻ step. That is two states for one nucleus (gap 5). Here every arm reads B, Q_β⁻ and Q_α from **one** B table: Q_β⁻ − Q_n = B(Z+1, N−1) − B(Z, N) and Q_α − B_AME(⁴He) = B(Z−2, N−2) − B(Z, N).

## Lean (`QOU/Nuclear/OneStateBAndQ.lean`, verified with `lean` against the restored cache)

Over an additive commutative group (S1–S4) or an ordered commutative ring (S5–S6); no measured value, no real number, no division.

| theorem | statement | axioms |
|---|---|---|
| `decay_square` (S1) | one table: Q_β⁻(z, n) + Q_α(z+1, n−1) = Q_α(z, n) + Q_β⁻(z−2, n−2) | propext, Quot.sound |
| `two_table_square_defect` (S2) | β⁻ from B₁, α from B₂: the square fails by exactly the β step of D = B₁ − B₂ minus the same step one α below | propext, Quot.sound |
| `two_table_square_iff` (S3) | the two-table square commutes everywhere iff the β step of B₁ − B₂ is invariant under the α shift | propext, Quot.sound |
| `hybrid_unique` (S4) | on an isobar, the only count with G's value at z0 and V's β step at every z is G(z0) + V(z) − V(z0): H is characterised by these two properties | propext, Quot.sound |
| `expectation_le_max` (S5a) | an expectation in a state (nonnegative weights summing to 1) is at most any bound on the count | propext, Classical.choice, Quot.sound |
| `not_expectation_of_gt_max` (S5b) | a number above the maximum of the count is the expectation in no state | propext, Classical.choice, Quot.sound |
| `two_point_mixture` (S6) | for a ≤ v ≤ b: (b − v)·a + (v − a)·b = (b − a)·v with nonnegative weights summing to b − a (ring-first; normalising gives a two-point state) | propext, Classical.choice, Quot.sound |

Classical.choice enters only through Mathlib's ordered-ring lemmas used by `linarith` and `Finset.sum_le_sum`; there is no local `classical`. So "one state makes Q a consistent difference" is proved by construction (S1), and the two-state reading's inconsistency is an exact, stated defect (S2, S3).

## Preregistered checks

| check | reading | result | verdict |
|---|---|---|---|
| K0 | S at `p_pref` reproduces C\* B to < 1e-6 MeV | strong part to 1.1e-26 MeV; B to 5.0e-7 MeV (the C\* table has 10 digits) | **pass** |
| K1 | one table: square defect 0; two-state reading (β from E, α and B from G) nonzero | single-table max \|defect\| 4e-50 MeV for every arm; two-state: median \|defect\| 0.495 MeV, mean 0.962 MeV over 2,073 squares | **pass** |
| R | fraction of Z ≠ Z0 nuclides with H > S_G; prediction > 50 % | 2,372 / 2,452 = 96.7 %, median excess 39.8 MeV; H is never below the uniform average | **held** (see the caveat below) |
| P-G | B < 4 %, Qβ > 40 % | B 2.79 %, Qβ 69.2 % | **held** |
| P-E | B > 20 %, Qβ < 35 %, Qα worse than G | B 24.8 % (yes), Qβ 134.7 % (no), Qα 243 % vs 94 % (yes) | **failed** (Qβ) |
| P-H | B within 1 point of G; Qβ equal to E's exactly | B 1.62 % vs 2.79 % (1.17 points: no); Qβ 127.8 % vs 134.7 % (no) | **failed** |
| P-T | B within 1 point of G, Qβ within 5 points of G | B 2.80 % vs 2.79 %; Qβ 69.24 % vs 69.18 % | **held** |
| P-one | no state arm (G, E, T) has B < 5 % and Qβ < 30 % | G 2.79 / 69.2; E 24.8 / 134.7; T 2.80 / 69.2 | **held** |

Why P-H fails: H's strong β step equals E's to 9e-27 MeV (`hybrid_step`, re-checked), but the shell term is applied to the result (`ShellAtCell.delta_b` of the pre-shell binding), which is not linear, so the full β step of H differs from E's. The prediction "Qβ equal to E's exactly" was written for the strong step and is false for the full Q. The B part of P-H fails because H is 1.17 points better than G, not within 1.

Why P-E fails: the earlier "E gives the good β step" (arm G1, 24.5 % median, PR #12867) was scored on production's base with the corpus Coulomb. C\* uses the site-sum Coulomb, whose mean β step is −12.4 MeV against an AME mean step of 4.7 MeV; that term, common to every arm, dominates the Q error (post-hoc diagnostic below).

## The table for the owner's card

All arms on the same C\* base (2,542 nuclides; 1,009 β⁻ transitions; 1,051 α parents with Q_α^AME > 0.5 MeV). Medians of |Δ|/value.

| state | is it a state? derivation status | B median (mean) | Qβ⁻ median (\|ΔQ\| MeV) | Qα median (\|ΔQ\| MeV) |
|---|---|---|---|---|
| **G** arranged ground state | a state (δ at one placement); parameter-free (PR #12901 swap search on C\* weights). The placement is a local optimum: the T chain found a higher S for 1,818 / 2,542 nuclides (median +1.64 MeV), and for 36 of the 99 exactly enumerated nuclides G is not the true maximum | **2.79 %** (3.64 %) | **69.2 %** (3.03) | **94.3 %** (4.17) |
| **E** S_A ensemble | a state (uniform = trace on placements, the β = 0 KMS state); exact, parameter-free | 24.8 % (23.9 %) | 134.7 % (6.38) | 243 % (10.6) |
| **H** hybrid | a Reading, characterised by S4 (G's value at Z0, E's β step); **not a state** wherever H exceeds the maximum of S (S5b): proved for 27 of the 81 exactly enumerated Z ≠ Z0 nuclides; above every placement found for 2,296 / 2,452 (93.6 %, median excess 38 MeV) | **1.62 %** (2.95 %) | 127.8 % (6.22) | 96.5 % (4.26) |
| **T** Gibbs, τ_A = Pauli ladder spacing | a state; τ_A is a corpus quantity (3.54 MeV at A = 16, 0.37 MeV at A = 208), but its use as a placement temperature is this probe's choice, not derived. Full set; Metropolis SE median 0.23 MeV | 2.80 % (3.38 %) | 69.2 % (3.26) | 99.4 % (4.40) |
| (reference) two-state reading of the earlier audits: B and α from G, β from E | not one state; breaks the decay square by 0.50 MeV median (S2) | 2.79 % | 134.7 % | 94.3 % |

Band detail. Signed B (%), bands A ≤ 16 / 17–56 / 57–150 / ≥ 151: G +7.6 / +4.3 / −2.0 / −3.1; E −11.0 / −14.8 / −23.4 / −27.1; H +5.4 / +6.0 / +0.9 / +1.0; T −3.5 / +1.7 / −2.1 / −3.1. Qβ⁻ median (%) by band: G 40 / 32 / 60 / 202; E 35 / 47 / 114 / 394; H 34 / 46 / 107 / 396; T 35 / 38 / 61 / 198. Signed median ΔQβ⁻ is negative in every arm (G −3.0, E −6.4, H −6.2, T −3.1 MeV): the model's β step is too small.

## Post hoc (not preregistered, no bar)

* **Where the β error comes from** (`diag_step.py`, mean over the 1,009 transitions of each piece of ΔB, MeV): strong +6.40 (G) / +3.50 (E, H) / +6.42 (T); site-sum Coulomb −12.41 (all); ladder +7.16 (all); shell +0.52 / +0.23 / +0.52 / +0.51 (G / E / H / T); AME +4.74. Replacing the site-sum Coulomb by the production (corpus) Coulomb, with nothing else changed, gives Qβ⁻ medians G 35.7 %, E 60.4 %, H 57.1 %, T 41.6 %. So on C\* no state reproduces the 24.5 % of the earlier two-state reading, and the arranged state is the better β state with either Coulomb.
* **R against the best placement seen** by the swap search or the T chain: 2,296 / 2,452 (93.6 %).

## Departures from the preregistration

1. **T was first run on the fallback subset (633 nuclides) by the interrupted agent without a recorded timing run.** The timing run made on resumption (`timing.out.txt`: 2.1 s at A = 40, 5.4 s at A = 100, 11.0 s at A = 208, one core, under load) projects about 75–80 min on 4 cores, under the 90-min threshold, so the preregistration requires the full set. T was re-run on all 2,542 nuclides (wall time about 85 min); the subset output is kept as `*.subset.*` and its per-nuclide values agree with the full run exactly (same seeds). The table above is the full set. (`result.json` still names the P-T key "on the subset"; with the full run that subset is all 2,542.)
2. `score.py`'s K1 loop was fixed to skip squares with a member missing from an arm's table (it failed on the subset T table); the decay-square membership list now includes (A, Z) and drops a duplicate. No preregistered number changes.
3. The R refinement against the chain's best placement and the β-step diagnostic are post hoc and carry no bar.

## Verdict

* **Gap 5 (one state for B and Q):** settled in form. With one table the decay square commutes by construction (S1); the two-state reading breaks it by an exact defect (S2, S3; 0.50 MeV median on the data). Any of G, E, T is a legitimate single state. H is not a state for most nuclides (S5b, proved on 27 enumerated nuclides, above every found placement for 94 %).
* **The choice on C\* is not close for E:** E loses on every score. G and T are indistinguishable at the table's resolution (T ≈ G above A ≈ 56, where τ_A is far below the per-swap gains; T is lower by about 6 MeV on light nuclei). H has the best binding but is not a state.
* **No single state gives a good Q_β⁻ on C\*:** P-one held. The 24.5 % β median of the earlier two-state reading does not carry over to C\*; the dominant β error is the site-sum Coulomb step, common to every arm, not the placement state.
* **Gap 4 (the chart is a trace):** not addressed by this probe. E is the trace state on placements; G and T are not traces. Choosing G or T leaves gap 4 open; choosing E closes it at the cost of the scores above.
* **G is a local optimum, not a proven ground state** (the chain improves 72 % of nuclides by a median 1.6 MeV): a better global search would move G's numbers, most likely toward more binding.

Recommendation for the card (the owner chooses): **G**, the arranged ground state, as the one state for both B and Q (best state on Q_β⁻ and Q_α, B within 0.01 point of T, parameter-free), with the global-search caveat and gap 4 left open; T only if a derived placement temperature is wanted later, since at the corpus τ it is numerically G.
