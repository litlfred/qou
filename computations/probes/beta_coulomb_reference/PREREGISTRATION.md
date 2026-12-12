# Coulomb reference for A >= 5: committed 9.05 MeV per Z step against the liquid-drop 12.97 (preregistered 2026-12-12, before any run of the probe)

Coordinator request (project blocker "Coulomb shape for A >= 5"). Nothing wired, zero fit, comparison columns only; the model, committed witnesses and ACCURACY.md are untouched. The DeltaN=2 thread (PR 13734) was messaged before starting to avoid overlap; its reply is not yet in, so its finite-size run is not used here.

## Literature first (read before this file was written)
- Liquid drop: E_C = a_C Z(Z-1) / A^(1/3), a_C = 0.711 MeV (r0 = 1.2 fm), Weizsaecker 1935, Bethe and Bacher 1936; with exchange (Slater) E_C = (3/5)(e^2/R)[Z^2 - (5/4)(3/(2 pi))^(2/3) Z^(4/3)], coefficient 0.7636 on Z^(4/3); diffuse-surface and proton-size corrections are further literature terms not used here.
- Corpus: coulomb_energy.py, E_C = f Z(Z-1) alpha hbar c / r_rms with r_rms = sqrt(3/5) c lambdabar_pi A^(1/3), f = 3/5 (uniform ball) for A >= 17 and a derived p-shell f(Z) for 5 <= A <= 16 with Z <= 8; production cell c = q0^2 (c = 1 before 2026-12-04). docs/audits/2026-12-07-fcc-discrete-poisson-coulomb-conditional.md (Conditional row), docs/audits/2026-12-05-coulomb-site-sum-heavy-drift.md.
Reading before any run (code and arithmetic on the formulas only): the committed E_C is the uniform ball with R = q0^2 lambdabar_pi A^(1/3), so its Z shape is the liquid-drop shape Z(Z-1)/A^(1/3) and the 9.05 versus 12.97 difference is the radius constant, 1.742 fm against about 1.2 fm.

## Columns (all fixed now)
C0 committed E_C_corpus (r0 = q0^2 lambdabar_pi = 1.742 fm). C1 cell one (r0 = lambdabar_pi = 1.414 fm), same shape factor. C2 liquid drop 0.711 Z(Z-1)/A^(1/3). C3 committed r0 with the exchange form Z^2 - 0.7636 Z^(4/3) in place of Z(Z-1), for A >= 17 only (committed shape below).
For each column: B_pred_alt = B_pred + E_C_committed - E_C_alt for parents and daughters of the 1009 beta transitions; report the mean Coulomb Z step by A band (<40, 40-90, 91-150, >150), the composite beta median and mean, and the parent binding mean relative error (all, A >= 91). The strong part is unchanged.

## Predictions
P62 Shape: the ratio E_C_corpus / E_LD is constant to better than 1 % across A >= 17 (uniform-ball shape identical to Z(Z-1)/A^(1/3)), mean about 0.698, and differs from that constant for 5 <= A <= 16.
P63 Scale: the beta median worsens monotonically with the Coulomb step, because the strong part is unchanged: committed 1.22 is the lowest of C0, C1, C2.
P64 C2 (liquid drop) raises the parent binding error above the committed 5.84 % (it adds 3.9 MeV per Z step more repulsion at fixed strong part).
P65 C3 (exchange) lowers E_C by 3 to 12 % at A >= 17 and changes the beta median by less than 0.1.
Scope: a larger radius constant lowers the needed strong step; I will say which way each column moves the 6.07 MeV shortfall (needed step = d B_AME + d E_C), and I do NOT claim a better Coulomb: a Coulomb that reduces the beta error by weakening it would hide the strong deficit.
