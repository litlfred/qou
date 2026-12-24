# Finite nuclear surface from the pion range, and the Coulomb shape above Z = 8

Date: 2026-12-04. Bean `qou-jn4w` (stays open). Follows PR #11271
(`docs/audits/2026-12-04-shell-and-coulomb-attribution.md`, D1–D8). Preregistrations:
`computations/probes/shell_coulomb_attribution/PREREGISTRATION.md` (addendum D9, commit
e3596b67c, pushed before the run) and `computations/probes/coulomb_nodeless_shape/PREREGISTRATION.md`
(D10, pushed before the run). Both are diagnostics. **No production term, content block or number
changes.** AME2020 is the comparison boundary only.

## Literature

- Folded-Yukawa single-particle potential: Bolsterli, Fiset, Nix, Norton (1972); Möller & Nix
  (1981); Möller, Nix, Myers, Swiatecki, FRDM (1995). A sharp uniform sphere folded with a
  normalised Yukawa kernel; the range a = 0.8 fm is fitted.
- Woods–Saxon diffuseness a_WS ≈ 0.65 fm, 10–90 % thickness t ≈ 4.39 a_WS ≈ 2.4 fm
  (Bohr–Mottelson vol. 1, §2-4); Hofstadter's charge thickness ≈ 2.3 fm.
- Strutinsky with a finite well: the continuum is discretised in a box (Brack et al. 1972).
- Charge densities beyond 0p fill orbitals with radial nodes, 1s0d, 1p0f (de Vries, de Jager,
  de Vries 1987).

## D9. Folded-Yukawa well at the pion range

Probe `computations/probes/shell_coulomb_attribution/folded_yukawa_probe.py`, witness
`shell-coulomb-attribution-folded-yukawa.witness.json`. Shape: the production ball
R = λ̄_π A^{1/3} folded with the unit Yukawa kernel of range λ̄_π (closed form in the
preregistration). Depth V₀ = E_F + S̄(A): E_F = 24.09 MeV at the production density
ρ = 3/(4π λ̄_π³) = 0.0844 fm⁻³, S̄ = mean production B/A at A (5.18 MeV at A = 208, so
V₀ = 29.26 MeV). Box R + 8 λ̄_π, l ≤ 16, Strutinsky γ = 1.2 ħω(A), M = 2, as D7/D8.

**Baseline moved.** On today's main (F1 layer fold, corpus Coulomb) the heavy-band (A > 40)
detrended RMS is 12.68 MeV, not the 10.31 MeV of #11271, and the light band (16 ≤ A ≤ 40) is
9.37 MeV. The comparisons below are against the new baseline.

| case | δE at 28, 50, 82, 126 (ħω, A = 208) | closures at A = 208 | heavy RMS | light RMS | ²⁰⁸Pb δB |
|---|---|---|---|---|---|
| D9a, no l·s | +1.15, +1.60, +0.93, −1.29 | 2, 8, 18, 20, 34, 40, 58, 70, 92, 112 | 12.68 → 19.36 | 9.37 → 57.05 | +1.8 MeV |
| D9b, corpus C = −(q₀ − 1) | +0.11, +0.02, −1.41, **−1.26** | 2, 8, 14, 20, 28, 40, 50, 70, 82, 112 | 12.68 → 25.31 | 9.37 → 65.42 | +13.4 MeV |

- **P9 holds.** The 10–90 % thickness at A = 208 is 4.64 fm, against the literature 2.4 fm
  (×1.93). The pion range λ̄_π = 1.41 fm is about 1.8 times the fitted folded-Yukawa range
  0.8 fm, and the tail e^{−r/λ̄_π} is correspondingly too slow.
- **P10 holds.** Without l·s the folded well worsens both bands.
- **P11 fails, in an informative way.** With the corpus C the finite surface does what neither
  end of D7/D8 did: 82 and **126 are now shell minima** (δE = −1.41, −1.26 ħω) and 28, 50, 82
  appear as closures at A = 208. But 28 and 50 lose their minima (+0.11, +0.02 ħω), and both RMS
  bands get much worse. Not adopted.
- **Why both bands blow up: the well is too shallow to hold the nucleons.** (Post-run diagnostic, not preregistered.) Counting bound levels
  (E < 0) per species: 10 at A = 20, 20 at A = 40, 70 at A = 100, 112 at A = 208. So at A = 208
  the 126 neutrons already run 14 levels into the box continuum, and lighter nuclei sit at the
  edge. Strutinsky smoothing over box states is not meaningful there (the light band jumping to
  57–65 MeV is that failure, not physics). The shallow depth comes from the production density:
  ρ = 0.084 fm⁻³ is about half the saturation density 0.16 fm⁻³, so E_F is 24 MeV instead of
  about 37 MeV. This is the same r₀ = λ̄_π problem #11271 flagged (radius about 16 % large,
  volume about 1.6 times large), seen from the single-particle side.

Scope (a): the pion-range fold gives a surface about twice too thick, and with the corpus density
the well does not bind a heavy nucleus. The finite thickness is the right direction for 126
(Conditional on the C premise and on the bond-range premise, which is on a card), but no number
here is usable until the radius law is derived. Open: (1) the corpus radius law (r₀ against
λ̄_π, `coulomb-pshell-wired` arc), which fixes both the depth and the surface; (2) a
continuum-safe smoothing (Kruppa 1998) before any finite-well shell energy is scored.

## D10. Nodeless q-Bessel Coulomb shape for Z = 9..50

Same construction as the wired p-shell f(Z) (ν = l + ½, Hahn–Exton J_ν on the 1/q₀ lattice,
n = 0), extended by filling the nodeless orbitals 0d, 0f, 0g, 0h in order of l, 2(2l + 1) each.
Probe `computations/probes/coulomb_nodeless_shape/coulomb_nodeless_shape_probe.py`, witness
`coulomb-nodeless-shape.witness.json`.

- f(Z) falls monotonically from 0.5200 (Z = 2) through 0.5088 (Z = 8), 0.4990 (Z = 20), 0.4907
  (Z = 40) to 0.4884 (Z = 50). It stays 5–12 % above the imported ball 0.4648 at every Z, i.e.
  every Coulomb energy rises by that much against production.
- Mirror displacement energies (production radius, comparison only):

| mirror pair | AME2020 (MeV) | ball | nodeless | ball error | nodeless error |
|---|---|---|---|---|---|
| ¹⁷O/¹⁷F | 3.543 | 3.803 | 4.094 | +7.3 % | +15.6 % |
| ²⁹Si/²⁹P | 5.725 | 5.569 | 5.974 | −2.7 % | +4.4 % |
| ³⁹K/³⁹Ca | 7.307 | 6.848 | 7.248 | −6.3 % | −0.8 % |
| ⁴¹Ca/⁴¹Sc | 7.278 | 7.089 | 7.500 | −2.6 % | +3.1 % |

- **P12 failed**, because my bound was wrong, not the probe: I predicted 0.4648 < f < 0.5, taking
  0.5 (thin shell) as an upper limit. It is not one for a diffuse density; f > 0.5 for Z ≤ 18.
- **P13 failed in the mixed direction.** The nodeless shape is better at A = 39 and worse at
  A = 17, 29 and 41; mean absolute error 4.7 % (ball) against 6.0 % (nodeless). There is no
  clean improvement to claim, and choosing it for A = 39 would be selection against the target.
- **P14 holds (scope).** The nodeless filling disagrees with the oscillator order past Z = 8 (1s
  enters with 0d). The corpus construction has no radial-node rule, so it cannot be wired above
  Z = 8 until one is derived. The ball stays the stated import above A = 16.

Consistent with #11271: the Coulomb shape moves binding by under 1 % and is not where the binding
error is. The open item is the radial-node rule for the q-Bessel shells.

## Related

- #11260 (merged): the extensive strong deficit is volume-shaped and per-contact; W6 supplies its
  volume part. Open PR #11330 (Lean, sorry-free) bounds strand-pair routings at 3A/2 merges
  against the ceiling 3A − 1, so W6's doubled budget is many-body routing, not more pair bonds.
  Once #11330 merges, the #11260 audit should cite it.
- The depth failure in D9 and the r₀ = λ̄_π radius in #11271 are one open item: the corpus
  radius law.

## D11. Labelled diagnostic: continuum-safe smoothing and the radius (owner card 2026-12-04)

Owner card choice *"Yes, as a labelled diagnostic"* on "Run the soft-surface test at a fitted
radius to see if radius alone fixes it?". Probe `kruppa_radius_probe.py`, witness
`shell-coulomb-attribution-kruppa-radius.witness.json`, preregistered (addendum D11, D11c added
before the full run). D9b geometry with Kruppa's (1998) continuum-safe Strutinsky: the smoothed
free-box levels are subtracted. Heavy baseline 12.68 MeV, light 9.37 MeV. **Nothing is wired;
D11b uses a fitted radius and is a Reading.**

| case | r₀ (fm) | δE at 28, 50, 82, 126 (ħω, A = 208) | bound levels A = 208 | heavy RMS | light RMS | ²⁰⁸Pb δB |
|---|---|---|---|---|---|---|
| D11a production | 1.414 (λ̄_π) | +0.07, −0.35, −0.71, +0.46 | 112 | 13.62 | 9.40 | +1.2 MeV |
| D11b fitted (Reading) | 1.200 | +0.46, +0.17, +0.10, −3.06 | 106 | 14.18 | 9.91 | +14.8 MeV |
| D11c corpus FCC packing | 1.172 | +0.52, +0.26, +0.27, −3.81 | 96 | 14.84 | 9.98 | +17.7 MeV |

- **P15 holds.** The continuum-safe smoothing removes the D9 blow-up (light band 57–65 → 9.4 MeV),
  so that part of D9's failure was the method. The heavy band is still slightly worse (13.62).
- **P16 and P17 fail.** A smaller radius does not help: the heavy RMS rises (14.18 fitted,
  14.84 FCC), 126 becomes strongly bound but 28, 50 and 82 lose their minima. So **the radius
  alone does not fix the shells, and a fitted radius is worse than today's production**
  (owner question "if fitted, is it no worse than current?": no).
- **What it points to (post-run reading).** The number of bound levels at A = 208 *falls* as the
  radius shrinks (112 → 106 → 96), although the depth rises. With a 1.41 fm fold the surface
  is a large fraction of a small nucleus, so the well loses volume faster than it gains depth;
  in every case 1,856–2,430 of the 4,968 proton/neutron species have more nucleons than bound
  levels. The pion-range surface (now the named premise `CrossingStrandBondRangeHypothesis`,
  PR #11342) is the binding constraint, not r₀. A surface about half as thick (the fitted
  folded-Yukawa 0.8 fm) is what the literature uses; the corpus has no derived reason for a
  shorter range. Open: does the bond range per crossing strand shrink with the number of
  strands crossing (`strands_compose`: k strands give range λ̄_π/k), and is k = 2 forced at the
  surface? That would give 0.71 fm without a fit. Not tested here.

## D12. Surface range λ̄_π/2 from production's strand-pair bond rule

Preregistered (addendum D12, written after D11; disclosure there). Production bonds use one
conjugate strand pair (p = 2, `portCap_two_eq_cap3Strand`). Under the owner-ruled
`CrossingStrandBondRangeHypothesis` (PR #11342, merged), `strands_compose` gives a two-strand bond
the range λ̄_π/2 = 0.707 fm. No constant is chosen. Probe `two_strand_range_probe.py`, witness
`shell-coulomb-attribution-two-strand-range.witness.json`; Kruppa smoothing, corpus C, depth
rule as D11.

| case | r₀ (fm) | δE at 28, 40, 50, 82, 126 (ħω, A = 208) | bound levels A = 208 | heavy RMS | light RMS | ²⁰⁸Pb δB |
|---|---|---|---|---|---|---|
| D12a production | 1.414 | **−0.13, +0.09, −0.56, −1.06, −0.96** | 126 | 12.68 → 14.81 | 9.37 → 9.26 | +10.2 MeV |
| D12b corpus FCC | 1.172 | +0.19, −0.37, −0.21, −0.76, −1.27 | 112 | 12.68 → 14.23 | 9.37 → 10.41 | +10.2 MeV |

- **Surface thickness 2.31 fm** at A = 208, against Hofstadter's 2.3 fm and the Woods–Saxon
  2.4 fm. No fit: it follows from the ruled bond range and the production p = 2 rule.
- **D12a gives the spin-orbit magic pattern at A = 208:** 28, 50, 82 and 126 are all shell
  minima and the oscillator closure 40 is not. No earlier case (D4–D11) did this without a
  scanned constant. This was *not* a preregistered prediction for D12a (P19 was stated for
  D12b), so it is reported as observed. The well also binds exactly 126 levels at A = 208.
- **P18 fails.** Adding the shell energy at coefficient 1 still raises the heavy RMS
  (12.68 → 14.81 MeV). ²⁰⁸Pb gains 10.2 MeV against the 3.5–6.3 MeV magic underbinding found in
  #11271, so the shell energy is about twice too large where it is right in sign. Candidate
  reasons, untested: the depth rule (E_F at the production density), the Strutinsky width, or
  shell structure already partly present in the layered F1 placement.
- **P19 fails.** At the FCC radius 28 is not a minimum.

Status: the shell *pattern* and the surface *thickness* come out of corpus objects at the
production radius, Conditional on `CrossingStrandBondRangeHypothesis` and on the C premise of
`RadialSpinOrbitReductionHypothesis`. The shell *energy* does not yet improve the binding table,
so nothing is wired. Note (thread "Test the nuclear binding conjectures", PR #11366): if the
port-cap rule in production changes (geometric mean → min), the baseline here moves and D9–D12
should be rerun.

## D13. Why the D12a shell energy is about twice too large (preregistered, 2026-12-05)

Preregistered (addendum D13, commit 97e67422b, before the run). Probe
`shell_energy_scale_probe.py`, witness `shell-coulomb-attribution-shell-energy-scale.witness.json`.
D12a geometry (range λ̄_π/2, production radius, corpus C, Kruppa smoothing, D12 depth rule).
Nothing wired; s* = ⟨r̃, δB⟩/⟨δB, δB⟩ over A > 40 is a labelled size diagnostic, not adopted.

**D13a, Strutinsky width.**

| γ/ħω | δE at 28, 40, 50, 82, 126 (ħω, A = 208) | ²⁰⁸Pb δB | heavy RMS 12.68 → | s* |
|---|---|---|---|---|
| 1.0 | −0.14, +0.10, −0.55, −1.00, −1.08 | +10.4 | 14.70 | −0.92 |
| 1.2 | −0.13, +0.09, −0.56, −1.06, −0.96 | +10.2 | 14.81 | −0.83 |
| 1.5 | −0.13, +0.05, −0.63, −1.12, −0.71 | +9.2 | 15.13 | −0.61 |
| 1.8 | −0.13, −0.04, −0.78, −1.11, −0.40 | +7.5 | 15.77 | −0.38 |

**P20 fails, narrowly:** ²⁰⁸Pb δB moves 26 % over γ ∈ [1.2, 1.8] (limit 25 %); 126 weakens with γ
while 50 strengthens, so the plateau is poor for N = 126. No γ improves the heavy RMS, so the
width is not the cause.

**D13b, F1 against radial placement** (same δB at γ = 1.2; each baseline detrended on its own;
2,484 nuclides in both):

| baseline | heavy RMS before → after | light RMS | ²⁰⁸Pb r̃ (pred − AME) | s* |
|---|---|---|---|---|
| F1 layer fill (673c10b84, main) | 12.68 → 14.81 | 9.37 → 9.26 | **+11.1** (overbound) | **−0.83** |
| radial (985bae2e9) | 10.31 → **10.25** | 9.57 → 9.55 | **−20.6** (underbound) | **+0.53** |

- On the radial baseline the shell energy points the right way: it lowers the heavy RMS slightly,
  and its best scale s* = 0.53 says it is about twice too large there.
- On F1 the residual anti-correlates with the shell energy (s* < 0 at every γ): the layered
  placement already overbinds ²⁰⁸Pb by 11 MeV, so adding the shell term double counts. F1
  supplies shell-like binding of its own.
- **P21 fails** as written, only on its third clause: my magic-underbinding metric (magic Z or N
  ≥ 20 against nuclei 2–4 away) reads −0.86 MeV on F1 and −0.003 on radial, the opposite order to
  the prediction. The first two clauses (radial improves, F1 does not) hold.

Reading (post-run): the "twice too large" has two parts. Against the F1 baseline it is mostly
double counting with the layered placement. Against a shell-free baseline a factor about 2
remains; the depth rule (E_F at the production density) is the untested candidate. Whether
production should carry the shell term on a shell-free macroscopic part (the FRDM practice) is an
owner question, not decided here. Conditional on `CrossingStrandBondRangeHypothesis` and the C
premise of `RadialSpinOrbitReductionHypothesis`.

## D14 (2026-12-05): depth rule versus missing deformation, both predictions fail

Preregistered in `computations/probes/shell_coulomb_attribution/PREREGISTRATION.md` (addendum
D14) before the run; probe `depth_and_deformation_probe.py`, witness
`shell-coulomb-attribution-depth-and-deformation.witness.json`. D12a geometry, γ = 1.2 ħω.

| arm | ²⁰⁸Pb δB (MeV) | radial heavy RMS 10.31 → | s* (radial, diagnostic) |
|---|---|---|---|
| V₀ = E_F + S̄ (today) | +10.16 | 10.25 | +0.53 |
| V₀ = E_F (S̄ = 0) | +26.45 | 17.98 | −0.00 |

- **P22 fails, and the scaling argument in the preregistration was wrong.** Depth is not a
  10 % effect: with V₀ = E_F the Fermi level sits near threshold and the N = 126 dip deepens
  from −0.96 to −4.51 ħω. So the depth rule is a sensitive input, but the only physical
  alternative tested makes the excess much worse. A shallower well is excluded as the cure;
  a deeper one has no corpus rule and was not tried.
- **P23 fails.** The excess is not concentrated mid-shell. s* is 0.52 on near-closed nuclei
  (733) and 0.59 on mid-shell nuclei (854). Mid-shell spherical shell energy is positive in
  96 % of cases (mean +5.6 MeV), as the deformation literature says, but the fit does not
  single those nuclei out. Missing deformation is therefore not the main cause (scope a: this
  spherical arm alone).
- **Literature comparison.** ²⁰⁸Pb δB = +10.2 MeV is close to the spherical shell correction
  in the FRDM tables (about 12–13 MeV of extra binding). So the shell term's size at Pb is
  about right; the "twice too large" is a uniform factor across the heavy band, measured
  against a baseline whose smooth part was detrended without the shell term.

Untested next candidate, to be preregistered before any run: re-detrend the baseline with the
shell term included (the macroscopic part refit on residual minus shell energy, as FRDM refits
its liquid drop), which removes the smooth average of the shell energy that the current
comparison double counts. Nothing is wired.

## D15 (2026-12-05): on an FRDM-style refit baseline the shell term fits at coefficient ≈ 1 (P24 holds)

Owner card 2026-12-05 (option A, "Contact-dependent budget + FRDM base"): the shell term sits
on a shell-free macroscopic baseline. Preregistered as addendum D15 before the run; probe
`frdm_refit_probe.py`, witness `shell-coulomb-attribution-frdm-refit.witness.json`. The D1
smooth basis is refit to B_pred + δB − B_AME, as FRDM refits its macroscopic part to
B_exp − E_mic.

| baseline | heavy RMS, D1 → D15a | light RMS | ²⁰⁸Pb residual | joint s* (diagnostic) |
|---|---|---|---|---|
| radial (985bae2e9) | 10.31 → **9.73** | 9.57 → 9.31 | −20.6 → **−6.6** | **0.99** |
| F1 (673c10b84) | 12.68 → 14.45 | 9.37 → 9.25 | +11.1 → +25.1 | −1.44 |

- **The "twice too large" of D12–D14 was the comparison, not the shell term.** Once the smooth
  part is refit with the shell energy in it, the free least-squares coefficient on δB is 0.99,
  so the D12a term at coefficient 1 is what the data want. Nothing was tuned: the range,
  radius, C, depth and γ are as in D12a.
- **F1 still double counts.** The layered F1 placement already carries shell-like structure,
  so on it the term worsens the fit at any refit. This is consistent with D13 and with the
  owner ruling that the shell term belongs on a shell-free baseline.
- **Scope.** The smooth basis is the D1 diagnostic detrend, not a production macroscopic
  formula; a production version needs a derived shell-free macroscopic part (the
  contact-dependent bond budget the binding-scale thread is preregistering). Status:
  Conditional on `CrossingStrandBondRangeHypothesis` and the C premise of
  `RadialSpinOrbitReductionHypothesis`. Nothing is wired.

## D16 (2026-12-05): shell term on the contact-dependent bond budget (P25 fails narrowly, P26 holds)

Preregistered as addendum D16 before the run; probe `budget_baseline_probe.py`, witness
`shell-coulomb-attribution-budget-baseline.witness.json`. Baseline: the binding-scale thread's
contact-dependent budget (PR #11764, d05fbc7c6), 2484 nuclei, D12a shell energy unchanged.

| budget placement | heavy RMS D1 → refit with δB | ²⁰⁸Pb residual | joint s*, all / A ≥ 69 (diagnostic) |
|---|---|---|---|
| radial (shell-free) | 12.46 → **11.58** | −25.8 → −11.8 | **1.37** / 1.58 |
| layered (F1 ordering) | 16.79 → 18.63 | +20.9 → +34.9 | −2.15 / −2.59 |

- **On the shell-free budget the shell term helps** (heavy RMS −0.87 MeV, ²⁰⁸Pb miss halved), and
  the coefficient the data want is 1.37, just outside the preregistered [0.75, 1.3]. So P25
  fails on the window, not on direction: on this baseline the term is if anything slightly too
  small, not twice too large.
- **P26 holds.** The layered placement double counts here as well (s* −2.59 against +1.58 for
  A ≥ 69, where the placements differ). This supports the owner ruling on independent input.
- **Raw comparison is not informative yet.** The budget carries a smooth shortfall (mean signed
  −134 MeV in the heavy band), so the shell term is judged only after the D1 refit; no scale is
  adopted for the budget or the shell term.

Status: Conditional on `CrossingStrandBondRangeHypothesis`, the C premise of
`RadialSpinOrbitReductionHypothesis`, and the budget's classes (`BondShareIsContactCount`, W6).
Nothing is wired.

## D17 (2026-12-05): odd-even staggering from level spacing (P27 fails low, P28 holds)

Preregistered as addendum D17 before the run; probe `oes_level_spacing_probe.py`, witness
`shell-coulomb-attribution-oes-level-spacing.witness.json`. Question from the pairing thread
(PR #11746): is the light band's 0.84 MeV of extra odd-even staggering level spacing?

| band | model ε/2 (MeV) | gap zero (degenerate j) | AME Δ⁽³⁾ even − odd: N / Z / mean |
|---|---|---|---|
| 17–56 | **0.59** | 52 % | 0.90 / 1.57 / **1.24** |
| 57–150 | 0.24 | 67 % | 0.33 / 0.75 / 0.54 |
| 151–300 | 0.13 | 74 % | 0.17 / 0.52 / 0.34 |

- **P28 holds.** The spherical half-gap falls 2.5× from the light to the medium band and the AME
  signature 2.3×, so the light-band excess has the band dependence of a level-spacing effect.
- **P27 fails low.** In A 17–56 the model gives 0.59 MeV against 1.24 (48 %); against the neutron
  signature alone (0.90) it is 66 %. Half the model gaps are zero because N/2 sits inside a
  degenerate spherical j level; a deformed field would split those, which is the expected
  direction of the shortfall. The proton signature is larger than the neutron one in every
  band, which also contains Coulomb and the N = Z (Wigner) cusp; neither is in this arm.
- **Reading (scope a).** Level spacing of the same corpus spectrum that gives the shell term
  supplies about 0.6 MeV of the light-band staggering with nothing fitted, the right size for the
  0.84 MeV the pairing thread could not place (that figure comes from a β⁻ remainder, so the
  comparison is order of magnitude). It supports the pairing thread's conclusion that no larger
  pair bonus is needed. Nothing is wired. Status: Conditional on
  `CrossingStrandBondRangeHypothesis` and the C premise of `RadialSpinOrbitReductionHypothesis`.

## D18 (2026-12-05): quadrupole-deformed well (P29, P30, P31 hold; P32 fails)

Owner card 2026-12-05 ("Yes, start the probe"). Lean first: `QOU/Nuclear/DeformedShellQuadrupole.lean`
(lean-direct, `-DautoImplicit=false -s 65536`, exit 0, no sorry, axioms propext / Classical.choice /
Quot.sound). It proves the Bohr–Wheeler stiffness is positive iff E_C < 2E_s, that a spherical level
of 2k states has k − 1 zero-gap even fillings while a split (axial) level has none, and that under the
named premise `DeformedShellSelectionHypothesis` a shell gain above the stiffness cost forces a
deformed shape. Citations `[bohr-wheeler1939]`, `[nilsson1955]` added. Preregistered as addendum D18
before the run; probe `deformed_well_probe.py`, witness
`shell-coulomb-attribution-deformed-well.witness.json`, issue #11817.

Method. The corpus folded-Yukawa surface is deformed to R'(1 + β Y₂₀) (volume conserved), the same
range λ̄_π/2, C, depth and γ as D12a, diagonalised per Ω in the D12a spherical box basis. Checks
before the run: the first-order surface kernel equals ∂f/∂R to 4e−12, and β = 0 reproduces the D12a
shell energy to 4e−12 MeV at ¹⁶O, ⁴⁰Ca, ²⁰⁸Pb. β* is the shell-energy minimum over a 13-point grid
(the zero-stiffness case of the Lean class): no stiffness is fitted.

| band | model ε/2 spherical (D17) → deformed | zero-gap fraction (D17 → D18) | AME signature |
|---|---|---|---|
| A 17–56 | 0.59 → **0.92** MeV | 0.52 → **0.00** | 1.24 MeV |
| A 57–150 | 0.24 → **0.42** | 0.67 → **0.003** | 0.54 |
| A 151–300 | 0.13 → **0.24** | 0.74 → **0.006** | 0.34 |

- **P30 holds.** Deformation removes the degenerate-j zero gaps, as the Lean lemma says it must.
- **P29 holds, with a caveat.** Light-band ε/2 is 0.92 against the AME 1.24 (−25 %, inside ±40 %), up
  from 0.59. But 52 % of light nuclei sit at the grid edge (β = −0.30 or +0.45): shell energy alone
  over-deforms light nuclei (no stiffness in this arm), so this agreement is partly bought by too much
  deformation. The medium and heavy bands are still short of AME by 22 % and 29 %.
- **P31 holds.** Every doubly magic nucleus in the table (¹⁶O, ⁴⁰Ca, ⁴⁸Ca, ¹³²Sn, ²⁰⁸Pb) selects β* = 0
  with zero gain, and the median β* of the 101 even-even nuclei at 152 ≤ A ≤ 180 is 0.35. The rare-earth
  value is at the top of the literature range [0.15, 0.40], consistent with the missing stiffness.
- **P32 fails.** On the D15a refit baseline the heavy RMS is 10.08 MeV with the deformed shell energy
  against 9.73 spherical, and ²⁰⁸Pb is −11.7 against −6.6 MeV. Selecting the shape by shell energy
  alone costs binding accuracy. The joint s* moves from 0.99 to 1.57 (diagnostic).
- **What this says.** Deformation is what the degenerate-level problem needs, and the shell term picks
  the right sign of behaviour at closed shells and in the rare earths with no new constant. It does
  not yet improve the mass table, because the macroscopic deformation cost is missing: the corpus has no
  derived E_s, E_C (`bw-mass-decomposition-dictionary`). A stiffness would have to be derived, not fitted.
- Scope: spin-orbit is kept spherical (an approximation); level positions float64 diagnostics.
  Status: Conditional on `DeformedShellSelectionHypothesis` (zero-stiffness arm),
  `CrossingStrandBondRangeHypothesis` and the C premise of `RadialSpinOrbitReductionHypothesis`.
  Nothing is wired.

## D19 (2026-12-05): the finite surface makes the N = 50, 82 S2n gaps (P33, P35 hold; P34, P36 fail)

User, 2026-12-05: "explore if shell and surface. Gaps at N = 50 and 82 need a surface term."
Preregistered as addendum D19 before the run; probe `surface_gap_probe.py`, witness
`shell-coulomb-attribution-surface-gap.witness.json`. The observable is the S2n drop
G(N) = 2B(N) − B(N−2) − B(N+2), averaged over even-Z nuclides with A ≥ 40 (2, 6, 9, 11, 6 chains at
N = 20, 28, 50, 82, 126). The shell term is D12a at range λ̄_π/k, k strands (the same range PR 11829
independently selects, k = 2, from the charge surface).

| arm (MeV) | N = 20 | 28 | **50** | **82** | 126 |
|---|---|---|---|---|---|
| AME2020 | 6.38 | 5.11 | **4.49** | **4.47** | 3.63 |
| F1 production, no shell term | 13.21 | 9.91 | −0.76 | −0.28 | 4.26 |
| + shell, k = 1 (1.414 fm) | 18.47 | 8.82 | −1.33 | −0.36 | 4.63 |
| **+ shell, k = 2 (production, 0.707 fm)** | 22.11 | 12.22 | **3.02** | **4.83** | 8.49 |
| + shell, k = 3 (0.471 fm) | 21.16 | 13.99 | 4.66 | 5.78 | 6.84 |
| refit smooth part + shell, k = 2 | 24.48 | 13.67 | 3.80 | 5.28 | 8.78 |

- **The N = 50 and 82 gaps do not need a separate surface energy; the finite strand-pair surface in
  the shell term supplies them.** With no shell term the production model has no gap there (−0.76,
  −0.28). With the corpus range λ̄_π/2 it has 3.02 and 4.83 against 4.49 and 4.47 (−33 % and +8 %), with
  no constant added. P33 holds.
- **It is the surface that does it (P35 holds).** At one strand (range 1.414 fm) the gap stays absent
  (−1.33, −0.36); at three strands (0.471 fm) it is 4.66 and 5.78. So the range, i.e. the surface
  thickness, controls the gap, and k = 2 is also the value the charge-surface test selects (PR 11829).
- **Where it fails (P34, P36).** The shell term makes N = 20, 28 and 126 worse. At N = 20 and 28 the F1
  layered baseline already overshoots (13.2, 9.9 against 6.4, 5.1; D13), and the shell term adds to it
  (the double counting D13 and D15 found). At N = 126 the baseline is already 4.26 and the shell term
  adds another 4.2, giving 8.5 against 3.6. The AME ordering G(50) ≈ G(82) > G(126) is not reproduced,
  because G(126) comes out largest.
- **Scope and caveat.** Chain means over few nuclides (2 to 11 per N); the baseline's own G values
  differ from the table in `tetra-fold-magic-shell.md` (that one reports 0.48, 0.12, −0.34 for a
  different averaging), so compare arms within this table only. The N = 126 overshoot is not explained;
  the deformed-well result (D18) does not touch it, since ²⁰⁸Pb is spherical. Status: Conditional on
  `CrossingStrandBondRangeHypothesis` and the C premise of `RadialSpinOrbitReductionHypothesis`.
  Nothing is wired.
## D20 (2026-12-07): the S2n gaps want the full spin-orbit C, not C/2 (P37, P40 hold; P38, P39 fail)

Leads: N43 (the spin-orbit factor 1/2, a convention with no derivation; 5He favoured C = −(q₀−1)/2) and the D19 overshoot at N = 126.
Preregistered as addendum D20 (commit e8ffc8433, pushed before the run); probe `half_c_gap_probe.py`, witness
`shell-coulomb-attribution-half-c-gap.witness.json`. Exactly the D19 k = 2 arm with the l·s coefficient as the only change.
Literature: Mayer 1949, Haxel–Jensen–Suess 1949, Nilsson (C = −2κ in the corpus `nilssonCentroidLevel` convention); the N = 50, 82, 126
gaps are opened by the intruders g9/2, h11/2, i13/2, so their size follows C.

| arm (MeV) | N = 20 | 28 | **50** | **82** | **126** | Σ\|G − AME\| over 50, 82, 126 |
|---|---|---|---|---|---|---|
| AME2020 | 6.38 | 5.11 | 4.49 | 4.47 | 3.63 | 0 |
| H1 C = −(q₀−1) (= D19 k = 2) | 22.11 | 12.22 | 3.02 | 4.83 | 8.49 | 6.68 |
| H2 C = −(q₀−1)/2 | 22.85 | 10.85 | 1.31 | 2.46 | 7.31 | 8.89 |
| H0 C = 0 (control) | 23.77 | 7.90 | −1.89 | −1.01 | 3.74 | 10.53 |

- **The N = 50 and 82 gaps need the full corpus C.** Halving it shrinks them to 1.31 and 2.46 MeV (P38 fails), and the summed deviation
  grows from 6.68 to 8.89 (P39 fails). With no spin-orbit term the gaps are gone (P40 holds), so these two gaps measure C.
- **N = 126 is the exception.** Halving C moves it toward AME (8.49 → 7.31, P37 holds) but nowhere near 3.63; with C = 0 it is 3.74.
  So the 126 overshoot is a spin-orbit effect specific to the i13/2 intruder in this well, and no single C fits 50, 82 and 126 together.
- **Consequence for N43.** The two comparisons point opposite ways: 5He favours C/2 (2026-12-05), the heavy shell gaps favour C. Together
  with Pieper–Wiringa (the two-body force carries 0.50, 0.38, 0.34, 1.06 of light-nucleus splittings), this says the "1/2" is not a
  universal factor on C. It is a scope-(a) negative for a universal 1/2: the factor cannot be a constant multiplying C everywhere, so a
  derivation of N43 as a convention-free constant is not what the comparisons ask for. What they ask for is an A- or l-dependence of
  the effective spin-orbit strength (light: about half; N = 50, 82: full; N = 126: less than full), which in the literature comes from the
  surface derivative of the mean field (Bohr–Mottelson vol. 1, ch. 2; relativistic mean field, Sulaksono et al. nucl-th/0502014).
- Scope (a). Comparison only, nothing fitted, nothing wired, no measured value in any proof. Conditional on
  `CrossingStrandBondRangeHypothesis` and the premises of `RadialSpinOrbitReductionHypothesis`, as D19.

## D21 (2026-12-07): the Thomas-form spin-orbit on the corpus well does not give the 1/2 and does not fix N = 126 (P41 holds; P42–P45 fail)

Preregistered as addendum D21 (commit 950a04c14, pushed before the run); probe `thomas_profile_probe.py`, witness
`shell-coulomb-attribution-thomas-profile.witness.json`. Literature: the Thomas form V_so ∝ (1/r)V'(r) l·s of a central mean field
(Bohr–Mottelson vol. 1, ch. 2; relativistic mean field, Sulaksono et al. nucl-th/0502014). Normalisation with no new number:
V_so = C·ħω·(l·s)·(1/r)V'/(mω²), which equals the constant-C arm exactly for the oscillator; first-order shifts on the radial eigenvectors.

| | N = 20 | 28 | 50 | 82 | 126 | Σ\|G − AME\| (50, 82, 126) |
|---|---|---|---|---|---|---|
| AME2020 | 6.38 | 5.11 | 4.49 | 4.47 | 3.63 | 0 |
| constant C (D19 k = 2, H1) | 22.11 | 12.22 | 3.02 | 4.83 | 8.49 | 6.68 |
| Thomas form, same C | 22.03 | 12.43 | 3.73 | 5.86 | 9.04 | 7.57 |

Profile ratio ρ = ⟨(1/r)V'⟩/(mω²) of the lowest orbit: 0p at A = 16: **0.78**; 0g at A = 90: 1.07; 0h at A = 132: 1.15; 0i at A = 208: 1.17.

- P41 held (the 50 and 82 gaps stay, 3.73 and 5.86). P42 and P43 failed: N = 126 gets worse (9.04), and the summed deviation grows.
- **P44 failed: the well shape gives 0.78, not about 1/2, for the light p-orbit.** P45 failed: the heavy intruders see a *stronger*
  effective coupling than the oscillator (ρ > 1), rising with l, which is the opposite of what N = 126 needs.
- **Verdict.** The surface-derivative profile of the corpus well is a corpus source for an l- and A-dependent spin-orbit strength, but
  not for the N43 half: it reduces light-nucleus strength only to 0.78 C and strengthens the heavy intruders. With D20 this closes the
  two cheap routes to the half (a universal factor; the Thomas profile). Scope (a), comparison only, nothing wired, no measured value in a
  proof. Conditional on `CrossingStrandBondRangeHypothesis` and the C premise, as D19.

## D22 (2026-12-07): the N = 126 overshoot is in the baseline, not in the shell term (P50–P52 hold; P53 fails at the margin)

Owner card 2026-12-07 01:22Z ("Do all of these"). Preregistered as addendum D22 (commit 43ccfb6c1, pushed before the run); probe
`gap_attribution_probe.py`, witness `shell-coulomb-attribution-gap-attribution.witness.json`. Literature: Strutinsky 1967, Brack et al.
1972 (shell part = total minus a shell-free smooth part). Shell part S_X(N) = G_X(N) − G of the projection of X onto the D1 smooth basis
(comparison-side detrend, as D15).

| (MeV) | N = 20 | 28 | 50 | 82 | 126 |
|---|---|---|---|---|---|
| S_AME (shell part of the data) | 1.79 | 2.28 | 2.97 | 3.58 | 3.05 |
| S_PROD (shell part of the F1 baseline, no shell term) | 11.01 | 8.55 | −1.50 | −0.72 | **3.97** |
| shell term's own contribution G_{PROD+dB} − G_PROD (k = 2, corpus C) | 8.90 | 2.31 | 3.79 | 5.10 | **4.23** |
| ratio shell term / S_AME | 5.0 | 1.0 | 1.28 | 1.43 | **1.39** |

- **P50 holds: the F1 baseline carries a spurious 4.0 MeV gap at N = 126** (and 11.0, 8.5 at N = 20, 28), the layered-placement double
  count found in D13/D15. At N = 50 and 82 it has none (P53 fails only because S_PROD(50) = −1.503 sits 0.003 past the 1.5 bound).
- **P51 and P52 hold: the shell term itself is uniform across 50, 82 and 126**, 1.28–1.43 times the data's shell part. So the D19
  "126 overshoot" (8.49 against 3.63) is about 4.0 MeV of baseline plus a shell term that is 1.4× too large everywhere, not a 126-specific
  failure of the spin-orbit or of the surface. This also explains why D20/D21 could not fix 126 through C.
- **Consequences.** (1) The N = 126 fix belongs to the macroscopic part: the shell term must sit on a shell-free baseline (the open owner
  question of D13 and the contact-budget thread, bean qou-brng), not on F1. (2) The remaining shell-term excess is a uniform factor of about
  1.4 at the heavy closures (down from about 2 in D13), which points at the shell-energy depth rule, not at C. (3) At N = 20 the shell term
  is 5× the data's shell part: the light closures are where the term is wrong.
- Scope (a), comparison only, nothing fitted into the model, nothing wired, no measured value in any proof. Conditional as D19.

## Note 2026-12-05: γγ production forces the two-strand bond

D12 takes `p = 2` from production's port-cap rule. `QOU/Nuclear/BondStrandDecay.lean` (sorry-free;
axioms propext, Classical.choice, Quot.sound) shows the owner's γγ word-selection ruling forces
it independently: every γγ word has even length (`gammaGamma_length_even`), so a nonempty γγ bond
crosses at least two strands, and under `CrossingStrandBondRangeHypothesis` its amplitude is at
most the two-strand one (`gammaGamma_bond_le_two_strand`, `gammaGamma_bond_at_range`). So the
range λ̄_π/2 used in D12 follows from two separate corpus rulings, still Conditional on the range
hypothesis. Literature agrees: one-pion exchange averages out of a closed-shell mean field and
the scalar two-pion part survives (Ericson & Weise, *Pions and Nuclei*, 1988). No number changes.
## D13. Is the D12 shell energy twice too large? No: production already carries shell structure

Preregistered (addendum D13). Probe `redetrend_shell_probe.py`, witness
`shell-coulomb-attribution-redetrend.witness.json`. D12a geometry exactly; the four-term smooth
basis is refitted with the shell energy present.

- **Literature.** Strutinsky shell corrections for ²⁰⁸Pb are about −10 to −14 MeV (Brack et al.
  1972; Möller et al. 1995). D12a gives −10.2 MeV, inside that range. The "twice too large" in D12
  compared it with D1's magic dip, which is not like for like.
- **P20 fails.** Re-detrended heavy RMS 12.68 → 14.45 MeV (light 9.37 → 9.25). Absorbing the smooth
  part (mean δB = −3.0 MeV) is not what goes wrong.
- **P21 fails, and shows why.** Magic-distance bins of the detrended residual on *today's* main
  (mean residual B_pred − B_AME, MeV, at magic distance 0 and ≥ 4):

| | Z, d = 0 | Z, d ≥ 4 | N, d = 0 | N, d ≥ 4 |
|---|---|---|---|---|
| main, no shell term | +1.68 | −2.21 | −1.93 | +0.03 |
| with D12a shell term | +5.80 | −3.05 | +2.69 | −0.84 |

  D1 (#11271, radial placement) found magic nuclei *underbound* by 3.5 MeV (Z) and 6.3 MeV (N).
  On today's main, after the tetrahedral-layer fold with F1 fill (owner rulings 2026-12-04),
  magic-Z nuclei are already **overbound** by 3.9 MeV against their neighbours and magic-N nuclei
  are underbound by only 2.0 MeV; ²⁰⁸Pb sits at +11.1 MeV before any shell term. So the layered
  placement already carries most of the shell binding, and a Strutinsky term on top counts it a
  second time. That is the doubled count, not the size of δE.

Consequence: a shell term can be wired only if it *replaces* the shell structure the layer fold
already induces, not on top of it. The baselines in D9–D12 (12.68 MeV) all include the layer
fold, so their "worse" verdicts are partly this double count. Open: separate the layer fold's
shell energy from its smooth part (e.g. the same Strutinsky average applied to the placement
energy itself), so the two can be compared on one footing. Nothing wired.

Coordinator lead (centre average E_Z, PR #11420): checked structurally, not applicable; the shell
sum counts each (n, l, j, m) state once per species and has no doubled word W†W.

## D14. Removing the double count: radial placement plus the shell term (owner: "fix")

Preregistered (addendum D14). Probe `radial_plus_shell_probe.py`, witness
`shell-coulomb-attribution-radial-plus-shell.witness.json`. Both placements evaluated here with the
production pieces (strong part minus corpus Coulomb); 2,484 measured nuclides with A ≥ 16.

| model | detrended heavy RMS (MeV) | mean abs. error | magic dip Z (MeV) | magic dip N (MeV) |
|---|---|---|---|---|
| production (layer fold, F1) | 12.68 | 30.69 % | +3.90 (overbound) | −1.97 |
| radial placement | 10.31 | 30.03 % | −4.31 | −7.88 |
| **radial + D12a shell term** | **9.73** | 30.31 % | **+0.65** | −2.38 |
| layer fold + shell term (double count) | 14.45 | 30.97 % | +8.86 | +3.53 |

- **P22 holds:** radial + shell has the lowest detrended heavy RMS of the four (9.73 against 12.68).
- **P23 holds:** mean error 30.31 % against production's 30.69 % (radial alone is 30.03 %).
- **P24 fails narrowly:** the Z dip falls from 3.90 to 0.65 MeV, but the N dip is 2.38 against 1.97.
- Reading: the shell term does on the radial placement what the layer fold does by placement,
  and does it better (RMS 9.73 vs 12.68), with magic-Z binding almost exactly right. On top of the
  layer fold it double counts (14.45).

Status: the shell term is Conditional on `CrossingStrandBondRangeHypothesis` (range λ̄_π/2 via
`StrandPairBondRange.pair_range`) and on the C premise of `RadialSpinOrbitReductionHypothesis`.
Method choices, not fitted to this table: Strutinsky width 1.2 ħω and order M = 2 (standard,
Brack et al. 1972), Kruppa continuum subtraction, depth E_F + S̄ from production. Switching
production back to the radial placement reverses the 2026-12-04 layer-fold ruling, so it is put
to the owner on a card. Nothing wired here.

## Wiring (owner card 2026-12-04 19:34Z, "Switch, as a Conditional row")

Production now places nucleons radially (`build_fcc_shell_ordering(layers=False)` is the default
again) and adds the shell term of `computations/nuclear_shell_term.py` to `B_pred_MeV` for A ≥ 16
(column `B_shell_MeV`). The reason is the derivation, not the score: the layer fold builds shell
closures into the placement, so a shell energy on top of it counts the shell twice (D13); radial
placement has none of its own, so the shell enters once (D14).

Changes from the D14 probe: the depth uses the nucleus's own pre-shell binding
(radial strong part minus corpus Coulomb) instead of the mean production B/A at A, so the term
never reads production; ħ²/m uses the predicted proton mass instead of CODATA m_p. Lean:
`QOU.Nuclear.FoldedYukawaShellTerm.ShellTerm` (no instance; `range_pair`, `spinOrbit_eq`,
`deltaB_swap`, `binding_sub_place` proved), `conj:folded-yukawa-shell-term`.

Impact (reported, not the reason): on the 2,542 measured nuclides the production binding mean
error goes 30.37 % → 30.01 %; on the 2,484 with A ≥ 16 the detrended heavy RMS goes
12.68 → 9.76 MeV and the magic-Z dip +3.90 → +0.69 MeV (N dip −1.97 → −2.32 MeV).
δB_shell(²⁰⁸Pb) = 10.16 MeV. Measured with the corpus Coulomb cell c = 1 (PR #11344 not on main).
