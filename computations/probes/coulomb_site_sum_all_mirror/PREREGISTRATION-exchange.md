# Preregistration addendum: does a Coulomb exchange term explain the site-sum A-trend?

**Issue:** #12608 · **Date:** 2026-12-07 · Committed before the exchange code exists. Follows the main run (`probe.out.txt`): main arm median 1.8 %, H2 failed with ρ(error, A) = +0.57.

## Lead

The site sum is a direct term only. Auerbach (Phys. Rep. 98, 1983) and Nolen–Schiffer (1969): Coulomb exchange lowers the displacement energy. The simplest zero-fit form is the Slater local exchange at the proton density of the same lattice, ρ_p = (Z/A)·√2/d³ with d = (3/2)λ̄_π (classical import, comparison only):
E_x(Z, A) = −(3/4)(3/π)^{1/3} αħc · (√2/d³)^{1/3} · Z^{4/3} / A^{1/3},  ΔE_x = E_x(Z+1, A) − E_x(Z, A).

## Arm

X: main arm S½ plus ΔE_x. No scale on ΔE_x; nothing else changes.

## Predictions (before the run)

* **X1.** ΔE_x lowers every pair, by more at small A in relative terms (it is ∝ Z^{1/3}/A^{1/3} against a direct term ∝ Z/A^{1/3}).
* **X2.** Therefore X does **not** remove the trend: ρ(X) ≥ ρ(S½) − 0.1, and the median |error| over A = 7..75 rises above 1.8 %. I expect this lead to be a negative.
* If X2 fails (the trend drops below 0.4 and the median does not rise), that is reported as a surprise, not tuned.
