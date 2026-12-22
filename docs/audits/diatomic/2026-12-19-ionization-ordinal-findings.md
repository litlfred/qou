<!-- claude-projects-attribution: {"github_login":"litlfred/qou"} -->
# Noble-gas ionization peaks, ordinal test: findings (bean qou-zf2c)

Preregistration: `2026-12-19-ionization-ordinal-preregistration.md` (pushed before the probe read any ionization energy). Probe `computations/probes/ionization_ordinal_probe.py`, output `ionization_ordinal.out.json`; data NIST ASD ionization-energy table fetched for zf2b. Scope (a); nothing wired.

## Result
- O1 FAIL. The rule gives IE_pred(He, Ne, Ar, Kr) = 2.00, 8.00, 3.56, 2.00 Hartree, i.e. the order Ne > Ar > He = Kr, not the observed He > Ne > Ar > Kr (24.59, 21.56, 15.76, 14.00 eV). The parenthetical numbers in my preregistration text ("2.00, 0.125, ...") were written before computing and are wrong; the rule as stated gives the values above, and O1 is judged on the rule, not on that parenthesis. The cause is the same-shell non-screening convention: it gives helium Z_eff = 2, so the n = 1 shell is not penalised for its two electrons screening each other, while Ne, Ar, Kr all get Z_eff = 8.
- O2 pass: in each of periods 1 to 4 the noble gas has the largest IE_pred (He, Ne, Ar, Kr).
- O3 pass: Spearman rho = 0.872 between IE_pred and the observed first ionization energy over Z = 1..36 (threshold 0.6, fixed beforehand).

## What this does and does not show
The within-period noble-gas peak and the overall ordering follow from core screening alone with no parameter; the group trend (He > Ne > Ar > Kr) does not, because the screening-only rule cannot see the same-shell electron-electron term that matters most in helium. I did not repair the rule after seeing O1; a version that screens same-shell electrons by a fraction would be a new, preregistered test and the fraction would have to be derived, not fitted. The size of IE_pred is not scored (it overshoots by a factor 2 to 4).

## Addendum: is there a derived same-shell screening fraction? (literature and corpus check)

Asked after O1 failed: does the corpus or the literature give a same-shell screening fraction that is derived, not fitted? Slater's rules and Clementi-Raimondi constants are empirical or fitted and do not qualify.

Searched: `library/INDEX.md` and the section texts for Slater, Clementi, effective nuclear charge; `docs/` and `folio/` for screening; the existing audits that name screening. Not searched: the `ocr/` tier, and papers outside the library (no network route beyond the allowlist was tried).

Found:
- **Derived, but not a general fraction.** The variational two-electron result for a 1s pair is Z_eff = Z - 5/16, from the exact first-order integral <1/r12> = 5Z/8. It is derived with no fit, but it covers only the 1s pair (He and He-like ions), not same-shell electrons in n >= 2, which is what the failed O1 ordering needs. I did not find a closed-form same-shell fraction for n >= 2 in the corpus; for those shells the screening comes out of Slater-integral (Hartree-Fock) calculation, not out of a single fraction.
- **Derived by computation, corpus.** `docs/audits/2026-11-24-confinement-layer-mulliken-stoichiometry-5lct.md` records a zero-empirical-screening Roothaan solver for Z = 1..10 with about 6.5 % mean error on first ionization energies. That is a numerical solution, not a screening rule, covers only Z <= 10 (He and Ne but not Ar or Kr), and I have not reproduced it, so I cannot use it to test the He > Ne > Ar > Kr ordering.
- **Imported empirical.** Slater and Clementi-Raimondi arms in the water probes are imported fits (see `docs/audits/2026-12-17-accuracy-conditional-rows-audit.md`).

Verdict (scope (a)): I found no derived same-shell screening fraction usable beyond He, so no new preregistered test is run. O1 stays a recorded failure of the unscreened-same-shell rule, and the rule is not repaired. A derived test would need either the first-order Slater-integral calculation for n = 2, 3, 4 shells (a real derivation, not attempted here) or the 5lct solver extended to Z = 18 and 36.
