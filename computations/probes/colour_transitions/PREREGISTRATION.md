# Preregistration: electronic transition energies and molecular colours (scope a, Conditional only)

Committed before any new probe in this directory runs. Thread: "Derive electronic transitions and molecular colours".

## 0. What already exists (corpus grep, 2026-12-12, main e59b02596)
- `computations/chemistry/organic_toolbox_95dps.py` already computes (a) the carbonyl n→π* wavelength 297.055 nm and (b) a linear-polyene Hückel–Peierls λ_max series N=1..11 (166.5, 244.8, 312.0, 369.1, ... 595.0 nm). Only the n→π* number is in ACCURACY.md (Table 3.3b). **The polyene series is computed but not scored anywhere.**
- Inputs there: E_h(q0), t1 = E_CC(2)/2, t2 = t1(1-h), t_pi = E_pi1/2, JM shifts δ_O = 2h. Reference wavelengths in that script (165, 217, 268, 304, 455 nm) were typed in the script; they are **unverified** and are re-sourced below before anything is scored.
- Lean: `carbonyl_polarization_and_n_pi_star` proves only the qualitative statement (lone pair inside the π–π* gap). The 297.1 nm figure is compute, not Lean.
- Open PRs touching nearby ground: #13582/#13792/#13795 (hydrogen lines), #13846 (q-spiral bond-length rule, spectral transform), #13794 (merged, negative on q-rotor). No PR or issue owns molecular colour.

## 1. Literature first (to be recorded in the audit doc before scoring)
Hückel 1931; Mulliken (valence-state and H2 B-X, Rydberg assignments); Herzberg, *Spectra of Diatomic Molecules* (Te, ωe, re tables); Woodward–Fieser rules (empirical, **not** an input); NIST WebBook diatomic electronic-state sheets (library ingestion). Fieser/Woodward increments are empirical fits and are used only as comparison.

## 2. Arms (each preregistered, each reports even if negative)
- **A. Linear polyene HOMO–LUMO series, N=1..8.** Model: existing alternating Hückel with t1, t2 above. Zero new parameters. Comparison: gas-phase λ_max from sourced literature values.
  - Falsifier: any arm with |Δλ|/λ > 10 % at N ≥ 2, or a relative error that grows monotonically with N (this is the expected failure: constant t1,t2 cannot saturate the red shift).
  - Prediction recorded now: ethylene within ~1 %, error growing to >20 % by N=4 (already visible in the committed witness).
- **B. Carbonyl n→π* across the C=O family** (formaldehyde 290, acetaldehyde, acetone ~279, held out). Model: same δ_O, t_pi, no re-tuning. Falsifier: the family spread of the prediction is 0 while the measured spread is ≥ 10 nm (the model has no substituent input); report as scope-limited negative if so.
- **C. Diatomic electronic bands** (H2 B–X, CO A–X, NO A–X, halogens X–B), energy in E_h units so the length unit enters at most once. Geometry from the q-spiral step rule (PR 13846) only where a length is needed. Held-out: fit nothing to any of these; the 13/13 bond-length set of #13846 is the training-free comparison. Falsifier: ratio of predicted to measured Te outside [0.8,1.25] for more than half the list.
- **D. Hückel π gap for aromatics** (benzene 4.9 eV 1B2u / 6.2 eV, naphthalene, azulene colour): reported as ratios only.

## 3. Hard constraints
- Conditional only; no row is wired to ACCURACY.md without a compiled Lean class naming the hypothesis.
- No measured value enters any Lean statement or proof.
- Fitted inputs: none permitted. Any quantity chosen after seeing a comparison is labelled a fit and reported separately.
- Selection against the target (choosing a molecule, band, or basis because it matches) is a fit. The molecule list above is fixed now.
- New ACCURACY section only; do not touch existing rows.

## 4. Count table (to be filled by the probe, reported in the PR body)
| Arm | molecules | fitted inputs | Conditional class | derived | error |
Filled at run time. Starting state: 1 molecule scored (C=O), 0 fitted identified (unverified), 1 Conditional class (conj:organic-gb-confinement-toolbox-hypothesis).

## 5. Amendment (2026-12-12, before any run): chain-length arm E
Diagnostic from the committed witness (references unverified, typed in the script): ref/pred gap ratio = 0.991, 0.886, 0.859, 0.824, 0.765 at N=1,2,3,4,11. The model gap is too small by a growing factor. Candidate causes, not yet separated: (i) the Peierls floor 2(t1-t2)=2 t1 h sets the N→∞ colour (about 630 nm) with no input from length; (ii) hops beyond nearest neighbour are exactly zero; (iii) correlation/excitonic shifts that single-particle gaps ignore.
- **E1 (floor test):** plot gap(N) minus floor against 1/N. If the residual is the problem, (i) is exonerated; if the floor itself is too small, (i) is the cause.
- **E2 (distance-decaying hops, parameter-free only):** add hops t(d) between sites at braid distance d with decay forced by q0 (candidates: t(d) = t1 q^{-d(d-1)/2}-type q-Gaussian, or a Hahn–Exton/q-Bessel single heat mode, using QBesselHeatTraceSingleMode). Any decay rate chosen after seeing a comparison is a fit and is reported as such. Falsifier: if no q0-forced decay brings N=2,3,4 within 10 % of sourced references, report scope-(a) negative for distance-decay as the sole mechanism (not a structural exclusion).
- Literature caveat: no source maps a knot or braid type to a dispersion family (survey, PR 11065), so E2 is exploratory.

## 6. Sibling coordination (2026-12-12)
- Diatomic thread tests Morse width a = ln q per q-spiral step (same ln q as the quantum-pressure evanescent rate q^-1 per edge, `discrete-quantum-pressure` (d)/(f), Lean `QuantumPressureStability`). Arm C of this file does not run Morse or vibrational constants; it consumes their verdict.
- Exploratory result, uncommitted at time of writing: E2 reading "t(d) = t1 q^-(d-1)" collapses the polyene gap (N=4: 4338 nm vs reference 304). Scope-(a) negative for that reading only. Remaining E2 readings: overlap-squared prefactor, boundary-only long hops.
- #13846 gives a one-sided response (1-qX)^-2 with growing coefficients (p+1) q^p; whether it can supply a forward-only (non-decaying) profile for hops is untested and is NOT assumed here.
- Reading R-C (Compton unit) enters once, in the diatomic length unit; energies here are in E_h.

## 7. Result of E2 readings R1, R2 (run 2026-12-12, float64 diagnostic, `polyene_decay_arm_e2.py`)
Same-sign long hops, errors vs unverified reference at N=1,2,3,4,11: nn-only +0.9/+12.8/+16.4/+21.4/+30.8 %; R1 t(d)=t1 q^-2(d-1): +0.9/+284/+492/+563/+464 %; R2 t(d)=h q^-(d-1) t1: +0.9/+35/+35/+41/+42 %. Same-sign long hops worsen every chain. Opposite-sign hops (sign chosen after seeing this, so a fit if adopted) give erratic non-monotone errors (R1 +2.4, +159, -9.2, +92 %): the gap closes at some N, so no improvement. Verdict: scope-(a) negative for both readings; "boundary-only hops" was not implemented (no preregistered boundary definition). Float64 here: not usable as a precision claim; any adopted result must be redone in mpmath.

## 8. Arm E1' (written before the run): mass-gap chain, no decay rate
Source: diatomic thread (Reeb pressure σσ = h², `ReebPressureBraided.lean`; Kenyon chain T = Δ + m², m² = (q-1)²/q = [2]_q - 2). Model: uniform 2N-site Dirichlet chain, mode j has λ_j = m² + 2 - 2cos(jπ/(2N+1)), excitation energy E_j = t1·sqrt(λ_j) (frequency of the pressure operator), gap = E_{N+1} - E_N. The unit t1 is the same as in the existing model; no new parameter.
Falsifier: |Δλ|/λ > 10 % for any of N=2,3,4 against sourced references, or no saturation (gap → 0 as 1/N). Expected: no saturation, so a negative at large N. Reported either way.
Result (float64 diagnostic): λ = 456, 755, 1054, 1354, 3457 nm at N=1,2,3,4,11 vs 165, 217, 268, 304, 455 (+177, +248, +293, +346, +660 %). No saturation, as expected. Scope-(a) negative for this reading (mass-gap chain with sqrt dispersion, scale t1). Not an exclusion of the pressure operator in other roles.

## 9. Hypothesis H-frame (preregistered, not run): open versus closed diagrams
Corpus: `closed-diagram-frame-coinvariant` (quantum-universes): with the frame coaction δ: X → A⊗X natural for all morphisms and unit coaction on 1, every closure f: X → 1 sees the frame only through η_A, so closed diagrams are frame-coinvariant. Open chains have free ends, so no such statement applies to them.
Prediction (a hypothesis, not a derivation): the chain-length error is carried by the two open ends, so closed π-loops (benzene, 4m+2 annulenes) should show NO growth of error with size, while open polyenes do. Test: Hückel-Peierls gap for rings of 2N sites vs the open chain of the same N, same t1, t2, against sourced references (benzene 1B2u, 1B1u; [10]- and [14]-annulene where gas-phase data exist; the 4m rings excluded: zero gap by the corpus). Falsifier: ring errors grow with N like the chain's, or there are fewer than 3 sourced ring data points (then untestable, not refuted). Link between "closed diagram" and "closed Hückel ring" is an interpretation, not a theorem; the Lean statement concerns the coend coaction only.

## 10. Exact rewrite of arm E2 (2026-12-20, owner card "Rewrite them exact")
`polyene_decay_arm_e2.py` no longer uses float64 or numpy. q is the witness's own `q0Value`, t1 its `gap_kJmol`/2 (both read as exact rationals), h c N_A comes from the exact SI defining constants, and the frontier gap is enclosed by arb's certified eigenvalue balls (radius below 1e-30 relative). Every number in §7 is reproduced to the 0.1 nm shown; the verdicts are unchanged.
