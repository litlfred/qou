<!-- claude-projects-attribution: {"github_login":"litlfred/qou"} -->
# Noble-gas ionization peaks, ordinal test: findings (bean qou-zf2c)

Preregistration: `2026-12-19-ionization-ordinal-preregistration.md` (pushed before the probe read any ionization energy). Probe `computations/probes/ionization_ordinal_probe.py`, output `ionization_ordinal.out.json`; data NIST ASD ionization-energy table fetched for zf2b. Scope (a); nothing wired.

## Result
- O1 FAIL. The rule gives IE_pred(He, Ne, Ar, Kr) = 2.00, 8.00, 3.56, 2.00 Hartree, i.e. the order Ne > Ar > He = Kr, not the observed He > Ne > Ar > Kr (24.59, 21.56, 15.76, 14.00 eV). The parenthetical numbers in my preregistration text ("2.00, 0.125, ...") were written before computing and are wrong; the rule as stated gives the values above, and O1 is judged on the rule, not on that parenthesis. The cause is the same-shell non-screening convention: it gives helium Z_eff = 2, so the n = 1 shell is not penalised for its two electrons screening each other, while Ne, Ar, Kr all get Z_eff = 8.
- O2 pass: in each of periods 1 to 4 the noble gas has the largest IE_pred (He, Ne, Ar, Kr).
- O3 pass: Spearman rho = 0.872 between IE_pred and the observed first ionization energy over Z = 1..36 (threshold 0.6, fixed beforehand).

## What this does and does not show
The within-period noble-gas peak and the overall ordering follow from core screening alone with no parameter; the group trend (He > Ne > Ar > Kr) does not, because the screening-only rule cannot see the same-shell electron-electron term that matters most in helium. I did not repair the rule after seeing O1; a version that screens same-shell electrons by a fraction would be a new, preregistered test and the fraction would have to be derived, not fitted. The size of IE_pred is not scored (it overshoots by a factor 2 to 4).
