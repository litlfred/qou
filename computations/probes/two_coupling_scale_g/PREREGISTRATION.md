# Scale g of the SU(4) two-coupling class: what the measured asymmetry curvature demands of g (2026-12-12)

Scope (a), diagnostic. Written and committed before the probe runs. Nothing wired, no Conditional row, nothing enters a proof. Owner request: all gaps need an
active agent; this is the owner of the open scale g (the U-1 premise) that blocks deriving k in PR 13722. Exact Fractions / Decimal, no float64, no fitting.

## Literature first
Wigner 1937, Franzini-Radicati 1963: the SU(4) coupling is a parameter fixed by data (a_W ~ a_sym); mean-field normalisation of an all-pairs force gives
g ~ G/A (saturation, Bohr-Mottelson vol. 1). Corpus: 2026-12-05-nucleon-su4-scale-g (g=E0, 122x short, U-1), -two-coupling (kappa=gW/32, mu=-gD/16,
mu/kappa=-0.786), -bond-energy-unit (eps units), 2026-12-05-asymmetry-term-on-the-contact-budget-base (missing curvature), 2026-12-06-heavy-asymmetry-a-shape
(leftover after the production Pauli ladder), 2026-12-06-mixed-cell-counting (contact lattice supplies no volume asymmetry), PR 13722 (R3 k from model chains).

## Setup (fixed now)
S=0 energy from the proved class: E = (kappa-mu) t^2 + ..., t = 2T, so the T^2 coefficient is c2 = 4 kappa (1+rho), rho = 0.7860815798587182 (scale free).
kappa(g=E0) = 0.001509481167289028 MeV (nucleon_su4_two_coupling result). So g_needed(A) = |c2*A| / (A * 4 (1+rho) kappa_E0 / E0), and G_req = g_needed * A (MeV).
Targets T1 = missing curvature c2*A = 25.8, 56.2, 71.2, 69.6 MeV; T2 = leftover after production ladder (|.|) 20.9, 9.54, 24.5, 22.9 MeV (signs: +, -, -, -);
bands A 16-40, 41-90, 91-150, 151-250 at fixed centres A = 28, 65, 120, 200. Target values are measurement-derived comparison data, never inputs to a derivation.

## Predictions
P1 (structure): if g is an all-pairs mean-field scale g = G/A with one G, G_req is band-independent. I predict it is NOT constant: max/min of G_req over the four bands exceeds 2 for T1.
P2: T2 is not single-signed, so no single Casimir sign matches it (a derived single-signed class cannot close both ends).
P3: G_req/E0 for T1 at A >= 91 is ~ 6.5e3 to 1.0e4 (so g is not E0 even after the 1/A normalisation).
P4: if (P1) fails, the number of corpus (unit x factor) hits in a +-10 % window of the band-mean G_req is at chance (<= null + 2 sigma); candidates: units E0=4.2275, eps = m_pi c^2 139.57, hbar c/d 93.05, 2 m_pi 279.14 (recorded premise values, bond-energy-unit audit); factors 1, 1/2, 1/4, 1/8, 1/32, W, dim_q(27)=29.43, 1/(1+rho), 4(1+rho).
A positive hit is a comparison, not a derivation (selection hazard stated in the scale-g audit). Negative or partial result is reported as scope (a).

## Outcome (appended after the run; predictions above unchanged)
P1 held (T1 spread 2.76). P2 held. P3 failed marginally at A=200 (6454 against the stated 6.5e3 lower edge; A=120 gives 6602). P4: zero hits against null 0.63.

## Addendum 1 (committed before its run): A-law shape test
Shape only (no scale chosen): for each candidate law f(A), spread = max/min of g_needed(A)/f(A) over the four band centres (T1), against the spread 2.65 of f=1.
Laws, fixed now: A^-1/3 (1/R, volume-surface), A^-2/3 (1/R^2), A^-1, A^-1/2, and shell: 1/Omega(A) with Omega = size of the major shell holding A (HO closures 2,8,20,40,70,112,168,240; Omega = (upper-lower closure) of the band centre).
Prediction: no law brings the spread below 1.3; the best is a power law near A^-1/2 only through the two heavy bands, and the shell law, which has no free exponent, does worse than A^-1/3.
Positive (spread <= 1.3) would be a shape match that still leaves the scale open; not a derivation.
Addendum 1 outcome: spreads f=1 2.648, A^-1/3 1.708, A^-2/3 1.699, A^-1 2.760, A^-1/2 1.430, 1/Omega 1.803. Predictions held (none <= 1.3; best A^-1/2; shell worse than A^-1/3). Shape-only, Decimal, run inline from the stored g_needed/E0 of result.json.

## Addendum 2 (committed before its run): normalisations read off the proved identity
The pair-sum carries 3n^2+12n = 3n(n+4). Shape-only spread of g_needed/f(A), same four bands as Addendum 1, laws fixed now (no shifts chosen by data): 1/(A+4), 1/(A(A+4)), 1/sqrt(A(A+4)), 1/(A-1).
Prediction: none reaches 1.3 (A^-1 gave 2.76 and the shifts are at most 14 percent at A=28); this closes the 'all-pairs normalisation' family. Positive would be shape only.
Addendum 2 outcome: spreads 1/(A+4) 2.495, 1/(A(A+4)) 17.20, 1/sqrt(A(A+4)) 2.624, 1/(A-1) 2.838. Prediction held; all-pairs normalisation family closed.

## Addendum 3 (committed before its run): q-deformed Casimir T(T+1) -> [T]_q [T+1]_q
Owner asked for all options as backups. The q-deformed Wigner/Racah form replaces T(T+1) by [T][T+1], [n] = (q^n - q^-n)/(q - q^-1), q = q0 (proton pin, qou_substrate Q_50_DIGIT_STR). Unlike Addendum 1/2 this deforms the T-dependence, and chains in heavy bands reach larger |Tz|, so it can induce an A dependence.
Rule (fixed now, no fit): for each AME mass number A with >= 4 members (A >= 16), Tz = (A-2Z)/2, T = |Tz|; m(A) = <[T][T+1], T(T+1)> / <T(T+1), T(T+1)> over the chain's Z values (the projection used by R3 in PR 13722). m_band = median of m(A) over A in the band (16-40, 41-90, 91-150, 151-250). g_needed' = g_needed / m_band, spread over the four bands reported.
Prediction: m_band grows with A (more |Tz| range), by a few tens of percent at most, lowering the spread from 2.65 but not below 1.3. Positive (<= 1.3) would be a shape match with q0 as the only input, still scale open.
Addendum 3 outcome: m_band = 1.106, 1.391, 2.304, 4.665; g_needed/m = 77.2, 57.6, 23.9, 6.92; spread 11.17. Prediction FAILED: m grows far more than 'a few tens of percent' (4.2x), overshooting; the deformation induces an A dependence of the right direction and about 1.6x too large in log.

## Addendum 4 (committed before its run): two named candidates, owner order "run both"
Literature first. (1) Finite-range all-pairs coupling: for a Yukawa-type isovector exchange of range lambda (Bohr-Mottelson vol. 1; Wigner 1937 take the pair force short-range), the pair sum is A(A-1)/2 times the mean pair weight <w>, so a per-pair constant g with finite range gives g_eff(A) ~ g<w>(A), saturating as 1/A for R >> lambda. Corpus objects: strand decay e^(-r/lambda_pi-bar) (QOU/Nuclear/BondStrandDecay.lean), FCC density with nearest-neighbour d = 3/2 lambda_pi-bar (bond-length-d audit: consistent, not derived). (2) q-dimension of the SU(4) irrep of the ground state: S=0, isospin T lives in the Dynkin (0,T,0) irrep (T=1 -> 6, T=2 -> 20'); dim_q = [m+1][m+2]^2[m+3] / ([2]^2 [3]), m = T, q = q0.
Rules (fixed now, no free parameter): (1) f1(A) = <exp(-r/lambda)> over pairs uniform in a ball of volume A * d^3/sqrt2 (FCC cell volume), d = 3/2 lambda, pair-distance density p(r) = (3r^2/R^3)(1 - 3r/(4R) + r^3/(16R^3)), 0<=r<=2R. (2) f2(A) = 1 / dim_q(0,T_band,0), T_band = band median of |Tz| over AME chains with >= 4 members.
Metric as before: spread = max/min of g_needed/f over the four bands (g_needed/E0 = 85.442, 80.174, 55.019, 32.269 at A 28, 65, 120, 200). Prediction: both fail the 1.3 bar; f1 is close to the A^-1 row at heavy A and flatter at A=28, spread between 1.5 and 2.5; f2 overshoots like Addendum 3 because dim_q grows steeply with T (spread > 3). Positive would be shape only.
Addendum 4 outcome: (1) f1 = 0.1161, 0.0683, 0.0442, 0.0299 (R/lambda 2.52, 3.33, 4.09, 4.85); spread of g/f1 (736, 1175, 1245, 1078 E0) = 1.691, inside the predicted 1.5-2.5, fails the 1.3 bar. POST-HOC (not preregistered, selection hazard: a band dropped after seeing the numbers): bands 2-4 alone spread 1.15 (CORRECTED 2026-12-12 from 1.06 by the committed addenda_probe.py; 1.06 is bands 2-3 only); the 16-40 band is the one the 2026-12-06 audit flags as over-captured. (2) f2: T_band 2.6, 4.64, 9.5, 18.5, dim_q 40, 211, 3515, 2.09e5; spread 1962; prediction (overshoot, >3) held.

## Addendum 5 (committed before its run): heavy-band follow-up of the finite-range law
Selection hazard stated: the heavy-band restriction (A >= 41) was chosen after Addendum 4 showed bands 2-4 flat to 1.06 on target T1, so T1 bands 2-4 (spread 1.06) is the discovery sample and counts as no test. Held-out check available in hand: target T2 (leftover after the production Pauli ladder, bands 2-4: 9.54, 24.5, 22.9 MeV, a different measured quantity never used to choose the restriction). Law and f1 values fixed by Addendum 4 (0.0683, 0.0442, 0.0299); metric spread of g_needed/f1.
Prediction: T2 bands 2-4 spread above 1.3 (T2 is the small difference of two large terms, band 2 is -9.54 against -24.5), so the flatness is not carried by the law. A pass (<= 1.3) on T2 would be the first independent support; a fail returns the 1.06 to the status of a coincidence in the discovery sample. No finer-band held-out exists without recomputing the model curvature per chain (not done here).
Addendum 5 outcome: T2 bands 2-4 g/f1 = 199, 428, 355 E0, spread 2.15 (f1 rounded to 5 digits). Prediction held: the held-out target does not reproduce the flatness; the 1.06 on T1 is a discovery-sample coincidence.
