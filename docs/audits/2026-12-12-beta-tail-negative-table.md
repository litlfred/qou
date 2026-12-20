# Beta mean-error tail: what moves it and what does not (2026-12-12)

Scope: diagnostics only, preregistered in `computations/probes/beta_tail_drivers/PREREGISTRATION.md`, nothing fitted, wired or removed from any score. Baseline: B_pred_MeV column on current main (1009 beta- transitions, median relative error 122.1 %, mean 381.5 %).

## Literature first
Volume and surface terms of the liquid drop (Weizsacker 1935; Bethe and Bacher 1936) depend on A only and cancel exactly in B(A,Z+1) - B(A,Z); only terms depending on Z or N-Z enter Q. Consequence (scope b, invariant: A-only terms cancel at fixed A): a volume/surface mis-split cannot be the source of the binding-difference error.

## Results
| Part | Lever | Test | Result | Verdict |
|---|---|---|---|---|
| 1 | Tail share | top 5 % of rows carry what share of the sum | 54.7 %; 41 of 50 have Q_exp < 0.5 MeV; binding rms tail 5.5 vs rest 7.3 MeV | denominator effect |
| 2 | Isospin slope (leave-tail-out) | R2 out of sample on the 16 small-Q rows | -0.47 | falsified (scope a) |
| 3 | SU(4) Casimir (PR 13722 R3) | tail mean 102.2 -> 99.9, 8 of 16 improve | tail not moved | negative |
| 4 | Pairing, P x [3]/[2]^2 / sqrt(A), unfitted | tail rms +0.09 %; all-median -0.6 % | falsified (scope a) | negative |
| 5 | Committed shell term, ablation | median step 0.45 MeV on tail; removing it worsens all-median 4.2 % | helps bulk, cannot close tail | negative for tail |
| 6 | Corpus Coulomb step | needed change 16-55 % reduction on 12 rows, +1 to 21 % on 4 | no single scale fixes both | negative |
| 7 | Volume/surface (A-only) | Spearman(A, dDB) = 0.011; mean dDB < 0 in all four A bands (-9.7, -6.3, -5.6, -5.5 MeV) | A-independent offset | cancels by construction |

## What the table says
1. The tail is mostly a denominator effect (Q_exp below 0.5 MeV).
2. dDB is negative for 83-93 % of all rows in every A band, about -5.5 to -9.7 MeV per Z step, with no A trend. So there is a roughly constant under-binding of the daughter relative to the parent at every A. It is not volume or surface (they cancel), and the slope, Casimir, pairing, shell and Coulomb-shape levers each leave it essentially unchanged. A constant per-Z-step offset of this size is what the diagnostic shape regression calls the constant (3.3 MeV after the shapes); its origin is the open item. Candidates are the proton/neutron site asymmetry of the contact budget itself (the unlike-bond share) and the Coulomb step reference. Not tested here.
3. The other end of the distribution (Q_exp at or above 5 MeV, 444 rows) has median 0.87 and mean 0.90 relative error with dDB rms 9.1 MeV: the same offset, amplified less because Q is large.

## Not done
Applying PR 13734's proton Coulomb shape: no corpus map from its D_F shift to MeV exists, so any map would be a fit. Part 3 depends on a per-transition column from PR 13722 whose baseline mean differs from this probe's.

## Part 8: where the constant offset sits (decomposition, model untouched)
Exact frame, means over 1009 transitions, MeV per Z step: dDB = d(strong) - d(E_C) + d(shell) - d(B_AME) = 7.727 - 9.053 + 0.242 - 4.741 = -5.825, where strong = B_pred + E_C - B_shell is read from the committed witness.
- The committed strong budget is not charge-symmetric: it gains 7.73 MeV per Z step (prediction P14 falsified).
- Against the corpus Coulomb step the charge-corrected AME step d(B_AME) + d(E_C) is +13.79 MeV. The strong budget supplies 7.73: a shortfall of 6.07 MeV, shell adds 0.24.
- Candidate C2 (wrong Coulomb reference) does not explain it: the literature liquid-drop step (a_C = 0.711 MeV, comparison only) is 12.97 MeV against the corpus 9.05, which raises the required strong gain to 17.71 MeV and the shortfall to 9.98 MeV.
- Reading: the offset is in the strong budget's isospin gain per n to p conversion, about 44 % short of the needed 13.79 MeV on the corpus Coulomb reference. The unlike-bond (p-n) share is the candidate inside that budget; this decomposition does not test it separately, because the budget is not split by bond class in the witness. Needs a comparison column built from the contact budget by bond class (a model-side change, owner call).
