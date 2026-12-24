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

## Addendum 2026-12-04 15:45Z (written before the run of `folded_yukawa_probe.py`)

D7/D8 left 126 unbound at both ends of the radial shape (oscillator, sharp wall) and pointed to a
finite surface thickness. The brief's next step is to get that thickness from the corpus pion
range rather than from a Woods–Saxon diffuseness.

Literature first. The folded-Yukawa single-particle potential (Bolsterli, Fiset, Nix, Norton 1972;
Möller & Nix 1981; Möller et al. FRDM 1995) is exactly this construction: a sharp uniform sphere
folded with a normalised Yukawa kernel e^{−s/a}/(4π a² s). There a = 0.8 fm is fitted. Woods–Saxon
fits (Bohr–Mottelson vol. 1, §2-4) give a diffuseness a_WS ≈ 0.65 fm, i.e. a 10–90 % surface
thickness t ≈ 4.39 a_WS ≈ 2.4 fm (Hofstadter's charge t ≈ 2.3 fm). Strutinsky with a finite well
needs the continuum discretised; the standard device is a large box (Brack et al. 1972).

D9. Shape: f(r) = the Yukawa fold, range λ̄_π (the corpus CAL-3 length; no new constant), of the
uniform ball of radius R = λ̄_π A^{1/3} (the production radius). Closed form, μ = 1/λ̄_π:
f(r) = 1 − (1 + μR) e^{−μR} sinh(μr)/(μr) for r ≤ R, f(r) = (μR cosh μR − sinh μR) e^{−μr}/(μr)
for r ≥ R. Potential V(r) = −V₀ f(r). Depth from the corpus alone: V₀ = E_F + S̄(A), E_F the
Fermi energy of symmetric matter at the production density ρ = 3/(4π λ̄_π³), S̄(A) the mean
production B_pred/A over the isobars at A (production value, not AME). Radial equation solved
by finite differences in a box R_box = R + 8 λ̄_π (continuum discretised), l ≤ 16, the same KEEP,
Strutinsky γ = 1.2 ħω(A), M = 2 as D3/D7/D8. D9a: no l·s. D9b: plus C ħω(A) (l·s) with the
corpus C = −(q₀ − 1), exactly as D8 (only the radial shape changes). The solver is float64
(diagnostic levels); the comparison statistics are mpmath.

Predictions (written before any run):
- P9 (surface): the 10–90 % thickness of f at A = 208 exceeds 3.0 fm, i.e. the pion range is
  at least 25 % too diffuse against the literature t ≈ 2.4 fm (λ̄_π = 1.41 fm against the fitted
  folded-Yukawa a = 0.8 fm).
- P10 (D9a): without l·s the heavy-band (A > 40) detrended RMS is not lowered below 10.31 MeV.
- P11 (D9b): with the corpus C, 28, 50 and 82 are shell minima at A = 208 (δE < 0) but 126 is
  still not (δE(126) ≥ 0), and the heavy RMS is not lowered below 10.31 MeV.
If P11 fails in the good direction (all four bound and RMS lowered), the result is Conditional
on the C premise of RadialSpinOrbitReductionHypothesis and on the bond-range premise (each
crossing strand decays as e^{−r/λ̄_π}), never Derived. Every number is reported as measured; no
point is chosen.

## Addendum 2026-12-04 16:05Z: D11, labelled diagnostic (owner card "Yes, as a labelled diagnostic")

D9 failed for two separable reasons: Strutinsky smoothing over box continuum states, and a shallow
well from the production radius. D11 separates them. Nothing is wired; D11b uses a fitted radius
and is a **Reading** only (owner rule Dec 1: never add a fitted parameter to the compute).

Continuum-safe smoothing (Kruppa 1998, Phys. Lett. B 431, 237): the smooth level count is the
smoothed count of the box levels of V minus that of the free box (V = 0, same box, same l ≤ 16),
Ñ(λ) = Σᵢ dᵢ n((λ − eᵢ)/γ) − Σⱼ dⱼ n((λ − e⁰ⱼ)/γ), and likewise Ẽ. Shell sum over the lowest
levels of V. The l·s shift C ħω(A) (l·s) is applied to the levels of V only (as D9b). γ, M as D9.

- D11a: D9b geometry (radius λ̄_π A^{1/3}, range λ̄_π, corpus C), Kruppa smoothing.
- D11b: the same with the literature radius r₀ = 1.2 fm (fitted, comparison only); depth
  V₀ = E_F(ρ = 3/(4π r₀³)) + S̄(A); range λ̄_π unchanged.

Predictions:
- P15 (D11a): the light-band blow-up disappears (light RMS after < 15 MeV), but the heavy RMS is
  still not below 12.68 MeV (the shallow well remains).
- P16 (D11b): heavy RMS below 12.68 MeV, and 28, 50, 82, 126 all shell minima at A = 208. If it
  fails, fitting the radius is not worth an owner card.

D11c (added 16:03Z, before the full D11 run; spot values of D11a/b at A = 40 and 208 had been
seen while debugging the energy cut, none at this radius): the corpus α-WKB FCC packing radius
r₀ = (3/(4π√2))^{1/3} · (3/2) λ̄_π = 1.172 fm (Table 3.5a; density 0.148 fm⁻³), from the
Coulomb-radius thread. It is a corpus length, not a fit, but it is not yet the production
radius law. Prediction P17: same criterion as P16.

## Addendum 2026-12-04 16:30Z: D12, surface range from the production bond rule (before any run)

Disclosure: this addendum was written after D11 and after noting that the fitted folded-Yukawa
range is 0.8 fm. The number of strands is not chosen here: it is production's existing bond
rule. `BondFundamentalPortConjecture.portCap_two_eq_cap3Strand`: production bonds use p = 2
ports, one conjugate strand pair. Under `CrossingStrandBondRangeHypothesis` (owner ruling
2026-12-04, PR #11342), `strands_compose` gives a k-strand bond the amplitude amp(r)^k = amp(k·r),
i.e. range λ̄_π/k. With k = p = 2 the bond range is λ̄_π/2 = 0.707 fm. (Reading W6, p = 1, would
give k = 1, which is D9/D11.) Everything else as D11 (Kruppa smoothing, corpus C, depth rule).

- D12a: radius λ̄_π (production). D12b: radius 1.172 fm (corpus FCC packing, not production).

Predictions: P18: D12a heavy RMS below 12.68 MeV. P19: D12b has 28, 50, 82, 126 all shell
minima at A = 208. (My honest expectation is that P18 fails, because the depth stays shallow
at the production radius, and that P19 holds at most partly.) Conditional on
CrossingStrandBondRangeHypothesis and the C premise of RadialSpinOrbitReductionHypothesis if
anything holds; nothing is wired without an owner card.

## Addendum 2026-12-05 09:40Z: D13, why the D12a shell energy is about twice too large (before any run)

Context. D12a (folded-Yukawa well, range λ̄_π/2, production radius, corpus C, Kruppa smoothing)
makes 28, 50, 82, 126 shell minima at A = 208 and binds exactly 126 levels, but adding its shell
energy at coefficient 1 raises the heavy-band detrended RMS 12.68 → 14.81 MeV, and ²⁰⁸Pb gains
10.2 MeV against a 3.5–6.3 MeV magic underbinding (#11271, measured on the radial-placement
baseline). D12 named three untested reasons: the Strutinsky width, the depth rule, and shell
structure already present in the layered F1 placement. D13 tests the first and the third. No
constant is chosen; every arm is a diagnostic and every number is reported.

Literature (comparison and method only). Strutinsky plateau condition: the smoothed energy must
be stationary in the width γ over a range around γ ≈ ħω (Brack, Damgaard, Jensen, Pauli,
Strutinsky, Wong, Rev. Mod. Phys. 44 (1972) 320; Brack & Pauli, Nucl. Phys. A207 (1973) 401).
For finite wells the plateau is recovered by subtracting the free-box spectrum (Kruppa, Phys.
Lett. B 431 (1998) 237; Vertse, Kruppa, Nazarewicz, Phys. Rev. C 61 (2000) 064317). A
macroscopic part that already contains shell-like oscillations double counts the Strutinsky
correction (the reason FRDM fits its macroscopic part to a smooth liquid drop: Möller, Nix,
Myers, Swiatecki, At. Data Nucl. Data Tables 59 (1995) 185).

- D13a (width plateau). D12a geometry with γ/ħω(A) ∈ {1.0, 1.2, 1.5, 1.8}. Report δE at
  28, 40, 50, 82, 126 (A = 208), ²⁰⁸Pb δB and the heavy and light RMS for each.
  Prediction P20: a plateau exists: ²⁰⁸Pb δB changes by less than 25 % across γ ∈ [1.2, 1.8] ħω,
  and no γ in the set brings the heavy RMS below 12.68 MeV. If P20 holds, the width is not the
  cause.
- D13b (double counting with F1). Apply the same D12a δB (computed once, with today's depth rule)
  to two production baselines that differ only in FCC placement: today's F1 layer fill
  (`mass-table-comprehensive.witness.json` at 673c10b84) and the radial placement it replaced
  (same file at 985bae2e9). Each baseline is detrended with its own smooth fit, as in D1.
  Measure on each baseline the magic underbinding (mean detrended residual of nuclei with magic Z
  or N ≥ 20, minus the mean of nuclei 2–4 away from every magic number), the heavy RMS before
  and after adding δB, and the labelled least-squares scale s* = ⟨r̃, δB⟩/⟨δB, δB⟩ (a diagnostic
  of size, never adopted).
  Prediction P21: on the radial baseline D12a δB lowers the heavy RMS, while on F1 it does not;
  and the F1 magic underbinding is smaller than the radial one. If P21 holds, the "twice too
  large" is double counting with the layered placement, and the shell term belongs on a
  shell-free macroscopic baseline (an owner question, not a choice made here).
  If P21 fails on the radial baseline as well, double counting is not the cause.

Status of anything that holds: Conditional on `CrossingStrandBondRangeHypothesis` and the C
premise of `RadialSpinOrbitReductionHypothesis`. Nothing is wired.

## Addendum 2026-12-05 (written before any run of `depth_and_deformation_probe.py`): D14, depth rule versus missing deformation

Context. D13 measured the D12a shell energy on the shell-free radial baseline (985bae2e9): the
heavy RMS falls only 10.31 → 10.25 MeV and the labelled size diagnostic is s* = +0.53, so the
term points the right way but is about twice too large on average. D13 left the depth rule
untested. D14 tests it and one more candidate named in the literature.

Literature (comparison and method only).
- Depth. In a Woods–Saxon-type well the level spacing near the Fermi surface scales roughly as
  √V₀ / R (Bohr & Mottelson, Nuclear Structure I, §2-4). Today's rule V₀ = E_F + S̄(A) sits
  between the two physical bounds E_F (zero separation energy) and E_F + S̄. Over that range
  √V₀ changes by about 10 %, so a scaling argument says depth cannot supply a factor 2.
- Deformation. Every arm so far is spherical. Mid-shell nuclei are deformed, and a spherical
  Strutinsky correction overestimates their (positive, underbinding) shell energy; the ground
  state shell correction is lowered by the deformation energy, typically by several MeV in the
  rare-earth and actinide regions (Myers & Swiatecki, Nucl. Phys. 81 (1966) 1, which damps the
  spherical shell term away from closed shells for this reason; Möller, Nix, Myers, Swiatecki,
  ADNDT 59 (1995) 185, whose E_mic is taken at the deformed minimum). Spherical shell correction
  for ²⁰⁸Pb, where deformation is zero, is about −12 to −13 MeV in those tables.

Arms (all on the radial baseline, D12a geometry: folded-Yukawa well, range λ̄_π/2, production
radius λ̄_π, corpus C, Kruppa smoothing γ = 1.2 ħω; F1 reported alongside for completeness).
- D14a (depth). Recompute the shell energy with V₀ = E_F (S̄ set to 0) and compare with today's
  V₀ = E_F + S̄. Report ²⁰⁸Pb δB, the heavy RMS before and after, and s* for both.
  Prediction P22: s* differs between the two depths by less than 0.15, and ²⁰⁸Pb δB by less
  than 20 %. If P22 holds, the depth rule is not the cause.
- D14b (deformation fingerprint). With today's depth, split the heavy band (A > 40) into
  near-closed (Z or N within 2 of a magic number ≥ 28) and mid-shell (Z and N both at least 6
  from every magic number ≥ 8). Report s* on each subset, the mean shell energy (−δB) on each,
  and the fraction of mid-shell nuclei with positive shell energy.
  Prediction P23: s*(near-closed) ≥ 0.75, s*(mid-shell) < 0.5, and more than half of the
  mid-shell nuclei carry positive (underbinding) spherical shell energy. If P23 holds, the
  average "twice too large" is mainly the missing deformation, and the derived next step is a
  deformed (quadrupole-minimised) well, not a rescaling. If P23 fails, deformation is not the
  main cause and the excess must be looked for elsewhere.

No constant is chosen. s* is a labelled diagnostic and is never adopted. Status of anything that
holds: Conditional on `CrossingStrandBondRangeHypothesis` and the C premise of
`RadialSpinOrbitReductionHypothesis`. Nothing is wired.

## Addendum 2026-12-05 (written before any run of `frdm_refit_probe.py`): D15, shell term on a refit smooth baseline

Owner ruling (card, 2026-12-05, option A "Contact-dependent budget + FRDM base"): the shell
term sits on a shell-free macroscopic baseline, as in FRDM. D13 and D14 added the shell energy
to residuals whose smooth part had been fit *without* it, so the smooth average of the shell
energy (mean +5.6 MeV mid-shell, D14b) was never absorbed. FRDM fits its macroscopic
coefficients to B_exp minus the microscopic energy (Möller, Nix, Myers, Swiatecki, ADNDT 59
(1995) 185, §2). D15 does the same with the D1 smooth basis.

- D15a. D12a shell energy, today's depth, γ = 1.2 ħω. Refit the D1 smooth basis to
  (B_pred + δB − B_AME) on each baseline (radial 985bae2e9, F1 673c10b84). Report heavy and
  light RMS against the D1 detrend without δB, ²⁰⁸Pb residual before and after.
- D15b (labelled diagnostic, never adopted). Joint least squares of the smooth basis plus one
  coefficient s on δB; report s*.

Prediction P24: on the radial baseline the D15a heavy RMS is at least 0.5 MeV below the D1
value (10.31 MeV), and the D15b s* lies in [0.75, 1.3]. If P24 holds, the "twice too large"
was the unabsorbed smooth part of the shell energy, and the term at coefficient 1 is
consistent with an FRDM-style baseline. If it fails, the excess is in the shell term itself.

Status of anything that holds: Conditional on `CrossingStrandBondRangeHypothesis` and the C
premise of `RadialSpinOrbitReductionHypothesis`. Nothing is wired; the smooth basis is the D1
diagnostic detrend, not a production macroscopic formula.

## Addendum 2026-12-05 (written before any run of `budget_baseline_probe.py`): D16, shell term on the contact-dependent bond budget

Input. The binding-scale thread's contact-dependent budget (PR #11764, commit d05fbc7c6,
`computations/probes/contact_dependent_budget/contact-dependent-budget.witness.json`), keys
`per_nucleus_Rb_half_radial` (radial FCC placement, shell-free) and `per_nucleus_Rb_half`
(layered F1 placement), column B_Rb_half − C_corpus. The two placements share every occupied
site for A ≤ 68. The budget has a smooth −12 % shortfall above A = 16, so a raw comparison is
dominated by it; the shell term is therefore judged on the D15 refit, and the raw numbers are
reported without a prediction. No scale is adopted, for the budget or for the shell term.

- D16a. D12a shell energy (unchanged). For each placement, the D1 smooth basis is fit to
  B_budget − B_AME (D1) and to B_budget + δB − B_AME (D15-style). Report heavy and light RMS,
  the ²⁰⁸Pb residual, and the joint s* (diagnostic).
- D16b. The same split restricted to A ≥ 69, where the placements differ.

Prediction P25: on the radial budget, joint s* lies in [0.75, 1.3] and the refit heavy RMS is
at least 0.5 MeV below the D1 value. Prediction P26: on the layered budget, joint s* for
A ≥ 69 is lower than the radial value for A ≥ 69 by at least 0.3 (the layered placement
double counts). If P25 holds, the shell term at coefficient 1 carries over from the diagnostic
production baseline to a budget derived bond by bond.

Status of anything that holds: Conditional on `CrossingStrandBondRangeHypothesis`, the C premise
of `RadialSpinOrbitReductionHypothesis`, and the budget's own classes (`BondShareIsContactCount`,
W6). Nothing is wired.

## Addendum 2026-12-05 (written before any run of `oes_level_spacing_probe.py`): D17, odd-even staggering from level spacing

Context. The pairing thread (PR #11746, `docs/audits/2026-12-05-beta-isospin-step-anatomy.md`)
finds that the light band A 17–56 needs a pair bonus of about 2.12 MeV while the T = 1 interface
supplies 1.28 MeV; the 0.84 MeV excess was handed to this bean as a level-spacing question.

Literature (method and comparison only). Satuła, Dobaczewski, Nazarewicz, PRL 81 (1998) 3599,
nucl-th/9804060: the three-point filter Δ⁽³⁾(N) = (−1)^N [2B(N) − B(N−1) − B(N+1)]/2 at odd N
measures pairing, while at even N it carries in addition about half the spacing ε between the
last occupied and first empty single-particle level, Δ⁽³⁾(even) − Δ⁽³⁾(odd) ≈ ε/2. Bertsch et al.,
PRC 79 (2009) 034306, 0812.0747: same conclusion from self-consistent mean field. Both are cited
from their abstracts; arxiv.org is blocked here, so neither is ingested.

Arms (no pairing, no fitted constant).
- Model ε/2. For every nucleus with A in a band, even N, the D12a spherical spectrum at that A
  (folded Yukawa, range λ̄_π/2, production radius, corpus C, today's depth) is split into Kramers
  pairs; ε is the gap between the last filled and first empty pair at N (zero when N/2 falls
  inside a degenerate j level). Report the band mean of ε/2, and the same at even Z.
- AME signature. From AME2020 (not estimated), band means of Δ⁽³⁾ at even-N centres and at odd-N
  centres, and their difference (likewise in Z).
- Bands: 17–56, 57–150, 151–300.

Prediction P27: in A 17–56 the model band mean of ε/2 (neutrons and protons averaged) lies within
±40 % of the AME difference Δ⁽³⁾(even) − Δ⁽³⁾(odd). Prediction P28: both the model ε/2 and the
AME difference fall by at least a factor 1.5 from A 17–56 to A 57–150. My expectation: the
spherical model under-predicts mid-shell (degenerate j levels give ε = 0 where a deformed field
would split them), so P27 may fail low; that would point to deformation rather than to pairing.

Scope: the 0.84 MeV comes from a β⁻ remainder, not from Δ⁽³⁾, so the comparison with it is
order of magnitude only; the preregistered test is the AME Δ⁽³⁾ signature. Nothing is wired.
Status if anything holds: Conditional on `CrossingStrandBondRangeHypothesis` and the C premise of
`RadialSpinOrbitReductionHypothesis`.

## Addendum 2026-12-05 (written before any run of `deformed_well_probe.py`): D18, quadrupole-deformed well

Context. D17 found that the spherical D12a spectrum gives about half the light-band odd-even
signature, and that half the even fillings sit inside a degenerate j level (zero gap). The user
chose to test a deformed well next ("Yes, start the probe"), Lean first, nothing wired without a
compiled Conditional class.

Literature (method only). Nilsson, Mat. Fys. Medd. 29 no. 16 (1955), `[nilsson1955]`: in an
axial well a j level splits into (2j+1)/2 Kramers doublets labelled by Ω. Bohr and Wheeler,
Phys. Rev. 56 (1939) 426, `[bohr-wheeler1939]`: liquid-drop stiffness (2/5)E_s α² − (1/5)E_C α².
Strutinsky, Nucl. Phys. A95 (1967) 420, `[strutinsky1967]`, and Brack et al., Rev. Mod. Phys. 44
(1972) 320: equilibrium deformation from the shell correction on a macroscopic energy.
Corpus: `observations/strutinsky-from-graded-trace.md` names δE_shell at β₂ as the next test; the
corpus has no derived E_s, E_C (`bw-mass-decomposition-dictionary`), so no derived stiffness.

Lean (compiled before this run, lean-direct exit 0, no sorry, standard axioms only):
`QOU/Nuclear/DeformedShellQuadrupole.lean`. Proved: the Bohr–Wheeler stiffness is positive iff
E_C < 2E_s; a spherical level of 2k states has k − 1 zero-gap inner even fillings; a split level
has a positive gap at every even filling; under the named premise
`DeformedShellSelectionHypothesis`, a shell gain larger than the stiffness cost forces a deformed
selected shape, and with zero stiffness the selected shell energy is at most the spherical one.

The deformed well (no new constant). The corpus sharp surface R is deformed to
R(θ) = R'(1 + β Y₂₀(θ)), R' = R(1 + 3β²/(4π))^(−1/3) (volume conserved to second order). The
same Yukawa fold (range λ̄_π/2) is applied to the deformed ball. Its exact first-order quadrupole
part is the fold of the surface layer: δV(r) Y₂₀(θ), δV(r) = −(V₀/f(0)) μ³ R'³ β i₂(μ r<) k₂(μ r>),
μ = 1/range, r< = min(r, R'), with i₀(x) = sinh x / x, k₀(x) = e^{−x}/x. Depth, production radius,
corpus C (spin-orbit kept spherical, an approximation stated as such) and γ = 1.2 ħω as D12a.
The Hamiltonian is diagonalised in the spherical box basis per Ω (mixing l, l ± 2 and j), with
the angular factor from Clebsch–Gordan and Gaunt coefficients. Free (Kruppa) reference unchanged.
Self-check: at β = 0 the code must reproduce the D12a δE within 0.05 MeV on ²⁰⁸Pb, ⁴⁰Ca, ¹⁶O.

Grid β ∈ {−0.30, −0.20, −0.10, 0, 0.05, 0.10, …, 0.45}. Selection arm (primary, the k = 0 case of
the Lean class): β* = argmin over the grid of δE_Z(β) + δE_N(β). No stiffness is fitted; a fitted
stiffness would be selection against the target.

Measurements, at β*: (M1) band mean of ε/2 at even N and Z (ε = gap between last filled and first
empty doublet) and the zero-gap fraction, against the D17 AME signature; (M2) β* for doubly magic
nuclei and for even-even 152 ≤ A ≤ 180; (M3) the D15a refit on the radial baseline with δE(β*)
replacing the spherical δE (heavy RMS; joint s* as a labelled diagnostic).

Predictions.
- P29: light band (A 17–56) model ε/2 within ±40 % of the AME difference 1.237 MeV (D17: 0.592).
- P30: zero-gap fraction below 0.15 in every band (D17: 0.52, 0.67, 0.74).
- P31: |β*| ≤ 0.05 for each of ¹⁶O, ⁴⁰Ca, ⁴⁸Ca, ¹³²Sn, ²⁰⁸Pb present in the table, and the median
  β* over even-even 152 ≤ A ≤ 180 lies in [0.15, 0.40] (the rare-earth literature range).
- P32: D15a heavy RMS with δE(β*) at least 0.3 MeV below the spherical 9.73 MeV.
My expectation: P30 and the magic half of P31 hold; with no stiffness, shell-only selection may
over-deform light and transitional nuclei, so P29 and P32 are uncertain.

Status of anything that holds: Conditional on `DeformedShellSelectionHypothesis` (zero-stiffness
arm), `CrossingStrandBondRangeHypothesis`, and the C premise of
`RadialSpinOrbitReductionHypothesis`. Nothing is wired.

## Addendum 2026-12-05 (written before any run of `surface_gap_probe.py`): D19, does the finite surface make the N = 50, 82 shell gaps?

Context. User, 2026-12-05: "explore if shell and surface. Gaps at N = 50 and 82 need a surface
term." The gap is the two-neutron-separation drop recorded in `2026-12-04-tetra-fold-magic-shell.md`:
production S2n drop at N = 50 / 82 / 126 is 0.48 / 0.12 / −0.34 MeV against AME 4.6 / 4.5 / 3.6.
D12a already adds a Kruppa-Strutinsky shell term whose surface is the strand-pair Yukawa fold
(range λ̄_π/2). The question is whether that surface term supplies the gap, and whether it is the
surface (finite range) that does it.

Literature (method only; arxiv.org blocked, cited from abstracts). Mayer 1949 and Haxel–Jensen–
Suess 1949 (spin-orbit magic numbers); Strutinsky 1967 `[strutinsky1967]`; Möller–Nix–Myers–
Swiatecki, ADNDT 59 (1995) 185 (FRDM: shell correction on a macroscopic part). Reused corpus
results, not redone: PR 11829 / bean qou-fcct (the same range λ̄_π/2 independently gives
c(3) = 1.2423 against q₀² = 1.2321 for the charge surface; k = 1, 3 fail), and PR 11819
(`SitePackedCharge`, same length d and smearing). D15 (refit baseline, s* = 0.99) and D12a (range,
radius, C, depth, γ) are used unchanged.

Observable. G(N) = 2B(Z,N) − B(Z,N−2) − B(Z,N+2) = S2n(N) − S2n(N+2), the S2n drop at magic N,
averaged over even-Z nuclides with A ≥ 40 whose two neighbours exist, at N = 20, 28, 50, 82, 126,
for AME2020 and for each arm built on the same nuclide set.

Arms (no new constant): PROD = the F1 production baseline (673c10b84); PROD + dB(k) with the
D12a shell energy at strand count k, range λ̄_π/k: k = 1 (1.414 fm), k = 2 (production, 0.707 fm),
k = 3 (0.471 fm). Reported also with the D1 smooth part refit (D15a) so the baseline is shell free
in the FRDM sense; the refit arm is the primary comparison, PROD alone is the reference.

Predictions.
- P33: with k = 2, G at N = 50 and N = 82 is each at least 2.5 MeV (production: 0.48, 0.12).
- P34: with k = 2, |G − AME| is smaller than PROD's at each of N = 20, 28, 50, 82, 126.
- P35: the surface matters: |G_{k=3} − G_{k=1}| ≥ 1.0 MeV at both N = 50 and N = 82.
- P36: the AME ordering G(50) ≳ G(82) > G(126) is reproduced by k = 2.
My expectation: P33 and P35 probably hold (D14: δE minima at 50, 82 with C = −(q₀−1)), P34 fails at
N = 20 and 28 (layered baseline already overshoots there, D13), P36 uncertain. A positive result
means the finite strand-pair surface, with spin-orbit C, is what supplies the gap; it does not
mean a separate surface energy term is needed.

Status of anything that holds: Conditional on `CrossingStrandBondRangeHypothesis` and the C premise
of `RadialSpinOrbitReductionHypothesis`. Nothing is wired.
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
## Addendum 2026-12-04 19:20Z: D13, is the D12 shell energy really twice too large? (before any run)

D12 called the shell energy "about twice too large" by comparing ²⁰⁸Pb's δB = +10.2 MeV with the
3.5–6.3 MeV magic dip of the *detrended* residual (D1). That comparison is not like for like:

- Literature first. Strutinsky shell corrections for ²⁰⁸Pb are about −10 to −14 MeV (Brack,
  Damgaard, Jensen, Pauli, Strutinsky, Wong, Rev. Mod. Phys. 44 (1972) 320; Möller, Nix, Myers,
  Swiatecki 1995 FRDM tables). The D12a value, −10.2 MeV, sits inside that range.
- In every mass formula the liquid-drop coefficients are refitted *with* the shell term present,
  because the Strutinsky δE has a smooth A- and (N−Z)-dependent part. D9–D12 added δE to a
  residual already detrended *without* it, so that smooth part was counted as error.
- Coordinator lead checked structurally: the D12 shell sum counts each (n, l, j, m) level once per
  species; it is not built from a doubled word W†W, so the centre-average fix of PR #11420 has no
  counterpart here.

D13 (D12a geometry exactly: range λ̄_π/2, production radius, corpus C, Kruppa smoothing): refit
the same four-term smooth basis (A, A^{2/3}, (N−Z)²/A, Z(Z−1)/A^{1/3}) to (B_pred − B_AME) + δB
and compare its heavy-band (A > 40) RMS with the 12.68 MeV baseline (the same basis refitted
without δB). The smooth basis is a diagnostic detrend, as in D1; no coefficient enters the compute.

Predictions:
- P20: the re-detrended heavy RMS is below 12.68 MeV.
- P21: the re-detrended magic-distance bins (D1's binning) show a smaller magic dip than D1's
  3.5 MeV (Z) / 6.3 MeV (N).
If P20 holds, the D12 shell energy improves the binding table once its smooth part is absorbed,
Conditional on CrossingStrandBondRangeHypothesis and the C premise; wiring would still need an
owner card, since production has no refitted liquid-drop part to absorb it.

## Addendum 2026-12-04 19:35Z: D14, remove the double count (owner, verbatim: "fix")

D13 showed the tetrahedral-layer fold already carries most of the shell binding, so the D12
shell term on top counts it twice. The fix to test: the radial placement (the pre-2026-12-04
production ordering, `build_fcc_shell_ordering(layers=False)`, which D1 found smooth with magic
nuclei underbound) plus the D12a shell energy (range λ̄_π/2, production radius, corpus C, Kruppa).
Everything else in B_pred is production (strong part from TetrahedralSimplicialEvaluator minus
corpus Coulomb), as in `tetra_fold_magic/layer_vs_radial_compare.py`. Nothing is wired: the
layer fold is an owner ruling, so any switch goes to an owner card.

Predictions (before any run):
- P22: detrended heavy-band (A > 40) RMS of radial + shell is below production's 12.68 MeV.
- P23: mean |B_pred − B_AME|/B_AME over the measured set is no worse than production's.
- P24: the magic-distance dip of radial + shell is smaller in size than production's
  (Z: +3.9 MeV overbound; N: 2.0 MeV underbound).

## Addendum 2026-12-07 01:30Z: D20, do the S2n shell gaps select the spin-orbit strength C or C/2? (written before `half_c_gap_probe.py` exists)

Leads: N43 (spin-orbit factor 1/2, a convention with no derivation; the 5He comparison of 2026-12-05 favours C = −(q₀−1)/2) and the
D19 overshoot at N = 126 (8.49 MeV against AME 3.63). Bean qou-jn4w. Literature: Mayer 1949, Haxel–Jensen–Suess 1949 (l·s fitted);
Nilsson V = −κħω(2l·s + μ(l² − ⟨l²⟩)), so C = −2κ (corpus definition, `nilssonCentroidLevel`); Bertsch et al. 2009 and the standard
shell-model reading that the N = 50, 82, 126 gaps are opened by the spin-orbit intruders g9/2, h11/2, i13/2, so the gap size moves with C.

Setup: exactly D19 (`surface_gap_probe.py`): S2n drop G(N) averaged over even-Z nuclides with A ≥ 40 at N = 20, 28, 50, 82, 126, F1
production baseline plus the D12a shell energy at range λ̄_π/2 (k = 2), width γ = 1.2, with one change: the l·s coefficient.
Arms: **H1** C = −(q₀−1) (reproduces D19 k = 2: 3.02, 4.83, 8.49 at N = 50, 82, 126), **H2** C = −(q₀−1)/2, **H0** C = 0 (control).
Level positions are float64 as in D11–D19 (diagnostic, existing machinery); statistics mpmath. AME2020 is the comparison boundary only.
Nothing is fitted or wired.

Predictions (before any run):
- P37: |G_H2(126) − AME(126)| < |G_H1(126) − AME(126)|.
- P38: H2 keeps the gaps: G_H2(50) ≥ 2.5 and G_H2(82) ≥ 2.5 MeV.
- P39: summed over N = 50, 82, 126, Σ|G − AME| is smaller for H2 than for H1.
- P40 (control): H0 has G(50) < 1.5 and G(82) < 1.5 MeV (the gaps need the spin-orbit term at all).
My expectation: P40 holds, P37 holds, P38 fails at N = 50 (the g9/2 gap is the most C-sensitive). If P37–P39 hold, the shell gaps give a
second, independent comparison favouring the half (with 5He); that is still not a derivation of the 1/2, and nothing would be wired.

## Addendum 2026-12-07 01:55Z: D21, the spin-orbit as the surface derivative of the corpus well (written before `thomas_profile_probe.py` exists)

D20 showed that no constant C fits N = 50, 82 (full C) and N = 126 (less), and 5He favoured C/2. Literature: the spin-orbit potential of a
central mean field has the Thomas form V_so(r) ∝ (1/r) dV/dr · l·s (Bohr–Mottelson vol. 1, ch. 2; the relativistic mean field gives the
same radial form, Sulaksono et al. nucl-th/0502014). For the harmonic oscillator (1/r) dV/dr = mω² is constant, so the Thomas form
reduces exactly to a constant l·s coefficient. That fixes the normalisation with no new number:

  V_so(r) = C · ħω(A) · (l·s) · (1/r) V'(r) / (m ω(A)²),  C = −(q₀−1) (corpus), m ω² = (ħω)² / (ħ²/m),

with V the D12a folded-Yukawa well at range λ̄_π/2 (the D19 k = 2 arm) and ħω(A) the corpus oscillator frequency. In the oscillator
limit it equals the D19 arm exactly. Each level is shifted by first-order perturbation, ⟨u_nl| V_so |u_nl⟩, using the radial
eigenvector of the same finite-difference Hamiltonian; V' by central differences. Level machinery float64 as in D11–D20 (diagnostic);
statistics mpmath. AME2020 comparison only. Nothing fitted or wired.

Observables: G(N) at N = 20, 28, 50, 82, 126 as D19/D20, and the profile ratio ρ_nl(A) = ⟨u|(1/r)V'|u⟩/(mω²) for the 0p orbit at A = 16,
0g at A = 90, 0h at A = 132, 0i at A = 208.

Predictions (before any run):
- P41: G(50) ≥ 2.5 and G(82) ≥ 2.5 MeV (the gaps stay).
- P42: |G(126) − AME(126)| < 4.86 MeV (D19/H1's deviation).
- P43: Σ|G − AME| over N = 50, 82, 126 is below 6.68 MeV (H1).
- P44: ρ(0p, A = 16) lies in [0.35, 0.65], i.e. the light-nucleus effective strength comes out near half of C from the well shape alone.
- P45: ρ(0i, A = 208) < ρ(0g, A = 90) (the i13/2 intruder sees a weaker effective coupling than g9/2).
My expectation: P41 uncertain (the folded well is flat inside, so ρ < 1 for every orbit), P44 uncertain. If P41–P44 hold, the N43
half would be an output of the Thomas form on the corpus well (Conditional on the well and on C), not a convention; that would be put to
the owner before anything is written as Conditional.

## Addendum 2026-12-07 02:10Z: D22, is the N = 126 overshoot in the baseline or in the shell term? (written before `gap_attribution_probe.py` exists)

Owner card 2026-12-07 01:22Z ("Do all of these", item: chase the N = 126 overshoot). D19–D21: G(126) = 8.49 MeV against AME 3.63, but the
F1 production baseline without any shell term already gives 4.26 there, while it gives −0.76 and −0.28 at N = 50 and 82. D13 and D15
found that the layered F1 placement double counts shell structure. Literature: Strutinsky 1967 and Brack et al. 1972 (shell correction =
total minus a smooth part; the smooth part must itself be shell-free); Myers–Swiatecki liquid drop for the smooth reference.

Smooth reference (comparison side, diagnostic, as D15): the four-term smooth basis A, A^{2/3}, (N−Z)²/A, Z(Z−1)/A^{1/3}
(`shell_coulomb_attribution_probe.smooth_basis`) projected out of a set of B values by least squares over all F1 rows; G_smooth(X) is
G(N) of that projection. Shell part of an arm X: S_X(N) = G_X(N) − G_smooth(X)(N). Same nuclide chains as D19.

Predictions (before any run):
- P50: the baseline carries a spurious 126 gap: S_PROD(126) ≥ 2 MeV.
- P51: the shell term's own contribution at 126, G_{PROD+dB}(126) − G_PROD(126), is within 50 % of S_AME(126).
- P52: the same holds at N = 50 and N = 82.
- P53 (control): |S_PROD(50)| and |S_PROD(82)| are each below 1.5 MeV (the baseline has no gap there).
Reading: P50 and P51 hold → the 126 overshoot is the baseline's double count, not the shell term, and the fix belongs to the
macroscopic part (bean qou-brng / the contact budget), not to C. P51 fails → the shell term itself overshoots at 126.
