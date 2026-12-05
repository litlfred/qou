# Preregistration: shell and Coulomb attribution of the production binding residual

Written 2026-12-04 before any run of `shell_coulomb_attribution_probe.py`.
Bean `qou-jn4w`, issue #11258. Diagnostic plus two derivation tests. Nothing is wired.

Residual r = B_pred − B_AME on `mass-table-comprehensive.witness.json` (production, corpus
Coulomb since PR #11205). AME2020 values are comparison only; they enter no derived term.

## D1. Detrend (diagnostic)
Least-squares fit of r on the smooth shapes {A, A^(2/3), (N−Z)²/A, Z(Z−1)/A^(1/3)} for A ≥ 16.
The fit is a measurement of what is missing, not a term. Report the detrended residual r̃,
its RMS, and r̃ binned by distance of Z and of N to the nearest magic number
{2, 8, 20, 28, 50, 82, 126}.

Prediction P1: r̃ is most negative (underbound) at magic Z and magic N, and the Z-binned and
N-binned profiles have the same sign pattern. Pass if mean r̃ at distance 0 is below mean r̃ at
distance ≥ 4 for both Z and N.

## D2. Coulomb exchange (derivation, no free parameter)
Hartree–Fock exchange of a uniform proton Fermi gas in a sphere of radius R (Bethe–Bacher 1936,
§ Coulomb energy; Slater 1951): E_ex = −(3/4)(3/(2π))^(2/3) Z^(4/3) e²/R. Exact coefficient
checked symbolically. The derived direct+exchange Coulomb is (3/5)Z² e²/R − 0.4582 Z^(4/3) e²/R,
against production (3/5)Z(Z−1) e²/R, same R = λ̄_π A^(1/3).

Prediction P2: the change at ²⁰⁸Pb is between −10 and −3 MeV of Coulomb (more binding), and the
change in mean |error| over all nuclides is below 0.5 percentage points. Coulomb shape is not
where the 29.7 % sits.

## D3. Harmonic-oscillator shell correction (derivation, Strutinsky smoothing)
Levels e = N + 3/2 (units ħω), degeneracy (N+1)(N+2). ħω from the corpus radius:
ħω = (5/4)(3/2)^(1/3) ħ²/(m r₀²) A^(−1/3), r₀ = λ̄_π (leading order, closed shells; Bohr–Mottelson
vol. I §2-4). Shell correction δE = Σ e_i − Ẽ with Strutinsky Gaussian smoothing,
curvature order M = 2, width γ = 1.2 ħω (Brack et al. 1972 plateau value), checked for plateau at
γ ∈ {1.0, 1.2, 1.4}. δB = −(δE_Z + δE_N).

Prediction P3: pure HO closes at 2, 8, 20, 40, 70, 112, so δB improves (lowers RMS of r̃ when
added at coefficient 1) for A ≤ 40 and does not improve it for A > 40.

## D4. HO plus framing spin-orbit band (Reading)
Levels e = N + 3/2 + D l(l+1) + C·(l·s), with the shape 2l+1 derived (framing probe) and the
strength C, D not derived. Run the band C ∈ {−0.06, −0.10434 (= −ln q₀), −0.15, −0.195},
D ∈ {0, −0.02}. Report the RMS change of r̃ at coefficient 1 for every point; no point is chosen.

Prediction P4: every point in the band lowers the RMS of r̃ for A > 40 (shell structure is real
and the spin-orbit shape carries it), with the size of the gain depending on C. If any band point
raises it, the claim "the band captures the heavy shell residual" fails.

Pass/fail of each prediction is reported as measured.

## Addendum 2026-12-04 13:35Z (written before the run of `dirac_point_probe.py`)

D5. The corpus already fixes one (C, D) point, as a §3b-cond class:
`QOU.MassTheory.RadialSpinOrbitReductionHypothesis` (FramingSpinOrbitDiracScale.lean) sets
C = −(q₀ − 1) (Dirac kinetic-normalised cross term) and D = −(q₀ − 1)/4 (Woods–Saxon
flatness, Nilsson μ = 1/2, the class premise). This point was not chosen here. Also run the
unconditional bare-Dirac point D = −(q₀ − 1)², which the same file proves fails 28 vs 40.

Prediction P5: at the class point the shell correction is negative at 28, 50, 82 and 126, and
added at coefficient 1 it lowers the heavy-band (A > 40) detrended RMS below 10.31 MeV.
Prediction P6: the bare-Dirac point does not lower it.
If P5 holds, the result is Conditional on that class, never Derived.

## Addendum 2026-12-04 (written before the run of `square_well_probe.py`)

D7. The l² term may come from the radial shape rather than from a fitted D. A sharp-surface
nucleus is the infinite spherical square well of radius R = λ̄_π A^{1/3} (the same production
radius, no new constant). Levels e_{nl} = ħ² x_{nl}² / (2 m R²), x_{nl} the n-th zero of the
spherical Bessel function j_l (zero of J_{l+1/2}), degeneracy 2(2l+1). Strutinsky as in D3,
γ = 1.2 ħω(A), M = 2, with the level list recomputed per A. No D, no fitted constant.

Prediction P7: the square well alone (no l·s) closes at 2, 8, 18, 20, 34, 40, 58, 68, 90, 92,
106, 132, 138, not at 28, 50, 82, 126, so added at coefficient 1 it does not lower the heavy-band
(A > 40) detrended RMS of 10.31 MeV. Scope (a) if it holds.

D8. Square well plus the corpus spin-orbit strength C = −(q₀ − 1) on l·s, in units of ħω(A),
i.e. e_{nlj} + C ħω(A) (l·s). C is the class premise of RadialSpinOrbitReductionHypothesis
(Conditional); the D premise of that class is replaced by the square-well shape.

Prediction P8: D8 makes 28, 50, 82, 126 shell-correction minima (δE < 0 at each) and lowers the
heavy-band detrended RMS below 10.31 MeV. If it holds, the result is Conditional on the class's
C premise, never Derived.

## Addendum 2026-12-04 15:10Z (written before `folded_surface_probe.py` exists)

D9. Surface thickness from folding, no fitted constant. The mean-field shape is the production
nucleon density folded with the bond range: V(r) ∝ ∫ ρ(r') e^{−|r−r'|/λ̄_π} / |r−r'| d³r',
with ρ the uniform sphere of radius R = λ̄_π A^{1/3} (D9a) and the production layered placement
(F1 fold order) smeared at its own lattice spacing (D9b). The edge thickness is measured as the
Woods–Saxon diffuseness a of the folded profile (least-squares shape match of the 10–90 % fall,
depth and radius free, which is a measurement of the derived profile, not a fit to data).

Literature comparison only (Woods & Saxon 1954; Bohr–Mottelson vol. I §2-4): potential
diffuseness a ≈ 0.65 fm, density diffuseness ≈ 0.55 fm.

Prediction P9: the Yukawa fold of range λ̄_π gives a ≳ 1.0 fm at A = 208 (an edge roughly twice the
empirical one), i.e. the pion-range fold is too soft. If P9 holds, a shell test on this profile is
expected to behave like the oscillator end (D5) and leave 126 unbound; that shell test (D10) is
preregistered separately only if P9 fails.

## Addendum 2026-12-05 09:20Z (written before `folded_well_shell_probe.py` exists)

D10. Shell correction in the folded well at half the pion range. Shape f(r): the production
uniform ball R = λ̄_π A^{1/3} folded with a Yukawa of range λ̄_π/2 (the D9 closed form), V(r) =
−V₀ f(r)/f(0). Range λ̄_π/2 is Conditional on class `StrandDecayMultiplies`
(BondStrandDecay.lean). Depth from the corpus, not a fit: V₀ = E_F + S, with E_F the Fermi energy
of one nucleon species at the production density 3/(4π λ̄_π³) and S = production B_pred/A
(mean over nuclides within ±2 of A). Levels by Numerov with Sturm node counting in a box of
radius R + 6 fm (the box discretises the continuum); Coulomb omitted for protons, as in D3–D8.
Strutinsky as before (γ = 1.2 ħω(A), M = 2). δE(A, n) computed on an A grid of 20 points from
16 to 270 and interpolated linearly in A at fixed n (δE at fixed n is smooth in A).

- D10a: spin-orbit C ħω(A)·(l·s), C = −(q₀ − 1), as in D8.
- D10b: Thomas form, V_so(r) = C ħω(A) g(r)(l·s) with g ∝ −(1/r) df/dr normalised to unit
  density-weighted mean, so its average strength equals D10a's.

Prediction P10: the corpus C ≈ −0.11 ħω is close to the Nilsson value −2κ ≈ −0.13, and a
0.53 fm edge sits between the oscillator and the square well, so in D10a δE < 0 at 28, 50, 82 and
126 at A = 208, and the heavy-band (A > 40) detrended RMS falls below 10.31 MeV.
Prediction P11: D10b does at least as well as D10a on both criteria.
Results are Conditional (range class and the C premise), never Derived. Nothing wired.
