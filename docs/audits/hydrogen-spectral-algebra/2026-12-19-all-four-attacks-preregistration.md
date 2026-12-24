# Preregistration: the four attacks on the hydrogen-line gaps (A, B, C, D)

Date 2026-12-19. Owner, verbatim, on the card "Which gap should this thread attack next?" (03:25Z): *"all."* Committed before any of the runs below. Scope (a) for every numerical item: an empirical comparison, nothing wired, nothing in a proof. mpmath only.

Common setup: the ratios R = [E(nlj) − E(1S)] / [E(2P1/2) − E(1S)] of `hydrogen_fine_structure_lamb_probe.py` (no Rydberg constant), on the NIST H I labelled levels. dev = R_meas/R_model − 1. The F2 model (Dirac + Barker–Glover recoil + leading Lamb terms A41, A40, A50) gave max |dev| 4.29e-10.

All new formulas come from CODATA 2022 (Rev. Mod. Phys. 97, 025002; held in `library/revmodphys97025002pdf/`, sections 24–32): eq. 32–34 (relativistic recoil, G_REC from Table VI), 35–36 (self-energy: A62, A61, G_SE from Table VII), 37–43 (vacuum polarisation: V61, G_VP from Table VIII, G_VP^(R), muonic and hadronic VP), 44–46 (two-photon: B40, B50, B63, B62, B61 with N(nl) from Table IX, B60 and B71 from Table X, B72), 47–48 (three-photon C40, C50, C62, C61(P)), 50–51, 56, 60 (nuclear size, Friar radius, α⁶ size and radiative size), 63 (radiative recoil), 64 (nucleus self-energy). α is CODATA 2022 here, because this is a textbook baseline, not a QOU claim.

## D. Higher-order QED baseline (comparison only)
Test set: the levels for which Table VII gives G_SE, so that no term is extrapolated by us: nS for n = 2, 3, 4, 6, 8; nP1/2 and nP3/2 for n = 4; nD3/2 for n = 4, 8, 12; nD5/2 for n = 4, 6, 8, 12. The reference levels are 1S and 2P1/2.
- **D1.** With the full model, max |dev| on the test set is below 3e-11 for at least one of the two proton radii in D2. The improvement over F2 on the same set is at least 10×.
- **D2.** NIST's H I levels (Kramida 2010) were built on CODATA-2006-era theory. So the 2006 radius r_p = 0.8768 fm fits better than the 2022 value 0.84075 fm: the max |dev| is smaller.
- Reported, not predicted: the per-level σ, which share of the F2 residual each new term removes, and which term dominates what is left.

## C. The anomalous-moment term of the P and D states (the g−2 sign)
In A40 the l ≥ 1 term −(m_e/m_r)/(2κ(2l+1)) is the one-loop electron anomaly a_e = α/(2π), written as s·α/(2π) with s = 1. On the D model, change only s. These are the readings recorded on main in `docs/audits/2026-12-18-muon-g2-sign-and-size.md`:

| s | reading |
|---|---|
| +1 | per-cup readout at q = 1, fermionic loop d = −[2] |
| [2]_{q0}²/4 ≈ 1.011 | per-cup readout at the proton q₀ |
| −1/2 | Markov trace, read against the tree (V1) |
| −1 | spin-½ block, read against the tree (V2) |
| 0 | no anomaly |

- **C1.** s = +1 gives the smallest max |dev| over the P and D levels of the D test set. Each of s = 0, −1/2 and −1 is worse by more than 10×.
- **C2.** s = +1 is no worse than s ≈ 1.011. If the two max |dev| differ by less than the D baseline residual, C2 is recorded as undecided, not as held.
- This tests readings of the corpus vertex against lines. It does not derive a_e. Adopting the per-cup readout stays an owner call.

## A. Bethe log from the integer ladder and the dipole algebra
- **A1, literature.** Read Lieber 1968 (O(4) and the Lamb shift), and the so(4,2) treatment of Coulomb dipole matrix elements (Barut and Kleinert 1967; Bednar 1973). Record what is proved there and what is computed.
- **A2.** Compute ln k₀(nS), n = 1..8, from the dipole matrix elements alone. The only spectral input is the ladder E_n = −1/(2n²) together with its continuum. Use the closed-form Gordon/Sturmian matrix elements, bound plus continuum, at 40 digits. Prediction: agreement with CODATA Table V to better than 1e-8 relative at n = 1, 2, 3, 4, 6, 8.
- **A3.** With those computed values in the F2 bracket, the fitted slope of ln L_n over n = 2..12 lies within 0.0005 of the measured −2.9911.
- What A2 does and does not show: ln k₀ is fixed once the ladder and the dipole algebra are fixed, with no further input. Whether the so(4,2) dipole algebra itself comes from QOU stays an open gap, and A2 does not claim it.
- **A4, Lean, no prediction.** The algebraic facts A2 needs: the closed form of the Lyman oscillator strengths as a rational function of n, and the partial sums used. Each statement is either proved or reported as not done.

## B. The vacuum-polarisation −4/15 (V40)
- **B1, literature and identity.** Uehling 1935 and Serber 1935: V40 = −4/15 is the contact (q²) term of the one-loop polarisation function. Check the dispersion form numerically at 40 digits: Π′(0) = (α/3π)∫_{4m²}^∞ (1 + 2m²/t)√(1 − 4m²/t) dt/t², which gives α/(15π m²), and −4/15 = −4 · (1/15).
- **B2, exploratory, no numerical prediction.** Look for a spectral function on the corpus vacuum loop (TL loop value d = q + q⁻¹, `QOU/MathlibExt/VacuumAlgebra`) whose second moment at q → 1 reproduces 1/15. Whatever comes out is reported as a candidate reading, not as a derivation.

## Addendum (2026-12-19, 03:50Z, before the runs it names)
- **A2 route.** The literature pass found an so(4,2) representation of ln k₀ with no sum over states (Maclay 2023, arXiv 2305.18229, eq. 297-302; Alber 2026, arXiv 2604.06806, eqs. 25-32, matrix element as a Jacobi polynomial, eq. 29). It uses the same closed-form Coulomb matrix elements as the route named above, in a different representation. A2 is run on this route. The prediction does not change: agreement with CODATA Table V to better than 1e-8 at n = 1, 2, 3, 4, 6, 8. Already seen before this addendum: n = 1 and n = 2 (2.98412855576550 and 2.81176989312056).
- **A2b, owner question "Bloch for k₀?".** Run integer-relation search (PSLQ, mpmath) on ln k₀(1S) at 45 digits against {1, ln 2, ln 3, π², π ln 2, ζ(3), Li₂(1/4), Cl₂(π/3), ln²2}, coefficient bound 10⁴. Prediction: no relation, because the literature gives no closed form. A found relation would be checked at higher precision before being reported.
- **A4 scope (Lean).** Prove over a generic field: (i) the exact level-K identity for the 1S Sturmian series Σ n Tⁿ⁻¹Xⁿ (the filtration stage with its remainder); (ii) the closed form M₁₀ = 1/(a + b cosh φ)² as a rational identity in y = e^{s/2}; (iii) the SU(1,1) half-trace composition law behind Maclay's generating function. No prediction; each item is proved or reported as not done.
