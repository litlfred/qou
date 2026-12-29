# Composite beta-minus Q: where the production error lives, and a species-split pairing test

**Date:** 2026-12-26. **Probe:** [`computations/probes/beta_species_pairing/`](../../computations/probes/beta_species_pairing/)
(preregistration committed before the first run). **Owner card 2026-12-26:** "Pairing test + audit PR".
No measured value enters a formal statement; nothing is wired into ACCURACY.md.

## 1. Literature first

- Proton and neutron pairing gaps differ: Madland and Nix, Nucl. Phys. A476 (1988) 1, take
  Delta_p proportional to Z^(-1/3) and Delta_n to N^(-1/3); Jensen, Hansen and Jonson, Nucl. Phys. A431 (1984)
  393, measure odd-even staggering per species.
- Shell gaps move with N - Z through the tensor monopole: Otsuka et al., PRL 95 (2005) 232502; the oxygen
  dripline needs three-nucleon forces: Otsuka et al., PRL 105 (2010) 032501.
- Corpus: the pairing strength (3/2) w_tet / sqrt(A) is a labelled Reading (owner card 2026-12-11,
  `docs/audits/2026-12-11-derived-pairing-gap.md`); the shape Delta = G Omega / 2 is the theorem
  prop:quasi-spin-pairing-gap.

## 2. Anatomy of the 11.98 % median (production arm, two-mass Q, 1009 transitions)

Per-transition dump of `arm_4_combined_ln_shared_hf_pauli_y1`; reproduces the witness (median 11.98 %,
median |dQ| 528 keV, rms 1.12 MeV). Diagnostic least squares, not a model:

| grouping or regressors | share of variance explained |
|---|---:|
| smooth shapes 1, (D-1)/A, (D-1)/A^(4/3), 1/A, Z/A^(1/3), pairing parity | 0.19 |
| mean per proton number Z (98 groups) | **0.61** |
| mean per neutron number N (153 groups) | 0.23 |
| mean per mass number A (249 groups) | 0.22 |

- Residuals are smooth along isotope chains (correlation 0.73 between (Z, N) and (Z, N+2)).
- Proton shell crossings: daughter Z magic, mean residual -1.31 MeV (62 transitions); parent Z magic
  +1.82 MeV (54). Neutron-shell crossings show no comparable offset (means within +-0.3 MeV).
- Worst transitions: 21-25O -> F, predicted Q 6-7 MeV too high. The shell term sh(Z) + sh(N) has no
  proton-neutron coupling, so it cannot follow shell evolution with N - Z.
- Proton parity: odd-Z parents (A >= 40) mean -0.45 MeV, even-Z +0.08 MeV; neutron parity shows none.

## 3. Species-split pairing test (preregistered)

Production pairing written as s_Z P + s_N P (P = (3/2) w_tet / sqrt(A), w_tet = 3.3931 MeV), replaced on
bulk-phase nuclei by s_Z P_Z + s_N P_N. Both readings equal P at N = Z, no parameter added.

| reading | Q median | Q rms (MeV) | odd-Z minus even-Z mean, A >= 40 (MeV) | binding median (2548) |
|---|---:|---:|---:|---:|
| baseline | 11.98 % | 1.120 | -0.531 | 0.5571 % |
| R1 seniority, P_t = P (2N_t/A)^(2/3) | 13.98 % | 1.194 | -0.791 | 0.5578 % |
| R2 Madland-Nix, P_t = P (A/(2N_t))^(1/3) | 12.05 % | 1.092 | -0.386 | 0.5591 % |

- **R1 fails**, as predicted: the corpus one-shell seniority reading with species degeneracy gives the neutron
  gap larger than the proton gap when N > Z, the wrong sign; it widens the staggering gap by half.
- **R2 fails** the preregistered test (prediction was a pass): it closes 27 % of the staggering gap and lowers
  the rms by 2.4 %, but the binding median rises 0.5571 -> 0.5591 % and the Q median 11.98 -> 12.05 %.
- Scope (a): these two readings, alone, on this arm. Nothing here excludes species-dependent pairing. The
  odd-Z offset that remains (-0.39 MeV under R2) is not a pure parity term: even-Z parents are already at 0.

## 4. What this leaves

1. The largest structured piece is the proton shell crossing (61 % of variance by Z). Next candidate: a
   proton-neutron shell coupling (shell evolution with N - Z), to start as a Lean conjecture class, owner call.
2. Odd-Z offset after R2: about -0.39 MeV, not explained by either reading.
3. Free-neutron Q_beta is owned by the mass thread; slopes of Coulomb and symmetry by the binding thread.

## Addendum: proton-shell lead (2026-12-26)

**What the corpus already holds.** Two routes for the proton-magic signal were already scored:
- **Otsuka tensor monopole.** Otsuka et al., PRL 95 (2005) 232502; RMP 92 (2020) 015002. Scored on two-mass Q_β in `computations/nuclear/c3-otsuka-tensor-monopole-heavy.witness.json` (bean `qou-sgx8`): 12.05 % → 17.28 % with the heavy doublets and 17.82 % with all doublets. Both are worse, and binding worsens 0.557 → 0.92 %.
- **Strutinsky shell term from the model's own levels.** `computations/probes/shell_term_from_levels` (beans `qou-jn4w`, `qou-dn2m`).

Neither is re-run here.

**Where the signal sits.** The underbinding at magic Z is in the light closures. Mean residual over the 1009 transitions:

| Z | 8 | 20 | 28 | 50 | 82 |
|---|---|---|---|---|---|
| daughter Z magic (MeV) | −1.38 | −1.68 | −2.00 | −1.18 | +0.17 |
| parent Z magic (MeV) | +5.41 | +2.87 | +0.84 | −0.05 | +0.16 |

**New test: species oscillator frequency in the shell table.** The preregistration is `computations/probes/beta_species_shell_hw/PREREGISTRATION.md`, written before the run.

The production shell table depends neither on A nor on N − Z. Bohr–Mottelson eq. 2-131 (equal n and p radii) gives ħω_t ∝ (2N_t/A)^(1/3). Two readings:
- **S1:** factor (2N_t/A)^(1/3).
- **S2:** factor (2N_t/A)^(2/3), reading the table as the shell energy of the symmetric nucleus.

| reading | Q median | rms (MeV) | proton-magic mean \|r\| (MeV, 111) | neutron-magic (MeV, 80) | binding median |
|---|---|---|---|---|---|
| production | 11.98 % | 1.120 | 1.626 | 1.200 | 0.5571 % |
| S1 | 12.32 % | 1.129 | 1.684 | 1.204 | 0.5604 % |
| S2 | 12.43 % | 1.141 | 1.747 | 1.215 | 0.5627 % |

Both readings fail all three parts of the pass test, as predicted: in neutron-rich nuclei they weaken the proton shell term, and the data ask for a stronger one at Z = 8–50.

**Scope (a).** This rules out these two scalings of the existing table. It says nothing about a proton shell term that grows with N − Z.

**What is left.** Every species-split route tried so far (two pairing, two shell, the Otsuka tensor) points the wrong way or overshoots. A derived mechanism that strengthens proton closures with N − Z is the open item; none is in the corpus.

## Addendum: the oxygen anomaly (²¹–²⁵O → F)

Preregistration: `computations/probes/beta_light_shell_levels/PREREGISTRATION.md` (commit e74f560047,
pushed before the first run). Probe and witness beside it.

**Where the miss sits.** Production arm_4, B_pred − B_AME. Neutron-rich oxygen is underbound by
−3.0, −4.7, −7.2, −7.4, −7.4 MeV at N = 13–17; fluorine at N = 12–16 is within about ±2 MeV. So the
O → F Q residual (+4.0 to +7.1 MeV, mean +5.71 MeV over N = 12–18) is an oxygen binding deficit, not a
fluorine excess. The model's O → F step is symmetry (+12 to +24 MeV), deformation (F gains 1.7–2.2 MeV,
O ≈ 0), pairing (−3.2 at even N) and Coulomb (−3.3); the shell term contributes 0.0–0.4 MeV.

**Why the shell term was suspect.** The hand shell table gives a flat 0.30 MeV at particle number 8 and
20. The Strutinsky correction of the model's own levels (`shell_term_from_levels`, L1) is
S(8) = 0.295 ħω and S(20) = 0.363 ħω, about 4 MeV at A ≈ 24: ten times the hand value. The full-table
swap to L1 was already scored there and made Q_β worse (11.9 → 14.6 %). A swap restricted to the light
bands had not been scored.

**Test.** For M ≤ 28 of either species, the shell entry becomes S_L1(M)·ħω(A), computed inside a copy
of the producer from its own 30 subshell centroids, in mpmath with closed-form Gaussian–Laguerre
integrals (width 1.2, order 6). The closed form reproduces the earlier float L1 at M = 2, 8, 20, 28
(0.147, 0.295, 0.363, 0.032). The cut at 28 was chosen after seeing the residual; main scores exclude
Z or N in {28, 29}, where the two tables join discontinuously.

| reading (main, excl. 28/29) | Q median | Q rms | proton-magic mean \|r\| | O→F mean r | binding median |
|---|---|---|---|---|---|
| production | 11.750 % | 1.101 MeV | 1.647 MeV (82) | +5.71 MeV | 0.568 % |
| L: light bands from levels | 11.894 % | 0.961 MeV | 1.043 MeV (82) | +2.69 MeV | 0.611 % |

Including 28/29 (1009 transitions, 2548 nuclides): L gives Q median 12.21 %, rms 1.093 MeV, binding
0.611 % against production 11.98 %, 1.120 MeV, 0.557 %.

**Result: fails the preregistered test, as predicted.** P1 held (the O → F residual drops by 3.0 MeV)
and P3 held (binding median worse, 0.568 → 0.611 %); P2 did not (Q median rises 0.14 points, though the
rms falls 13 % and the proton-magic residual falls 37 %). So the model's own light shell gaps carry
about half of the oxygen anomaly and most of the proton-magic Q excess, but at the cost of overbinding
elsewhere and a slightly worse Q median. Scope (a): this one replacement of the light bands, with the
hand table above 28 unchanged. It does not say the hand table's light amplitude is right; the large
rms and magic-residual gains, set against a worse median, suggest the full-size gap is right near the
closures and too large away from them (an amplitude-versus-band-shape question). Not wired.

### Correction to the oxygen addendum above

That addendum said the full-size light gap "is too large away from" the closures, i.e. overbinds there.
That is wrong in sign. Measured per proton number after the run: reading L **lowers** binding at
mid-shell (Z = 5, 6 and Z = 22–28 lose 1–4 MeV, and were already underbound), because the spherical
Strutinsky correction of the model's levels is strongly negative there (−0.41 ħω at M = 12, −0.26 ħω
at M = 25). The PR and issue comments of 2026-12-26 12:4xZ repeat the wrong wording; this note
supersedes them.

## Addendum: light bands at the nucleus's own deformation (reading D)

Owner tap "Try a derived band shape" (coordinator relay, 12:57Z). Preregistration
`computations/probes/beta_light_shell_deformed/PREREGISTRATION.md` (commit 41f9fd871c, pushed before the
run). Literature: Strutinsky 1967; Brack et al., Rev. Mod. Phys. 44 (1972) 320; Nilsson & Ragnarsson
(1995): mid-shell nuclei deform and the correction is taken on the deformed levels. Corpus: the dn2m arc
scored deformed Strutinsky only on bulk-phase nuclides (A ≳ 100) and stage 14's gap cusp only for
M ≥ 28.

**Test.** As L for the spherical entry; the deformed entry (production's hand value × e^(−θ₂²)) becomes
the Strutinsky correction of the producer's own 98 Kramers doublets at first order,
e = e0_unit + β·q_split_unit, at the producer's own `b2_eff`. Same width and order; nothing tuned.

| reading (main, excl. 28/29) | Q median | Q rms | proton-magic mean \|r\| | O→F mean r | binding median |
|---|---|---|---|---|---|
| production | 11.750 % | 1.101 MeV | 1.647 MeV | +5.71 MeV | 0.568 % |
| L: spherical levels | 11.894 % | 0.961 MeV | 1.043 MeV | +2.69 MeV | 0.611 % |
| D: levels at own β | 12.215 % | 1.287 MeV | 1.322 MeV | −1.12 MeV | 0.681 % |

Including 28/29: D gives Q median 12.62 %, rms 1.373 MeV, binding 0.677 %.

**Result: fails, and worse than L.** P1 (binding better than L) failed; P2 (O → F drop ≥ 2 MeV) and P3
(binding worse than production) held. Per proton number, D lowers binding further against L in the
sd shell (Z = 9–13 lose 1–2 MeV more; F now underbound by 2.1 MeV, which is why O → F overshoots to
−1.1 MeV). At the producer's β the first-order deformed correction is more negative than the spherical
one damped by e^(−θ₂²): the deformed sd gaps at 10 and 12 that the literature finds near β ≈ 0.3–0.4 do
not open at these β with diagonal Y₂₀ splittings alone. Two causes are possible and this run does not
separate them: the producer's FCC-cluster β is smaller than the shell-energy minimum, or first-order
splittings without ΔN = 2 mixing misplace the gaps. Scope (a): this one band shape. Nothing wired.

## Addendum: full deformed levels — VOID by its own validity checks; indicative separation only

Coordinator relay 13:14Z ("separate the two causes using the full deformed-level library").
Preregistration `computations/probes/beta_light_shell_full_levels/PREREGISTRATION.md` (commit
db79fbae3c, pushed before the run). Levels: `computations/nuclear/deformed_oscillator_dn2.py`, ΔN = 0, ±2
mixing, γ = 0, β₄ = 0, the producer's own C_K and D_Thomas, N_max 14 (checked against 16), β grid
−0.40…0.60. Spectra binary64, a-posteriori eigenvalue bound 1.6 × 10⁻¹¹ ħω.

**Both preregistered validity checks failed, so the run is void as preregistered.**

- V1 (full at β = 0 against S_L1, limit 10⁻⁶ ħω): max 9.3 × 10⁻⁴ ħω, at M = 28, growing smoothly from
  M = 14. Diagnosed after the run: the reference S_L1 is computed from the producer's own 98 doublets,
  which stop near the eighth oscillator shell, and the order-6 smoothing polynomial still weights the
  missing levels at the 10⁻⁴ level near M = 28. So the deviation is a truncation of the reference used
  by readings L and D (about 0.01 MeV at A ≈ 50), not of the full library.
- V2 (N_max 14 against 16, limit 10⁻⁴ ħω): max 4.9 × 10⁻³ ħω, at β = 0.60; 3.2 × 10⁻⁴ for |β| ≤ 0.5 and
  8.7 × 10⁻⁵ for |β| ≤ 0.45.

The thresholds were set before the run without measuring the library's accuracy on light levels; they
are not changed here. Everything below is **indicative only**. Both deviations are at least 70 times
smaller than the separation signal, but that comparison was not preregistered.

**Indicative separation.** The producer's median β for the sd nuclides is large: 0.48–0.49 at
M = 10–13 and 0.46–0.47 at M = 14–15.

| M | β* (largest −δe_full) | −δe_full at β* | at producer median β | first order at that β | at β = 0 |
|---|---|---|---|---|---|
| 10 | 0.44 | +0.182 ħω | +0.168 ħω (β 0.49) | −0.166 ħω | −0.256 ħω |
| 12 | 0.43 | +0.108 ħω | +0.091 ħω (β 0.48) | −0.251 ħω | −0.406 ħω |
| 24 | 0.30 | +0.212 ħω | +0.181 ħω (β 0.36) | +0.106 ħω | −0.253 ħω |

- C-FO (full − first order at the producer's β, sd Z = 9–13, 75 nuclides): +0.367 ħω, about +5.1 MeV.
  This would support C-FO by a wide margin: the full spectrum does open the sd gaps at the producer's β.
  P1 ("C-FO not supported") failed.
- C-β (gain at β* over the producer's median β, M = 10 and 12): 0.013 and 0.017 ħω, and β* is smaller
  than the producer's β, not larger. This would not support C-β. P2 failed.

So, indicatively: **the producer's β is not too small; first order is the problem.** At β ≈ 0.48 the
first-order splitting is far outside its range of validity.

**Scored reading F (indicative):** full levels at the producer's β for M ≤ 28.

| reading (main, excl. 28/29) | Q median | Q rms | proton-magic mean \|r\| | O→F mean r | binding median |
|---|---|---|---|---|---|
| production | 11.750 % | 1.101 MeV | 1.647 MeV | +5.71 MeV | 0.568 % |
| L: spherical levels | 11.894 % | 0.961 MeV | 1.043 MeV | +2.69 MeV | 0.611 % |
| D: first order at own β | 12.215 % | 1.287 MeV | 1.322 MeV | −1.12 MeV | 0.681 % |
| F: full levels at own β | 12.691 % | 1.251 MeV | 1.552 MeV | +3.74 MeV | 0.616 % |

F fails the pass test (P3 held), with the worst Q median of the four. Correct deformed gaps raise sd
binding, but production's combination `max(sh_sph, sh_d + db_def)` then adds its own deformation gain
`db_def` on top, which a Strutinsky treatment would count as a cost. Scope (a). Nothing wired.

**What a valid rerun needs (not run):** an amendment written before it, with V1 taken against a
spherical reference on the same N ≤ 14 levels, and V2 with N_max 18 against 20 or limited to the β
actually used (|β| ≤ 0.5).

## Addendum: amended full-levels rerun (A1) and reading G, 2026-12-26

Preregistration `computations/probes/beta_light_shell_full_levels/PREREGISTRATION_A1.md` (pushed before the
run, commit 16a0d844d6). Probe `beta_light_shell_full_levels_a1_probe.py`, witness
`beta-light-shell-full-levels-a1.witness.json`. Probe only; nothing wired. Scope (a).

**Validity.** The matched reference levels (all subshells with N ≤ 12, built with the producer's own centroid
and splitting formulas) fixed V1: 7.6·10⁻¹⁴ ħω against a limit of 10⁻⁶ (was 9.3·10⁻⁴). V2 (N_max 20
against 18) is 1.43·10⁻⁴ ħω against a limit of 10⁻⁴, so **the run is void again by its own rule**. The miss
sits at the edge of the grid, β = 0.6; for |β| ≤ 0.5 the difference is 6.5·10⁻⁵ (reported, not a pass
criterion). I have not loosened the limit. Everything below is indicative only.

**Separation (indicative).** Same picture as the first, void run:
- C-FO supported: full levels minus first order, mean over 75 sd-shell nuclides (Z 9–13) at the producer's
  own β, is +0.352 ħω ≈ 4.9 MeV.
- C-β not supported: the full-level optimum β* is 0.43–0.44 for M = 10–13, below the producer's median β of
  0.48–0.49, and the gain from moving there is only 0.013–0.018 ħω.

**Scores (main set, excluding Z or N = 28, 29; 951 transitions, 2476 nuclides).**

| reading | Q median | Q rms | proton-magic mean \|r\| | O→F mean r | binding median |
|---|---|---|---|---|---|
| production | 11.750 % | 1.101 MeV | 1.647 MeV | +5.71 MeV | 0.568 % |
| F: full levels at own β | 12.694 % | 1.251 MeV | 1.551 MeV | +3.74 MeV | 0.616 % |
| G: F without db_def where Z or N ≤ 28 | 12.528 % | 1.275 MeV | 1.649 MeV | +1.46 MeV | 0.631 % |

Both F and G fail the pass test. Predictions: P1 failed (V2), P2 held, P3 held, **P4 failed** (G's binding
median is worse than F's, not better), P5 held.

**Reading.** Dropping production's deformation gain does what the double-counting idea expects for the
oxygen chain (the O→F offset falls from +3.7 to +1.5 MeV, against +5.7 MeV in production), but it makes
light binding worse overall, so the deformation gain is not simply double counted. A plausible reason, not
tested: production's β, from the FCC-cluster inertia, is tuned together with that gain, and the full-level
correction is flat near the producer's β (gain ≤ 0.018 ħω), so neither the shape nor the amplitude of the
light shell term is being fixed by this replacement. The macroscopic-cost variant (subtracting db_def) is
still untested.

## Addendum: reading H, deformation term as a cost, 2026-12-26

Preregistration `computations/probes/beta_light_shell_full_levels/PREREGISTRATION_H.md` (pushed before the
run, commit 317c74a30a). Probe `beta_light_shell_full_levels_h_probe.py`, witness
`beta-light-shell-full-levels-h.witness.json`. Probe only; nothing wired. Scope (a).

Same numerics as A1, so the same validity result: V1 7.6·10⁻¹⁴ ħω passes, V2 1.43·10⁻⁴ ħω misses its
10⁻⁴ limit at β = 0.6, and **this run is void by its own rule**. Indicative scores (main set):

| reading | Q median | Q rms | proton-magic mean \|r\| | O→F mean r | binding median |
|---|---|---|---|---|---|
| production | 11.750 % | 1.101 MeV | 1.647 MeV | +5.71 MeV | 0.568 % |
| H: F with db_def as a cost where Z or N ≤ 28 | 12.636 % | 1.339 MeV | 1.643 MeV | −0.69 MeV | 0.710 % |

H fails the pass test. All three predictions held (H1 V2 misses, H2 fails, H3 binding worse than G's
0.631 %). The oxygen chain overshoots to −0.7 MeV and light binding is the worst of the four readings.

**Close of this line.** Readings L, D, F, G and H all fail. The full deformed levels move the oxygen offset
across the whole range (+5.7 production, +3.7 F, +1.5 G, −0.7 H) by changing only how the deformation term
enters, while the Q median stays at 12.5–12.7 % against production's 11.75 % and light binding gets worse in
every variant. So the shell table alone is not the lever. A further step would need a derived deformation
model (β and its energy together), which is outside this probe-only scope.

## Addendum: reading V, deformation selected by energy minimisation, 2026-12-26

Owner chose "Probe a derived deformation". Preregistration `PREREGISTRATION_V.md` (pushed before the run,
commit a7d3648245); probe `beta_light_shell_full_levels_v_probe.py`; witness
`beta-light-shell-full-levels-v.witness.json`. Probe only; nothing wired. Scope (a).

V realises the corpus class `QOU.Nuclear.DeformedShellQuadrupole.DeformedShellSelectionHypothesis`: for
every nuclide with both Z and N in 1…28, β* maximises [S_Z(β) + S_N(β)]·ħω(A) − (Y₂₀/2)·C₂·β² over the grid,
with the full deformed-level shell correction and the producer's own liquid-drop stiffness. No fitted input.
Axial β₂ only. Production's β (FCC-cluster inertia) is not used for these nuclides.

**Validity: void again.** V1 6.9·10⁻¹⁴ ħω passes. V2, now N_max 22 against 20, is 1.08·10⁻⁴ ħω against
10⁻⁴: still a miss, at β = 0.6, though shrinking (1.43·10⁻⁴ at 20 vs 18). For |β| ≤ 0.5 it is 2.6·10⁻⁵.
5 % of V nuclides put β* on a grid edge (report only). Scores below are indicative.

| reading | Q median | Q rms | proton-magic mean \|r\| | O→F mean r | binding median |
|---|---|---|---|---|---|
| production | 11.750 % | 1.101 MeV | 1.647 MeV | +5.71 MeV | 0.568 % |
| F | 12.694 % | 1.251 MeV | 1.551 MeV | +3.74 MeV | 0.616 % |
| G | 12.528 % | 1.275 MeV | 1.649 MeV | +1.46 MeV | 0.631 % |
| H | 12.636 % | 1.339 MeV | 1.643 MeV | −0.69 MeV | 0.710 % |
| **V: β by energy minimum** | 12.462 % | 1.181 MeV | 1.615 MeV | +1.27 MeV | 0.623 % |

V fails the pass test (Q median and binding median worse than production; proton-magic better).
Predictions: V1 failed (V2 miss), V2' held, V3 held, V4 held.

**Selected shapes.** Median β* is 0.41 for M = 10–13 against the producer's 0.47–0.49, 0.52 at M = 16, 0 at
M = 20, 0.26 at M = 24; at M = 8 it is 0.17 against 0.09. So the derived selection gives a sensible
spherical shape at the N or Z = 20 closure and smaller sd-shell deformation than the cluster inertia.

**Reading.** V is the best of the full-level readings on every Q measure (median 12.46 %, rms 1.18 MeV)
and roughly halves the oxygen offset left by F, with no tuned constant. It is still worse than production on
Q median and light binding. Production's light-nucleus binding is therefore better than its parts: its
cluster-inertia β, Gaussian shell damping and deformation gain together outperform the derived shell
energy. What remains missing from V is not tested here (candidates: β₄ and γ, the zero-point and rotational
energy of a deformed light nucleus, and pairing at deformation).

## Addendum: reading W, β₂ and β₄ selected together, 2026-12-27

Preregistration `PREREGISTRATION_W.md` (pushed before the run, commit 33c0e79bed), with validity amendment A2
(convergence checked at the selected grid points and their neighbours). Probe
`beta_light_shell_full_levels_w_probe.py`, witness `beta-light-shell-full-levels-w.witness.json`. Probe
only; nothing wired. Scope (a).

**Void, and clearly so this time.** V1 passes (6.9·10⁻¹⁴ ħω). V2(A2) is 2.85·10⁻² ħω against 10⁻⁴: the
selection reaches the corner β₂ ≈ 0.6, β₄ = 0.12, where the oscillator basis at N_max 20–22 is far from
converged (2.85·10⁻² at (0.60, 0.12), 8.3·10⁻³ at (0.58, 0.12); at |β₄| ≤ 0.06 the largest miss is
1.2·10⁻³). 26 % of W nuclides select a grid edge, mostly β₄ = ±0.12. So the β₄ minimum is not resolved by
this basis and grid, and the scores below cannot be read as a result about β₄.

| reading | Q median | Q rms | proton-magic mean \|r\| | O→F mean r | binding median |
|---|---|---|---|---|---|
| production | 11.750 % | 1.101 MeV | 1.647 MeV | +5.71 MeV | 0.568 % |
| V: β₂ by energy minimum | 12.462 % | 1.181 MeV | 1.615 MeV | +1.27 MeV | 0.623 % |
| W: β₂ and β₄ (void) | 12.462 % | 1.219 MeV | 1.653 MeV | +1.34 MeV | 0.624 % |

Predictions: W1 failed (V2(A2)), W2 held (W fails the pass test), W3 failed (Q median not below V's; equal to
four digits). Median selected shapes: β₂ 0.34 / β₄ 0.12 at M = 10, 0.42 / 0 at M = 12, 0.52 / −0.03 at
M = 16, 0.06 / 0 at M = 20.

**Reading.** Indicatively β₄ changes nothing on Q (median identical to V) and slightly worsens rms, and the
nuclides it moves are those whose minimum runs into the unconverged large-deformation corner. Resolving β₄
properly needs a larger oscillator basis (N_max ≳ 26) and a wider β₄ grid, a multi-hour build; given that
β₄ does not move the Q median at all here, I do not recommend it. This closes the derived-deformation line
at reading V.

## Addendum: all nine probes re-run on the current pairing solver, 2026-12-28

`main` replaced the Lipkin–Nogami pairing solver (#19636), which the production baseline uses, after the
runs above. The nine probes were re-run on the merged tree with the scripts unchanged. The tables above keep
the original numbers; the witnesses hold the re-run. **No preregistered verdict changes.**

- Production, all 1009 nuclides: Q median 11.983 % → 11.966 %, rms 1.120 → 1.119 MeV.
- Largest move in a Q median: reading F on all nuclides, 13.155 % → 13.208 %.
- Largest move in the O→F residual: reading F, +3.74 → +3.70 MeV. Reading D moves from −1.12 to −1.14 MeV
  and reading H from −0.69 to −0.73 MeV.
- Binding medians move by at most 0.001 percentage points, and proton-magic residuals by at most 0.003 MeV.
- Reading V: Q median on all nuclides 12.720 % → 12.721 %. Reading W is still void on its own validity check.
