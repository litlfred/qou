# Where does the shell skewness 4 come from? (2027-01-01)

Owner messages 2027-01-01 18:36Z, *"work all of them"*, and 20:01Z, *"keep working. make sure some one is queued to attack all"*.
Lean: `QOU/Nuclear/ShellSkewnessIndependence.lean`. Script: `computations/probes/shell_skewness/skewness_zero_probe.py`. No production value changes here.

## The term

Between two closures with amplitudes a₀ and a₁ the production arm uses, with f the filled fraction of the shell,

    ((1 − f) a₀ + f a₁) · [ 1 − 6 f (1 − f) − k f (1 − f)(1 − 2f) ],   k = 4 from nucleon number 28 up.

It was introduced in `nilsson_oddodd_qbeta_and_translead_qalpha_probe.py` as a "zero-mean" skewness with a 5 : 1 slope ratio. No derivation of 4 is given.

## What was already known

Stages 10 to 15 of `computations/nuclear/RESULTS_dn2m_stage1.md` tried to derive it. The Fermi-momentum variable gives 0.7 to 1.2, and the model's own levels give
0 or a negative number. The profiles built from the derived gaps do not reproduce it either. So 4 is not derived.

## What is proved now

1. **The closure values and a zero-mean profile leave k free.** Both hold for every k (`eval_zero_shellTerm`, `eval_one_shellTerm`, `mean_profile`), and different k
   give different terms (`shellTerm_injective`). So the properties named when 4 was introduced do not select it.
2. **The term itself does not have mean zero.** Its mean over a shell is k (a₁ − a₀)/60 (`mean_shellTerm`). The profile has mean zero, but the amplitude changes across
   the shell. The mean is that of the continuous variable f.
3. **If the term is required to have mean zero, k = 0** (`mean_shellTerm_eq_zero_iff`), because the two amplitudes differ in every shell from 28 up.
4. **Any other linear condition also fixes one k** (`existsUnique_skewness`), and its value depends on the condition. None that gives 4 is known.

## The production arm uses two different values

The binding and Q_α use the table with k = 4. Q_β uses the table with k = 0 (`sh_tbl_skew4` and `sh_tbl_sym` in the production script). Both are differences of the same
binding energies, so one nucleus has two shell terms. Setting k = 0 everywhere gives one term, with no selected skewness, and it is the only value for which the term has mean zero.
Requiring mean zero is the usual meaning of a shell correction. It is not a premise of QOU, so this is a reason for k = 0 and not a derivation.

## The same skewness in every use (2,548 bindings, 1,051 alpha energies, 1,009 beta energies, 6 alpha half-lives)

These runs describe the effect. They were not used to choose between the values.

| Median error | production (4; Q_β with 0) | 0 everywhere | 4 everywhere |
|---|---|---|---|
| binding | 0.557 % | 0.619 % | 0.557 % |
| rest mass | 0.00574 % | 0.00641 % | 0.00574 % |
| Q_α | 17.93 % | 20.12 % | 17.93 % |
| Q_α, A ≥ 150 | 15.54 % | 19.77 % | 15.54 % |
| half-life, powers of ten | 0.84 | 6.39 | 0.84 |
| Q_β, scored formula | 9.72 % | 9.72 % | 10.70 % |
| Q_β, difference of the two masses | 11.97 % | 11.59 % | 11.97 % |

Most of the half-life change is at ²¹⁰Po, next to the closures 82 and 126: 0.02 becomes 23.3 powers of ten.

## Decision

The owner kept 4 as a chosen number (card 2027-01-01 20:22Z). Values and labels stay. Two things would change that: a QOU premise that fixes the slope of the shell energy
at a closure, or replacing the closed formula by the model's own levels (`RESULTS_dn2m_stage1.md`, arm c1bP), which has no skewness.

The comparison page `nilsson-deformed-shell-and-oddodd-pairing-comparison.md` says "zero-mean cubic skewness" and "no variant selected". The first is true of the profile and
not of the term. The second does not cover the number 4. The page is not edited here.
