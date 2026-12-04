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
