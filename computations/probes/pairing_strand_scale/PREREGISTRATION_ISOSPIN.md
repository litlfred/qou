# Preregistration 7: is the remaining pairing A-shape the isospin dependence of the gap? (bean qou-r6r0)

Committed before the probe `isospin_probe.py` exists or runs. Scope (a): diagnostic attribution, nothing wired, no Lean class,
no measured value in any proof. Builds on Addendum 5 of `docs/audits/2026-12-05-pairing-scale-from-strand-network.md`
(PR 12149): with the smooth shell capacity V1 (real k solving C(k) = A/2) the spread of the 12 bin medians of
c = 2A·Δ3/(ε·Ω(A)) is 35.4 %, mean 33.1, with a residual rise to A ≈ 101–150 and a fall beyond A ≈ 220.

## Literature (read first)
- Hove, Jensen, Riisager 2014, *Global phenomenological descriptions of nuclear odd-even mass staggering* (arXiv 1408.6166):
  with the liquid drop removed, A^{1/3}Δ_{n,p} = a·((N−Z)/A)² + b; Table I, all even-even nuclei with A > 50: a ≈ −43 MeV,
  b ≈ 6.9 MeV; a linear alternative A^{1/3}Δ_n = −12|(N−Z)/A| + 7.5 MeV fits about as well; the slope is small or zero for Z < 50
  and negative for Z > 50; A^{−1/3} is weakly preferred to A^{−1/2}.
- Bertsch, Bertulani, Nazarewicz, Schunck, Stoitsov 2009 (arXiv 0812.0747): Δ̃ = c/A^α with α = 0.31; the gap depends
  exponentially on the single-particle level density at the Fermi surface; quenching at N = 15, 29, 51, 83, 125; deformation
  lowers the level density (Jahn–Teller).
- Satuła, Dobaczewski, Nazarewicz 1998 (nucl-th/9804060): in light nuclei the three-point filter carries a mean-field part (already
  routed to the shell term, bean qou-jn4w).
The literature coefficients enter only as a **comparison factor**; they are not fitted here and are not proposed for wiring.

## Hypothesis
The fall of c beyond A ≈ 220 (and part of the shape above A ≈ 100) is the isospin suppression of the pair gap, Δ ∝ (1 − κx²),
x = (N−Z)/A, which the corpus pair closure G·A = dim_q(27)·ε has no term for. Light nuclei have x ≈ 0, so the factor cannot
produce the rise from A ≈ 24 to A ≈ 127.

## Trials (three, fixed now)
Per OES point (same selection as `shellsmooth_probe.py`: AME2020, A ≥ 17 in the bins, three-point filter at odd N or odd Z),
c_i = Δ3_i / (ε·Ω_V1(A)/(2A)), ε = 0.449 MeV, Ω_V1 the Cardano closed form of PR 12149.
- **I0** baseline: c_i (must reproduce V1: spread 35.4 %, mean 33.1).
- **I1** quadratic comparison factor: c_i / (1 − κ₂ x_i²), κ₂ = 43/6.9.
- **I2** linear comparison factor: c_i / (1 − κ₁ |x_i|), κ₁ = 12/7.5.

Statistics per trial: the 12 bin medians (6 A-bins × N/Z), spread = (max − min)/mean, mean level, and the fall
F = (m(221–400) − m(101–150))/m(101–150) averaged over N and Z; rise R = (m(101–150) − m(17–30))/m(17–30) averaged over N and Z.

## Predictions (fixed now)
- **P1** I1 spread < 25 %.
- **P2** I1 |F| < 10 % (the heavy fall is removed to within 10 %).
- **P3** (guard) I1 rise R stays > 15 % (isospin cannot remove the light-to-medium rise).
- **P4** I2 gives the same verdict on P1 and P2 as I1 (the conclusion is not an artefact of the functional form).

## Reading of outcomes
- P1, P2 and P4 hold: the heavy part of the remaining shape is the isospin dependence of the gap; the corpus pair closure needs an
  isospin factor, whose coefficient must then be derived (link to the asymmetry thread, bean qou-h1e0). Not a derivation.
- P2 fails: isospin is not the remaining half; record as a negative.
- P3 failing (the rise vanishes too) would mean the light/medium bins carry larger x than assumed; report, do not reinterpret.
No trial is added after seeing results; any extra look is labelled post hoc.
