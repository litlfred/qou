# Audit: typed constants behind the production nuclear arm, and q₀ windows in Lean

Thread "Audit the production nuclear constants", 2026-12-11. Brief S-A of
`merged-pr-review-2026-12-11/sibling-briefs.md`. Main at `08df7223c5`.
Producer: `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py` (#13354, arm_4),
on the dashboard since #13374 (owner cards 2026-12-10).

## 1. Short answer

- The five constants the review flagged (11/500, 23/20, 27/26, 33/26, a_ref = 150) are **chosen, not
  derived**. None of them is stated in the arm's own conjecture block except D_N = 11/500.
- They are also **almost inert** on the four headline numbers. A preregistered sensitivity run
  (preregistration in §8, written before any run) moved each one across its admissible range.
  The largest moves: β⁻ median 9.57–9.71 %, Q_α median 18.32–18.52 %, binding median unchanged to
  4 digits. Only the 6-emitter WKB spread moves, from 0.906 to 1.044 dex, and only with D_N.
- So the headline numbers do not depend on a fit to these constants. The fidelity problem is
  labelling: the rows call the arm "zero-fit" while it carries selected constants.
- The q₀ decimal window is in **14 Lean files as a theorem hypothesis**. 5 of them are the files
  that the Dec 7 PRs (#13182–#13185) touched: the windowed theorem was taken out of the package but
  kept in Lean "as an evaluation", although the ruling says "no Lean". **7 are new**, from the
  Dec 9 Stage-T2 batch.

## 2. The constants, one by one

| Constant | Where | What it is | Origin | Sensitivity (headline / WKB) |
|---|---|---|---|---|
| D_N = 11/500 (l² coefficient, ω = 1) | producer l.385; Lean `protonPin_spinOrbit_couplings_placement` | one point inside an interval | At C = C_K(q₀) = 0.067107, the zero-false-positive magic chamber ∩ Mayer–Jensen cone allows D ∈ (0.020137, 0.025560). 11/500 sits 34 % across. No reason given for this point. The chamber is defined by the seven magic numbers, which are data. | β⁻ 9.57–9.71 %, Q_α 18.32–18.52 %; WKB 0.906–1.044 dex |
| 23/20 cap on the LN gap ratio | producer l.568 | a clamp | No derivation. The same number appears elsewhere only as the H₃ interval bound 1 < q ≤ 23/20, which is unrelated. The cap binds in 54 of 94 table entries. | Removing it: medians unchanged; β⁻ mean −0.27 keV. Inert. |
| 27/26, 33/26 (p/n level gaps × E_TD) | `p_levels_c1`, `n_levels_c1` (in 7 producers) | chamber witness point C₁ = (400, 26, 10) | `RibbonTwistSpinOrbitShapeAndWindow.lean` proves C₁ and C₂ = (400, 27, 10) both lie in the chamber. Production uses C₁. The two were scored against the alpha half-lives in `bcs_alpha_preformation_probe.py`. C₁ has D/ω = 1/40 and C/ω = 0.065, **not** the arm's own (C_K, 11/500). One arm uses two different Nilsson points. | Headline: none; WKB 1.003 → 0.991 dex with C₂ |
| a_ref_ln = 150 | producer l.418 | reference mass number of the Strutinsky LN table | No derivation | β⁻ 9.62–9.65 %; WKB 0.995–1.028 dex |
| s_bcs = 1/20 at N = 126 (not in the review) | producer l.1225 | special-case factor | No derivation | not tested |

Other choices found while reading, not tested: the hand list of open cores {56, 78, 100, 132, 164, 208}; the
rules gated on Z or N ∈ {50, 82, 126} with exactly two valence nucleons; docstrings that state the rules
were shaped to "preserve ²⁰⁴Hg, ²⁰⁶Pb, ²⁰⁸Pb, ²¹⁰Po, ²¹²Po"; the Strutinsky width γ = ħω. These are the
next layer to audit. The pairing strength G = 3w_tet/√A is already labelled a reading (sibling note in
bean qou-h0v1, #13409).

## 3. q₀ decimal literals in Lean

106 Lean files contain 11099…; 80 only in comments or docstrings. The rest:

**A. The window is a theorem hypothesis (14 files).**
- Ruled on Dec 7, windowed theorem still in Lean "as an evaluation": `Nuclear/FramingSpinOrbitBeltScaleBridge`,
  `Nuclear/LightNucleiV3BondDeficitClosedForm`, `Nuclear/CKMWebPortCapAndModeSum`,
  `Nuclear/KirchhoffTellegenLightBinding` (2 theorems), `Nuclear/ThreeDimTetrahedralVsOneDimChainSaturation`.
- New since the ruling (last touched Dec 9, Stage-T2): `StandardModel/HiggsPlancherelAndSpectralTrace`,
  `EightfoldWay/beta4_hook`, `Transcendental/StandardModel/WeinbergAngleRgRunningReal`,
  `Transcendental/FluidDynamics/EquatorialPolarViscosityRatioReal`,
  `Transcendental/EightfoldWay/CottinghamElasticBornReal`,
  `Transcendental/EightfoldWay/CottinghamInelasticPolarizabilityReal`,
  `Transcendental/Nuclear/HalfTwistDihedralFramingReal`.
- Older: `MassTheory/DeuteronTwoBodyKernel` (1.1099785 ≤ q ≤ 1.1099786).

**B. A theorem evaluated at a decimal q₀ (6 files).** `BraidsAndKnots/WeakVertexJonesMarkovArchimedean`,
`WeakVertexSubstitutionScale`, `WeakVertexT35TraceClosedForm`, `GapA4MuonBranching` (1.109978),
`Confinement/atomic_lp_stability` and `Transcendental/BraidsAndKnots/BarSymmetricBarAntiSymmetricIdentities`.
The last two use **1.10997859555…**, which is not the current proton pin 1.10997858275…
(the handover notes say the 50-digit `q-pinning` value is the muon pin; check before calling it wrong).

**C. q₀ defined as a constant (4 copies).** `BraidsAndKnots/QSubstrate`, `Core/ArchimedeanRealization`,
`LiftingDescent/H3BraneTowerScaffold`, `Confinement/PimsnerPopaGap` (`qPin`).

**Not q₀:** `crates/hecke-engine/witness-16o.lean`, `BraidKnotOctonion/GeneratedGluingHigh` (coefficients that
happen to contain the digits), `MTower/SuqStatesUpstream` (110998 as a crude rational bound).



## 4. Literature

- The Nilsson model writes the single-particle Hamiltonian with a spin–orbit strength κ and an l² strength
  μ (here C and D in units of ħω₀). Nilsson (1955) and Bengtsson–Ragnarsson, NPA 436 (1985) 14, fit κ and
  μ shell by shell to spectroscopy; μ is not derived from a microscopic theory there either. So D_N has no
  prior-art derivation to borrow, only fitted tables, which are not inputs here.
- Lipkin (1960) and Nogami (1964) give the number-projection correction λ₂; neither caps the ratio of
  effective gaps, so the 23/20 cap has no literature source.
- Strutinsky (1967) and Brack et al., RMP 44 (1972) 320, fix the smoothing width near 1.2 ħω and impose a
  plateau condition. A single reference mass number for the table (here 150) is a shortcut, not part of the
  method.

## 5. Owner decisions (2026-12-11)

- 14:24Z, verbatim *"Named choices, no number change"*: the five constants are registered as N50–N54 in
  `intro-named-choices.md` (ratchet admitted on this card), and the four arm_4 dashboard rows name them. No
  number changes.
- 14:24Z, verbatim *"Extend the Dec 7 rule to all"*: groups A and B of §3 follow the Dec 7 pattern (a
  separate PR).
- 14:24Z, Carl in the thread: *"try derive fitted"*, *"make sure tracked"*. Each constant has a derivation
  bean under qou-nt00.

## 6. What would fix it (cards to Carl)

1. **q₀ windows:** extend the Dec 7 pattern to groups A and B: theorems symbolic in q, numbers in an
   "Evaluation at the input q₀" paragraph, windowed Lean moved to fsh-guts. Group C becomes one
   definition. This is a math PR, so it waits for Carl's card.
2. **Nuclear constants:** register D_N, C₁, a_ref, the 23/20 cap and s_bcs as named choices, with the
   spread above. Label the four arm_4 dashboard rows "selected constants (inert on this row)". No number
   changes. The 23/20 cap could be dropped (β⁻ mean −0.27 keV, medians unchanged), but that changes a
   production value.
3. **Derive D_N** (the only constant that moves anything, through WKB): research path for the ΔN = 2
   thread (qou-dn2m), whose bean says to keep arm_4's l² strength.

## 7. Reproduce

The sensitivity script (project file `nuclear-constants-audit-2026-12-11/sens_variant.py`) is the producer with five env-var hooks (`SENS_D`, `SENS_AREF`, `SENS_NOCAP`, `SENS_C2`,
`SENS_OUT`). Copy it into `computations/nuclear/` of a clone and run it there. Needs `mpmath`, `scipy` and `python-flint`.
Each run takes about 40 s. The baseline reproduces the witness exactly.

## 8. Preregistration: arm_4 sensitivity to its typed constants (diagnostic only)

Written 2026-12-11 ~14:30Z, before any run. Thread "Audit the production nuclear constants".

Purpose: measure how much the four arm_4 headline numbers (binding median 2,548; rest-mass median;
β⁻ 1,009 canonical median; Q_α 1,051 median) depend on each typed constant. **No value is selected,
nothing is wired, no production file changes.** Output is a spread table only.

Producer: computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py at main 08df7223c5,
run from a scratch copy with one constant changed per run.

Runs (one-at-a-time, all others at production values):
1. D_N (l² coefficient, ω = 1): 11/500 (baseline); the two ends of the admissible interval at C = C_K(q₀),
   pulled 1 % inside (chamber ∩ Mayer–Jensen cone: D ∈ (0.020137, 0.025560)); and the interval midpoint.
2. LN ratio cap: 23/20 (baseline) vs no cap; also log how many of the 94 even-m table entries hit the cap.
3. a_ref_ln: 150 (baseline), 100, 200.
4. Level ratios: chamber point C_1 = (400,26,10) (27/26, 33/26; baseline) vs C_2 = (400,27,10) (7/6, 77/54).

Report: for each constant, max − min of each headline metric across its runs. A constant is called
"load-bearing" if any headline metric moves by more than 10 % of its baseline value; otherwise "inert".
This threshold is fixed here and will not be changed after seeing results.

## 9. Results (raw)

```
run	binding_2548_median_pct	binding_2548_mean_pct	rest_mass_2548_median_pct	qbeta_1009_canonical_median_pct	qbeta_1009_canonical_mean_abs_keV	qalpha_1051_median_pct	wkb_6_emitter_median_abs_dex	cap_hits
base	0.556064	1.1265	0.00572107	9.63095	597.146	18.4361	1.00348	54/94
d_lo	0.556049	1.12638	0.00572029	9.70696	598.18	18.3168	1.04425	54/94
d_mid	0.555987	1.12654	0.00572151	9.6411	596.702	18.4155	0.979335	52/94
d_hi	0.5561	1.12666	0.00572353	9.56658	595.583	18.515	0.905877	53/94
nocap	0.556064	1.1265	0.00572107	9.63095	596.878	18.4361	1.00348	54/94
aref100	0.556158	1.12664	0.0057239	9.64972	597.005	18.452	1.02822	52/94
aref200	0.556004	1.12639	0.0057187	9.6196	597.221	18.4048	0.994896	55/94
c2	0.556064	1.1265	0.00572107	9.63095	597.146	18.4361	0.99057	54/94
```

## 10. Can D_N = 11/500 be derived? (owner, 2026-12-11 14:24Z: "try derive fitted")

Bean `qou-nk50`. Nothing is wired and no number changes. This section only checks the corpus and
the literature (literature first). It runs no new probe.

**Convention.** The producer's `twice_nilsson_centroid` reads, in units of ħω,
e = N − 2C (l·s) − D (l(l+1) − N(N+3)/2). This is Nilsson's −κ(2 l·s) − κμ(l² − ⟨l²⟩_N) with
**C = κ, D = κμ**. Production uses C = C_K(q₀) = 0.067107, so D_N = 11/500 means
**μ = D/C = 0.3278**. The zero-false-positive chamber at C_K admits μ ∈ (0.3001, 0.3809).

**Provenance.** 11/500 = 0.022 agrees to three decimals with the u_q(3) ⊃ so_q(3) deformation that
Raychev, Roussev, Lo Iudice and Terziev fitted to the Nilsson MHO, τ = 0.021948 (J. Phys. G 24
(1998) 1931, nucl-th/9709034; the value is recorded in
`computations/probes/spin_orbit_from_twist/PREREGISTRATION.md`). It also sits near the MHO
literature value κμ ≈ 0.024 (N ≥ 4). To first order in τ, that oscillator's orbit-orbit
coefficient is D = τ (Test A, `docs/audits/2026-12-04-spin-orbit-strength-from-twist.md`). The
shallow clone does not keep the commit that introduced 11/500, so this link is an inference from
the numbers, not from a commit message. Read this way, N50 is a rounded literature fit: an
empirical input, not a structural choice.

**Earlier attempts in the corpus (all preregistered, all negative):**

| route | gives | μ = D/C (production convention) | result |
|---|---|---|---|
| R-J: one ribbon twist on J = L + S (2026-12-04) | C = τ, D = τ | 1 | fails at every scale |
| u_q(3) oscillator at q₀ + exact Dirac edge (2026-12-05, S2) | μ = 1 + τ + O(τ²) | 1.09 | 2/7 |
| undeformed oscillator + Dirac edge, Reading R-D (2026-12-04 part 2) | D = τ², C = τ(1 + τ) | 0.0945 | 6/7 only at a second, non-corpus unit |
| q-oscillator at q₀: D = τ = ln q₀ | D = 0.1043 | 1.55 at C_K | 4.35× the MHO D |

**One more structural point, checked by deduction (no run).** In the Nilsson form, the
pseudospin doublet (l, j = l + ½) and (l + 2, j = l + 3/2) of one N shell splits by
E₂ − E₁ = κ(2l + 3)(1 − 2μ). Exact pseudospin symmetry is therefore **μ = ½**. Ginocchio
(Phys. Rev. Lett. 78 (1997) 436) gives it a relativistic origin, V_S + V_V ≈ 0. At C_K this
means D = C_K/2 = 0.03355, which is outside the chamber's upper end 0.02556. So exact pseudospin
does not give D_N, and real nuclei sit below it (μ ≈ 0.33–0.42).

**Status.** D_N stays a named choice, and on the reading above it is a literature fit. No
structural route in the corpus lands in μ ∈ (0.300, 0.381). The open route the 2026-12-05
audit names is a second source of l·s strength, separate from the oscillator deformation: a
Clifford/Lichnerowicz action on the categorical Dirac operator. The q-Dirac Weitzenböck identity
(d_q + δ)² = Laplacian + d_q² from the Dirac follow-ups (PR #13449, `prop:q-dirac-weitzenbock`)
is the first corpus piece of it. Any μ that route yields must be fixed before it meets the
chamber. Picking a point inside (0.300, 0.381), such as 1/3, would be selection against the
target. None is proposed.
