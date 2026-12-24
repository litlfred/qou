# uk3z result (2026-12-22): FAIL on the preregistered scaling bar P3

Run of `uk3z_mirror_out_of_sample_probe.py` exactly as preregistered (PREREGISTRATION.md, commit b872dcd0887, made before the run).
Output: `uk3z_mirror_out_of_sample_probe.out`.

- Sample: 28 out-of-sample mirror pairs, A = 9 … 75. A = 77 … 99 are excluded because AME2020 marks them as estimated.
- P1 PASS: the mean ratio split_AME / split_pred is 1.0395.
- P2 PASS: every ratio lies in [0.786 (⁹Be/⁹B), 1.091 (⁶³Ga/⁶³Ge)].
- P3 FAIL: the slope of the ratio against A^{1/3} is +0.096, above the bar of 0.05. The ratio rises from about 0.93–0.98 at A = 17–21 to about 1.06–1.09 for A ≥ 47.

Reading, with no re-choice of formula, sample or bar: with λ̄_π as the charge-term length at coefficient 1, the
magnitude holds out of sample to within 10 % for A ≥ 17. The A^{1/3} radius law does not hold flat, though: the
predicted split grows more slowly than the measured one. A rising ratio means the effective charge radius
grows more slowly than λ̄_π·A^{1/3}. This is the same direction as the open qou-fcct tension (one radius law c(A)) and
the named weak link of a3e9b8b9869 (the hyperbolic-volume to Euclidean-radius step). The bean stays open. The next test needs a
derived c(A), not a new coefficient.
