# Coulomb/shell correlation check: results (run after PREREGISTRATION-coulomb-shell.md, commit bb4295e871)

Spearman ρ of R/n_q against each quantity.

| set | n | ρ with A | ρ with Coulomb/A | ρ with shell/A |
|---|---|---|---|---|
| all A ≥ 21 | 2447 | −0.86 | −0.72 | −0.16 |
| 21–40 | 155 | | +0.71 | −0.21 |
| 41–60 | 179 | | +0.41 | −0.15 |
| 61–100 | 419 | | −0.27 | −0.23 |
| 101–150 | 627 | | +0.35 | −0.08 |
| 151–300 | 1067 | | −0.36 | −0.22 |

Prediction 1 (|ρ(A)| ≥ 0.5): **hit** (−0.86).
Prediction 2 (Coulomb |ρ| < 0.3 within at least 3 bands): **miss**. |ρ| ≥ 0.3 in 4 of 5 bands, so by the preregistered
rule Coulomb is flagged.
Prediction 3 (shell |ρ| ≥ 0.3 within at least 3 bands): **miss**. The shell term stays below 0.3 in every band, so it does
not track the residual.

Reading: the flagged Coulomb correlation changes sign between bands (+ at A ≤ 60 and 101–150, − at 61–100 and above
150). Within a band, Coulomb per nucleon ranks almost like Z/A, so part of this flag is the asymmetry that n_q does not
fully absorb, and not Coulomb itself. The shell term is ruled out as the carrier. A lead from the corpus, not tested
here: the Coulomb radius coefficient needed by data runs from q₀² at A = 3 to the FCC packing 0.829 at heavy A
(PR #11341). Production uses the fixed cell c = q₀², which would put an A-dependent error into the heavy residual in
the direction of the fall-off. Nothing is fitted or wired.
