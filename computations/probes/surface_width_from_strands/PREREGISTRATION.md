# Preregistration: surface width σ from the strands (bean `qou-fcct`)

**Date:** 2026-12-05 10:30Z. Committed alone, before the probe is written or run.
**Not blind.** I know law H (PR #11789): the A = 3 anchor c(3) = q₀² = 1.2321 asks for
5σ²/λ̄_π² = 1.728 (rms-equivalent) or σ = 0.630 λ̄_π (exact folded energy). I did a
back-of-envelope rms-equivalent estimate for the candidates below before writing this
(numbers disclosed in the predictions). Nothing else has been computed.

## Literature first

| Source | What it gives |
|---|---|
| Krappe, Nix, Sierk, Phys. Rev. C 20 (1979) 992 | Nuclear surface from folding a sharp sphere with a Yukawa kernel e^{−r/a}/(4πa²r); the surface comes from the finite range of the force. |
| Möller, Nix, Myers, Swiatecki, ADNDT 59 (1995) 185 (FRDM) | Charge density = sharp sphere (r₀ = 1.16 fm) folded with a Yukawa of range a_den = 0.70 fm; Coulomb energy has a closed-form correction factor B₃(R/a_den). |
| Helm 1956; Friedrich & Voegler 1982 | Gaussian-folded sphere, σ ≈ 0.8–1.0 fm from electron scattering. A Yukawa of range a has ⟨r²⟩ = 6a², so its Helm-equivalent σ is √2·a. |
| qou PR #11336/#11342 (`StrandPairBondRange.lean`) | Under the owner-ruled premise `CrossingStrandBondRangeHypothesis`, a bond carried by k crossing strands has range λ̄_π/k; production bonds use one strand pair, k = 2, range λ̄_π/2 = 0.707 fm (used for the shell potential, D12). |

Comparison only (not an input): FRDM's a_den = 0.70 fm and r₀ = 1.16 fm sit next to the
corpus values λ̄_π/2 = 0.707 fm and c_fcc·λ̄_π = 1.172 fm.

## Model (no free parameter)

Nuclear charge density = FCC core R₀ = c_fcc·λ̄_π·A^{1/3} (c_fcc = (3/(4π√2))^{1/3}·3/2,
unchanged) folded with the unit Yukawa kernel of range a = λ̄_π/k. The Coulomb energy is
computed exactly from the folded density (Fourier: form factor 3j₁(kR)/(kR) · 1/(1 + k²a²)),
and expressed as an effective coefficient c_eff(A) = (3/5)/(A^{1/3}·Ê) with Ê the self-energy
in units Z²e²/λ̄_π. Primary: **k = 2** (production strand pair). Also reported: k = 1, k = 3.
Nothing is anchored: c_eff(3) is a prediction, compared with the Conditional q₀².

## Predictions

* **P1 (primary).** k = 2: |c_eff(3)/q₀² − 1| < 10 %. (rms-equivalent estimate 1.374, +11.5 %;
  I expect the exact energy to pull it down to about +4 … +8 %.)
* **P2.** k = 1 overshoots q₀² by more than 30 %; k = 3 undershoots by more than 5 %.
  (rms-equivalent estimates 2.34 and 1.105.)
* **P3.** k = 2 mirror ΔE_C median absolute error (same 8 pairs as #11789, same displacement
  numerator) is below 7.8 % (the L2 baseline).
* **P4.** k = 2 rows with A ≥ 23 are within ±5 %.
* **P5.** Helm-equivalent σ for k = 2 is √2·λ̄_π/2 = 1.00 fm, inside or just above the
  0.8–1.0 fm electron-scattering range (comparison).

Failure of P1 is a scope-(a) negative for "the strand-pair cloud is the charge surface";
it says nothing about other strand readings.

AME2020 is the comparison boundary only. No measured value enters any Lean statement.
