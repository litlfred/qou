# Per-PR review of the 2026-12-24 to 12-26 "Wave" bridges

Owner card, 2026-12-30 (relayed by the coordinator): *"A Per-PR review (Recommended)"*, "About a dozen PRs, one session, report only." A second relayed ruling the same day: *"imported formulas need to be tracked and derived."*

**Report only. No label, witness, Lean file or content is changed.**

## Scope

- Merged PRs: #19314, #19323, #19698, #19699, #19700, #19702, #19703, #19704, #19705, #19706, #19707, #19708, #19709, #19710, #19711, #19722. #19713 was closed without merging; its four bridges merged through #19705, #19706, #19708, #19709.
- The other numbers in #19698 to #19722 are unrelated (KG backfills, Lean restatements on `Module.End`, one Tait-cap block).
- #19702 and #19707 are consolidations: they re-land bridges that also merged one by one.
- Unit of review: a **bridge**, one Lean file plus one producer script and its witness. There are **26**.

## Method and limits

- Each bridge was read in full, Lean and producer, by a reviewer agent (five agents). Files were read as they stand on main today; most were reworked after merge. Four Lean files have moved to the MathlibContrib package and are import shims here; that package is not on disk, so those four were read from their last in-repo revisions.
- **Nothing was compiled or run.** "No sorry" means the token does not occur; `#print axioms` was not run.
- Eight findings were re-checked by hand against main (section 4). The rest are the reviewers' readings, with line numbers, in section 6.
- Upstream producers that feed these bridges were not audited.

## 1. Result

1. **None of the 26 bridges is cited by the scorecard or the paper today.** No row of `ACCURACY.md`, no line of `scripts/generate-accuracy-scorecard.py` and no folio block names any of their witnesses or Lean modules. So this wave adds no scorecard label and no fit to a published number. One leak: `computations/probes/neutrino_scale_running/probe.py` reads the best-scoring F6 seesaw arm as "the predictions chapter" arm.
2. **The Lean is sound and small.** No `sorry`, `axiom` or `native_decide` in any file. Every file follows one template: elementary algebra and order facts on free variables of a commutative ring, then a premise structure, then a "conditional closure" that unpacks the premise.
3. **In every bridge the physical statement of the PR title is a premise field or is not stated at all.** No premise has an instance in the physical regime; where one exists it is a toy witness the file itself calls non-physical. The titles' "Koide Q = 2/3", "c_T = 1", "η/s = 1/4π", "c_s² < 1", "θ̄ = 0", "k_R = 14" are hypotheses.
4. **Producers:** 8 SELECTED-INGREDIENT, 7 EMPIRICAL-INPUT, 4 CLEAN, 4 UNEXPLAINED-LITERALS, 2 LITERATURE-IMPORTS, 1 CIRCULAR.
5. "Zero-fit" and `selected = "none"` are literally true of the asserted code path in many producers only because no assertion reads a measured value. "Verified" means identities and engine cross-checks pass, not that a prediction was tested.
6. **Where numbers are produced they often miss, and several misses are not reported:** α_s(M_Z) 6 to 7σ high; proton-radius arms from −4.9σ to +141σ; M_n − M_p with the wrong sign; m_b −7.4σ and +35 % in the two down-sector bridges; strict Option A m_ν3 off by three to four orders of magnitude; the universal g−2 core about 38σ from the measured a_e.

Real mathematics found: the F11 leptoquark no-go; the q-integer induction in the black-hole file; the two-doublet boundedness theorem in the EW-vacuum file; the Georgi–Jarlskog Koide sign in the heavy-quark file; monotonicity and root-bracket results in N70; 2×2 texture inequalities in the Option-A down-sector file.

## 2. Verdict per bridge

| PR | bridge (Lean module) | title statement that is assumed, not proved | producer | note |
|---|---|---|---|---|
| #19314 | F11BraidedRMatrixLegSwapBridge | that the conjugate vertex uses the braided fixed-leg basis (premise field) | CLEAN | only input is q0; the leptoquark no-go is a real result |
| #19314 | F4SpectralActionPlancherelQuartic | λ = [3]²/72 and the h²/(6π) shift (file says open) | EMPIRICAL-INPUT (upstream) | couplings at m_t from an interpolation fitted to measured SM inputs; one m_H column rescaled by the model's own m_H |
| #19314 | F7AlphaBringSelbergNormalizationBridge | tree form q[9][10], the 2/(3π) zero mode, the cubic for 1/α: not stated even as hypotheses | SELECTED-INGREDIENT | index triple (1,9,10) and four correction terms chosen; the 605-candidate census ranks by distance from the chosen value |
| #19314 | MuonQedEwAndFigureEightFramingBridge | "exhaustively ruled out", "forced into the saddle sector" | EMPIRICAL-INPUT (disclosed) | measured α, lepton masses, G_F, M_W, M_Z, m_H; honest size audit |
| #19314 | N28LinearizedGravitonDispersionAndCtBridge (moved to MathlibContrib) | c_T = 1, the (a/λ)² suppression law | EMPIRICAL-INPUT | CODATA Planck length and Planck-2018 Hubble radius in model equations; three assertions pass/fail against GW170817 |
| #19314 | N5KoideS3CirculantAndRadiativeStabilityBridge | Koide Q = 2/3 (premise field `hequipart`) | CIRCULAR | m_τ built from the Koide equation, then Koide identities asserted on it; a hard-coded pass for a Theorem 5 that is not in the Lean |
| #19314 | DownSectorLRRunningAndGJBridge | Georgi–Jarlskog relation, every beta coefficient | SELECTED-INGREDIENT | carries k_R = 14 (recorded as a fit) and the (3/4, 12/5)·m_τ thresholds; result is negative (m_b −7.4σ at the best rung) |
| #19314 | QTowerSDualityAndSaddleAmplitude (moved to MathlibContrib) | the obstruction itself; "c = 1 forced" | CLEAN | negative result; one disclosed candidate menu |
| #19323 | N18N32KmsModularPositivityBridge (moved to MathlibContrib) | q > 1 and the Haar values; no SU_q(2), Haar state or KMS object in the Lean | CLEAN | nothing is predicted |
| #19323 | DownSectorOptionAThresholdAndCkmTextureBridge (moved to MathlibContrib) | Clebsch < 1 and a skew texture | UNEXPLAINED-LITERALS | bare −12, thresholds, exponent 14, Koide for m_τ; honest negative (m_b +35 %) |
| #19323 | F6OptionASeesawAndYukawaUnificationBridge | seesaw, splitting and leptogenesis relations | EMPIRICAL-INPUT | v, PDG m_t/m_b/m_τ/α_s and measured couplings at m_t drive the outputs; the +11 % arm of four is labelled viable and is read by `computations/probes/neutrino_scale_running/probe.py` |
| #19323 | N70BringTowerCeilingAndMajoranaParityBridge | "maximal even pole-safe rung", i.e. k_R = 14 | UNEXPLAINED-LITERALS | the k = 15 ceiling rests on q0 sitting 0.88 ppm below a root |
| #19698, #19702 | F5N34N64WeinbergVolumeBulkBridge | 30τ = [2]_q² (the file's own No-Go C shows it is not forced) | SELECTED-INGREDIENT (weak) | the adopted scale law is the best of three candidates differenced against PDG |
| #19702 | F18FcncMesonMixingAndLfvSuppressionBridge | GIM and MFV; "proton stability" is `(-3 : ℤ) ≠ 0` | EMPIRICAL-INPUT | rounded PDG/lattice B-meson numbers, v/M_Z = 27/10, α = 1/137 in benchmark outputs; assertions are tautologies |
| #19702 | StrongCpBarInvolutionAndAlphaSBridge | θ̄ = 0 (premise fields); α_s(M_Z) has no Lean statement | SELECTED-INGREDIENT | Z scale is q0^44 ("~ 97.42", measured M_Z/m_p is 97.19); α_s comes out 6–7σ high and the miss is not reported |
| #19699, #19707 | ChargedLeptonTriadKoideAndTauBridge | Koide Q = 2/3 (premise field `hkoide`) | EMPIRICAL-INPUT, near circular | q from the measured m_μ/m_e feeds the model block; Q chosen by PDG m_τ over ten model candidates |
| #19700, #19707 | N43N47WignerCuspDeformationAndUnbindingBridge | the inequality that makes A = 5 unbound | SELECTED-INGREDIENT | six arms scored on AME2020; the best (0.235 %) is the #19707 title and is worst on Q_β (23.8 %) |
| #19703, #19707 | N43N47F26DenseMatterRmfAndNeutronStarBridge | causality c_s² < 1, saturation, K_0, L | LITERATURE-IMPORTS | couplings solved to hit the saturation point; K_0 from 229 to 573 MeV across arms |
| #19704, #19707 | ProtonRadiusAndBaryonOctetDecupletBridge | neutron-radius and vector-meson terms; r_p has no Lean statement | SELECTED-INGREDIENT | bag + pion cloud gives 0.61–0.64 fm; a vector-meson term is added to reach 0.84; 12 sub-arms, verdict band omits two |
| #19705 | F4ElectroweakPrecisionAndTrilinearBridge | δ₁ = h²/(6π) and m_H/v = [3]_q/6; the Veltman conclusion is a premise field | UNEXPLAINED-LITERALS | Δr computed upstream at a different model M_Z |
| #19706 | HeavyQuarkTriadAndYukawaThresholdBridge | Georgi–Jarlskog relations, the hierarchy, every mass | SELECTED-INGREDIENT | best arms read by hard-coded key with `selected: "none"`; top at one loop (−0.19σ), two loops is +19σ |
| #19708 | F27N28EpochFreeJwstDesiBbnBridge | premise is positivity only | SELECTED-INGREDIENT | assertions pin α `form_c`, the best-scoring arm; inherits the fitted 12; main output is negative (varying-q reading of DESI excluded by clocks) |
| #19709 | ElectroweakVacuumStabilityAndH2PortalBridge | stability, β_λ < 0, the H_2 mass | EMPIRICAL-INPUT | RGE run with rounded measured y_t, g_3, g_2, g_1 and illustrative portal couplings |
| #19710 | NeutrinoMassScaleZeroNuBetaBetaAndLeptogenesisBridge | Davidson–Ibarra, sphaleron factor; no absolute scale computed | UNEXPLAINED-LITERALS | the most honest of the set; no measured input |
| #19711 | LeptonAnomalousMagneticMomentBridge | every value of a_e, a_μ, a_τ; a_μ and a_τ are never computed | LITERATURE-IMPORTS | the 0.215σ headline is an α difference against CODATA; universal core is ~38σ from measured a_e |
| #19722 | N28F26BlackHoleThermoKssAndAreaSpectrumBridge | η/s = 1/4π, Hawking T, S = A/4G | CLEAN | predicts nothing |

## 3. Against the owner's rules

- **"Only reduce fittings, do not add" (2026-12-01).** Nothing here reaches the scorecard, so no fitting was added to a published number. Inside the producers, eight bridges select an arm, exponent or correction by score, seven put a measured value in a model equation, and one is circular. If any of these is wired later it should enter as Selected, not Conditional.
- **Already-recorded fits reused.** k_R = 14 (fit audit of 2026-12-25) is carried by the down-sector, N70, F5 and heavy-quark bridges. The (3/4, 12/5)·m_τ thresholds are still used in two producers. The fitted 12 of the proton pin is inherited by the JWST/DESI/BBN bridge.
- **"Imported formulas need to be tracked and derived" (2026-12-30).** Section 5 lists every imported formula and literature input the reviewers recorded, by bridge, for the audit session's ledger (#21758).
- **Titles.** The PR titles state physical results as established ("non-circular", "verified", "Koide Q = 2/3", "0.235 % nuclear binding"). The Lean docstrings are mostly accurate about what is open; the titles and several producer headers are not.

## 4. Findings re-checked by hand on main

| finding | where | confirmed |
|---|---|---|
| Koide relation is a premise field | `ChargedLeptonTriadKoideAndTauBridge.lean:682` (`hkoide`) | yes |
| Koide equipartition is a premise field | `N5KoideS3CirculantAndRadiativeStabilityBridge.lean:653` (`hequipart`) | yes |
| m_τ built from the Koide relation | `n5_koide_s3_circulant_and_radiative_stability_probe.py:457` | yes |
| hard-coded pass for "Theorem 5" | same file, `:367` (`defects[...] = 0`) | yes |
| measured couplings in the RGE | `ew_vacuum_stability_h2_portal_probe.py:329-335` | yes; the code comment now says "rounded from measurement, NOT derived from q_0" |
| best arms read by key | `heavy_quark_triad_yukawa_threshold_probe.py:233-240` | yes |
| Z scale is q0^44 | `strong_cp_bar_involution_and_alphas_probe.py:542-545` | yes |
| PDG m_t, m_b and bare 10^16.0254, 10^11.0142 | `f6_optiona_seesaw_and_yukawa_unification_probe.py:589-592, 627-628` | yes |
| F6 arm read as the predictions-chapter arm | `computations/probes/neutrino_scale_running/probe.py:106-109` | yes |

## 5. Imported formulas and literature inputs, as recorded by the reviewers

Extracted from the reviewer reports by keyword; one line per mention, under its bridge. This is input for the single ledger, not a second list. Model versus measured inputs are given in the full findings in section 6.


**QOU.StandardModel.F11BraidedRMatrixLegSwapBridge  (#19314)**

- Claim: the ribbon category `Rep(U_q(gl_5))` supplies a canonical unitary leg-swap `Ǔ₃₁ : C → Cop` whose pullback sends the Georgi–Jarlskog coupling `g ↦ ḡ`, with monodromy ratio `q⁸ = g/ḡ`, "reducing Premise B strictly to the physical-contraction leg-order axiom" (Lean l.19–22, 61–63; producer l.36–38).
- literature constant / 574 / classical GJ factor 9, comparison only / `gj_classical_sq = mp.mpf(9)` /

**QOU.StandardModel.F4SpectralActionPlancherelQuartic  (#19314)**

- EMPIRICAL-INPUT / 262–263 / all five couplings at `μ = m_t` come from an upstream witness whose producer uses the Buttazzo et al. (2013) interpolation; its central values are the measured-SM couplings / `y0_mt_a = [arb(s) for s in w_stab[...]["arm_upward_as_0_11795"]["y0_mt"]]` /
- CIRCULAR (source) / upstream 143, 205–206 / that `λ(m_t)` is itself Buttazzo's `0.12604 + 0.00206·(m_H − 125.15)` evaluated at QOU's `m_H = 125.193`, so the quantity "predicted" (m_H) is an input to the column / `lam = arb("0.12604") + arb("0.00206") * dmH - arb("0.00004") * dmt` /
- LITERATURE-IMPORT / 60–63 / two-loop SM beta functions (Machacek–Vaughn) imported; derived, not fitted / `from f4_f1_higgs_quartic_effective_action_probe import (rk4_integrate_arb, …)` /
- Confidence: high on Lean and on the Buttazzo provenance (read directly). Not determined: how the upstream `m_t = 172.5135…` (85-dps string padded with zeros), `α_s = 0.11795`, `M_R`, `M_U`, `M_4C` and `m_D` were produced; I did not audit those producers.

**QOU.MassTheory.MuonQedEwAndFigureEightFramingBridge  (#19314)**

- `bgss_equal_mass_and_massless_cleared` (l.309): (d) four `ring` identities such as `(71 + 8π²) − (143 − 16π²) = 24(π² − 3)` with `pi2` free. Proves nothing about the BGSS function.
- LITERATURE-IMPORT / 257–288 / BGSS (2007) Eq. 15 two-loop function; analytic, not fitted / `num = (arb(48) * (x ** 4) * (lx ** 2) + …) ; return num / arb(96)` /
- LITERATURE-IMPORT (numeric) / 468, 471 / three-loop coefficients quoted to 3–4 digits / `-(arb("0.842") + arb("-1.958") + arb("-0.067"))`; `arb("4.333") + arb("0.501") - arb("3.403") * x_emu_a.log()` /
- Confidence: high. Not determined: whether the three-loop BGSS coefficients are transcribed correctly, and whether the two HOMFLY specialisations at l.265–270 are the standard ones.

**QOU.StandardModel.DownSectorOptionAThresholdAndCkmTextureBridge  (PR 19323)**

- imported phenomenology / 512–518 / Koide relation used to produce m_τ in the model path / `def _koide_tau(mmu_val)` /
- literature / 432–470, 658–751 / 4-loop QCD β, 3-loop mass anomalous dimension, 2-loop SM RGEs: computed perturbative coefficients, not fits / — /

**QOU.StandardModel.F6OptionASeesawAndYukawaUnificationBridge  (PR 19323)**

- `f6_f3_neutrino_splitting_and_leptogenesis_cancellation` (l.208): (a) rearrangement of five hypotheses (seesaw, Davidson–Ibarra, `371063·etaB = 3612·eps`). The neutrino ratio `[2]²·rInv = 16 h²` is hypothesis `hF3`.
- measured in model / 610–619 / Full SM MS-bar state at m_t (Buttazzo et al.), including measured y_t, y_b, y_τ, λ. It is run up to give `gU_k` (l.660–671), and `y_t(M_U) = cfac * gU_k` (l.674) is the boundary of every "prediction". / `st_mt_ref = [from_str("0.35830"), from_str("0.64779"), from_str("1.1666"), from_str("0.93690"), …]` /

**QOU.StandardModel.N70BringTowerCeilingAndMajoranaParityBridge  (PR 19323)**

- `n70_nuclear_magic_chamber_and_calibration_stability_separation` (l.353): (b). Sign of D_k at seven rational points, by `norm_num` on integers up to (10⁶)¹⁷ — about 100 digits; this is kernel arithmetic, not `decide`. The brackets 1.11493/1.11494, 1.109979/1.109980, 1.10550/1.10551 are brackets of algebraic roots (mathematics). The point 1.11793 is the upper edge of the "7/7 nuclear magic chamber (1.10417, 1.11793)" 
- imported interval / 308–309 / magic-chamber edges as bare decimals; used in asserted `chamber_ok` (l.321–326) / `chamber_lo = mp.mpf("1.10417")`, `chamber_hi = mp.mpf("1.11793")` /
- **Confidence:** high on this file; medium on the capstone because two lemmas it uses (`f2_n70_even_rung_ceiling_k4c_le_7`, `qou_qk25_sweedler_rung_parity_vs_gauge_order_contradiction`) live in the two imported files I did not read.

**QOU.StandardModel.F4ElectroweakPrecisionAndTrilinearBridge  (PRs 19705; 19713 closed unmerged)**

- **Not proved but claimed:** The title's lead item, δ₁ = h₀²/(6π), is the premise field `f4_one_loop_delta1`. The Higgs mass ratio m_H/v = [3]_q/6 is the premise field `f4_tree_casimir_ratio`. No loop integral appears. Sirlin's relation, the Peskin–Takeuchi map, the Veltman term and the Higgs logarithms are hypotheses. m_W, Γ_Z, S, T, U have no value in Lean. Docstring Part IV (l.770–776) states this split correctly.
- literature / 424, 429–433 / Veltman, Higgs-log S/T, −11αL_H: standard one-loop results, computed not fitted / `drho_top_1l = arb(3) * (m_t_pole ** 2) / (arb(16) * (pi_a ** 2) * (v_weak ** 2))` /

**QOU.Nuclear.N43N47WignerCuspDeformationAndUnbindingBridge  (PRs 19700, 19707)**

- imported phenomenology / 564 / Casten N_pN_n scheme (an empirical systematics, 1985) with coefficient set to `b_like` / `b_like_a * casten_p_arb(z, n)` /
- imported phenomenology / 329–332, 388–389 / Walecka QHD-I saturation, Hermite–Strutinsky shell correction, Nilsson-type deformed tables from `base_rmf` (not read) / `base_rmf._solve_walecka_qhd1_95dps(m_n_avg, kf_mev, a_vol_inf)` /
- bare constant / 566–567 / pairing term of the textbook ±δ/√A form with strength 3·w_tet / `pair_e = half_a * flint.arb(p_sgn) * (three_a * w_tet_a) * inv_sq` /
- **Confidence:** high on Lean and on this file. Could not determine: what `canted_isovector_rmf_2548_binding_collapse_probe.py` does internally (Walecka couplings, shell tables, `alpha_em_hbar_c_mev_fm`, proton/neutron masses); whether the magic numbers are derived by another N43 probe and merely restated here.

**QOU.StandardModel.StrongCpBarInvolutionAndAlphaSBridge  (PR 19702)**

- literature import / P560–577 / standard 2-loop MS-bar Λ-expansion, n_f = 5 fixed all the way down to Λ / `# Standard MS-bar 2-loop asymptotic expansion` /

**QOU.StandardModel.NeutrinoMassScaleZeroNuBetaBetaAndLeptogenesisBridge  (PR 19710)**

- Leptogenesis (M_R, Davidson–Ibarra ε_1, η_B) Bridge" (L13); PR title "k_R=14 thermal
- T2 `neutrino_mass_ordering_dichotomy_and_sigma_floors` (L230): (a) textbook floor on Σm.
- Davidson–Ibarra bound is hypothesis `hdi` and the sphaleron conversion is hypothesis `heta`;
- positivity fields, `hunit`, `hm12`, `hm23`, `hph1..3`, `hdi` (Davidson–Ibarra), `hkap_le1`,
- derivation. "Leptogenesis bridge": the Davidson–Ibarra bound, the conversion factor and the
- Producer: **UNEXPLAINED-LITERALS** (with literature imports; no measured number in the model path).
- literature import + arm menu / P453–468 / tri-bimaximal 1/3 with two "reactor-shifted" variants; both reported and both asserted (`ok_a and ok_b`, P488) / `# Two zero-fit pure-q0 PMNS first-row weight arms (selected = "none")` /
- literature import / P319, P333 / Harvey–Turner 28/79 with SM entropy dilution; Davidson–Ibarra `3/(16π)` / `d_sm_mp = mp.mpf(3612) / mp.mpf(371063)` /
- 6.12e-10 in the comparison block. They are built from the Davidson–Ibarra *maximum* asymmetry, so

**QOU.Cosmology.F27N28EpochFreeJwstDesiBbnBridge  (PRs 19708; 19713 closed unmerged)**

- literature import / P434–479 / Walker-Loud Cottingham kernels / `# Exact Walker-Loud Cottingham kernels I_E_WL(kap), I_M_WL(kap)` /

**QOU.Nuclear.ProtonRadiusAndBaryonOctetDecupletBridge  (PRs 19704, 19707)**

- formula (`h_rn`); the vector-meson and recoil terms (`h_rp_phys`, `h_vmd_gt_recoil`, stated as
- gives the wrong-sign Gell-Mann–Okubo defect (L446) and says a further unmodelled effect must
- Producer: **SELECTED-INGREDIENT** (with heavy literature imports).
- ingredient added after the base model missed / P706–710, P1184–1186 / bag + pion cloud gives `r_p` = 0.61–0.64 fm (−24 % to −27 %); a vector-meson term is added to reach 0.84; the verdict says so / `"Bare Cloudy-Bag r_p^{bare+pi} (~0.64..0.68 fm) honestly requires vector-meson (rho/omega) core dressing (+6/m_rho^2)"` /
- literature imports / P299–345, P375–414, P417–467, P707, P714, P470–502 / MIT bag eigenvalue; cloudy-bag Bessel integrals; bag colour-magnetic integral; KSRF `m_ρ = 2√2 π f_π` and `6/m_ρ²`; SU(6) 32/25; 2-loop QCD running / `# Zero-fit KSRF vector-meson core pole` /
- vector-meson term is a model choice made because the base model missed. "Non-circular": `r_p` is

**QOU.MassTheory.ChargedLeptonTriadKoideAndTauBridge  (PRs 19699, 19707)**

- Not proved but claimed: the Koide relation. `Q = 2/3` is the premise field `hkoide` and the
- Producer: **EMPIRICAL-INPUT** (measured muon mass in the model block), on top of an imported
- imported empirical relation / P272 / `m_τ` is obtained by imposing Koide's 1983 relation, found from the measured lepton masses / `st_qou_m = solve_deformed_koide_heavy_mp(mp.mpf(2), mp.mpf(3), se_m, sm_qou_m)` /

**QOU.Gravity.N28F26BlackHoleThermoKssAndAreaSpectrumBridge  (PR 19722)**

- from the horizon definitions (`hkap`, `hOm`, `hPhi` are the textbook formulas, assumed).

**QOU.StandardModel.LeptonAnomalousMagneticMomentBridge  (PR 19711)**

- **Producer: LITERATURE-IMPORTS** (secondary: UNEXPLAINED-LITERALS). No measured value enters a model
- literature import / 66, 213 / 4-loop QED coefficient as a 90-digit literal / `LAPORTA_2017_A1_8_STR = "-1.9122457649…"` /
- literature import / 191-212 / 1–3-loop QED coefficients (standard QED, not derived from QOU) / `c2 = 197/144 + π²/12 − …` /
- phenomenological formula / 402-412 / τ mass ratio from the Koide relation imposed on (1, R_μ) / `# Koide-exact dimensionless R_tau(q_0)` /
- bracket gate / 539-549, 711 / hard-coded windows gate assertion 2; two coincide with literature values / `mp.mpf(1159) < 10**6 * a_4l_mp < mp.mpf(1160)`; `mp.mpf(194) < 10**11 * a_ew_mu_mp < mp.mpf(196)` /

**QOU.StandardModel.ElectroweakVacuumStabilityAndH2PortalBridge  (PRs 19709 merged; 19713 closed unmerged)**

- T1 `ew_1loop_sm_quartic_beta_sign_criterion` (L129): (a); a regrouping of the textbook β-function
- comparison only / 563-585 / PDG m_H, m_t; Buttazzo et al. / `"role": "experimental_comparison_target_only"` /

**QOU.MassTheory.HeavyQuarkTriadAndYukawaThresholdBridge  (PRs 19706 merged; 19713 closed unmerged)**

- obstructions". Docstring L5-8: "Non-Circular Georgi–Jarlskog `m_b/m_τ`, `m_t/v_weak` (`y_t(q_0)`),
- `yb = ytau`, `ymu = 3*ys`: the Georgi–Jarlskog relations are assumed, inside the implication.
- literature import / 116-126, 356-360 / GBGS 2-loop pole coefficient; LO running exponents / `mp.mpf(307) / mp.mpf(32) + …`; `** (mp.mpf(12) / mp.mpf(23))` /

**QOU.Nuclear.N43N47F26DenseMatterRmfAndNeutronStarBridge  (PRs 19703, 19707)**

- **Claim.** Title: "Non-Circular N43+N47+F26 Dense-Matter RMF EOS, (K_0, J, L), Causality c_s^2 < 1, &
- `dP < dε` is `hdkin` plus `hdes_pos` (L247-250, L265-269, all `linarith`). Nothing shows an RMF
- T8 `f26_tidal_deformability_g_invariance_and_buchdahl_bound` (L517): (a). The Buchdahl limit
- (L752-767) beyond the structure, including the causality and Buchdahl hypotheses.
- values of saturation, `K_0`, `J`, `L`; the FCC spacing `d = (3/2) λ_π` (hypothesis); that the RMF
- couplings come from QOU; the Buchdahl bound; any neutron-star mass. The docstring itself lists the
- **Producer: LITERATURE-IMPORTS** (secondary: UNEXPLAINED-LITERALS). No measured value in a model
- literature coefficient (upstream) / `rmf_magic_numbers_n43_probe.py:554`, `neutron_star_rmf_eos_tov_probe.py:703` / bag-model polarizability coefficient 0.18 / `alpha_qmc = (flint.arb(18) / flint.arb(100)) * r_bag_touch_fm * m_nuc_pred / hc_mev_fm` /
- literature models / 261-315, 597-731 / Walecka/ZM/QMC mean-field forms; Hinderer tidal ODE / `# Hinderer (2008) exact F(r) and Q(r)` /

**QOU.StandardModel.F5N34N64WeinbergVolumeBulkBridge  (PRs 19698, 19702)**

- literature literals / 125-127, 435 / SM 1-loop β-coefficients and `109/24` / `u1 = uU + 123 * tau` /

**QOU.StandardModel.N28LinearizedGravitonDispersionAndCtBridge  (PR 19314; commit 744f7e3941, refactored 504a1fd**

- 3. The curvature formulas for the three connections and the `A₄*` bounds: hypotheses, imported from other modules
- **Confidence.** High on the producer. Medium on Lean: reviewed from git history, not from the package now imported.

**QOU.StandardModel.N5KoideS3CirculantAndRadiativeStabilityBridge  (PR 19314)**

- `hequipart : symE1 s1 s2 s3 ^ 2 = 6 * symE2 s1 s2 s3`. **The last field is the Koide relation itself** (it is
- **Producer: CIRCULAR** (for the Koide statements), with LITERATURE-IMPORTS and one post-hoc window.
- literature import / 251-305 / one-loop EW pole-to-MS-bar shift "Hempfling & Kniehl 1995", hand-coded, not derived in the model; lepton couplings `v_l = -1/4 + s²_W`, `a_l = -1/4` / `d_Z_nu = (gZ_sq / (mp.mpf(16) * pi2)) * (…)` /
- literature import / 633, 643, 660 / standard QED mass anomalous dimension `1 + (3/4) ln(μ²/m²)`, `γ₀ = 3α/2π` / `-(alpha0_m / pi_m) * (mp.mpf(1) + mp.mpf(3) / mp.mpf(2) * mp.log(mu_m / me_GeV_m))` /
- "zero-fit" / `selected = "none"`: no parameter is tuned in this file, but the Koide relation is put in by hand, so

**QOU.StandardModel.DownSectorLRRunningAndGJBridge  (PR 19314; bean qou-qd25)**

- running, RG invariance of `m_s/m_d`, a "universal Georgi–Jarlskog determinant lock", ordering of four Clebsch
- candidates, and a UV scale ladder. Producer: "Zero-fit … ZERO PDG/FLAG/Buttazzo inputs", `selected = "none"`.
- ratio is unchanged; if `cGJ*ys = ymu` and `yd = cGJ*ye` then `ys*yd = ymu*ye`. **The Georgi–Jarlskog relations are
- **Not proved but claimed.** (1) The Georgi–Jarlskog relation between down-quark and lepton Yukawas: assumed.
- "4-Arm Georgi–Jarlskog Ordering" is proved; "Lock" is a one-line consequence of the assumed relation.
- **Producer: SELECTED-INGREDIENT**, with UNEXPLAINED-LITERALS and heavy LITERATURE-IMPORTS. No measured number
- the Buttazzo couplings only into the separate diagnostic function, 1331-1392). Not circular in the measured-value
- literature imports / 482-533, 780-884, 964-1002 / 4-loop QCD beta, 3-loop quark mass anomalous dimension, 2-loop SM and 2HDM betas (Machacek–Vaughn), decoupling constants (`11/72`, `89/432`, `564731/124416`…): standard perturbative results, none fitted, none derived here / `decouple_54 = one + f(89, 432) * ((as5_mb / pi) ** 2)` /
- "ZERO PDG/FLAG/Buttazzo inputs": **true** for the code path the assertions read.

**QOU.MassTheory.QTowerSDualityAndSaddleAmplitude  (PR 19314; commit 7902996611)**

- `3 * (72 * s1) ^ 2 = 121` it derives `54 * (2 * r2 + s1 ^ 2) = -2`: arithmetic on literature constants. Second
- literature imports / 24-28, 101-103 / saddle constants `11/(72√3)`, `-697/31104` agree with Dimofte–Gukov–Lenells–Zagier; here re-derived, not imported / — /

## 6. Reviewers' full reports

Unedited, with their line-numbered findings.

### Reviewer 1

### Wave-2 review, batch 0 (PR #19314, first half)

Read-only review. Nothing was edited, run, committed or pushed. Lean was not compiled and the producers were not executed; every statement below is from reading the source and the committed witness JSON.

PR #19314 title: "Wave-13 Consolidation (8 PRs): F7, F4, qou-qd25, F11 Braided R, N28 c_T, Muon QED/Framing, N5 Koide, & q-Tower S-Duality". The claims reviewed are the ones in each file's docstring ("Pure Stage-T2", "zero-fit", `selected = "none"`, "0 measurement-based assertions", "certified").

Paths: Lean under `folio/quantum-observable-universe/lean/QOU/`, producers and witnesses under `computations/standard_model/`.

Shared findings for all four:
- No `sorry`, no `axiom`, no `native_decide`, no `instance` declaration in any of the four Lean files. No term of any of the four premise structures is constructed anywhere else in the Lean tree (grep over `folio/quantum-observable-universe/lean`); two are inhabited only inside their own "non-vacuity" theorems, over `ℤ`.
- Wiring is nil for all four: no hit for the witness names or the Lean module names in `ACCURACY.md`, `scripts/generate-accuracy-scorecard.py`, or any `folio/**/*.md` / `*.ts`. The only references are `QOU.lean` (import), `docs/coordination/lean-placement-plan.json`, and audit witnesses (`witness-provenance-audit`, `q0-anchor-consistency-audit`, `q0-value-drift-audit`, `derivation-chain-audit`, `lean-axiom-field-and-mathlib-gap-audit`).
- "Dual engine" is weaker than it sounds in all four: the FLINT `q_0` is seeded from the mpmath string (e.g. F11 producer l.504 `q0_fl = arb(fmt_mp(q0_mp, WORK_DPS))`) and the same closed forms are typed twice. It checks arithmetic, not the formulas.

---

#### QOU.StandardModel.F11BraidedRMatrixLegSwapBridge  (#19314)

- Claim: the ribbon category `Rep(U_q(gl_5))` supplies a canonical unitary leg-swap `Ǔ₃₁ : C → Cop` whose pullback sends the Georgi–Jarlskog coupling `g ↦ ḡ`, with monodromy ratio `q⁸ = g/ḡ`, "reducing Premise B strictly to the physical-contraction leg-order axiom" (Lean l.19–22, 61–63; producer l.36–38).
- Lean: 10 theorems: 1 numeric (`decide` on small integers), 7 genuine algebra on free ring variables, 1 genuine order/no-go, 1 conditional closure. Premise `F11BraidedLegOrderPremise` (fields `q_inv : q * qi = 1`, `conjugate_coupling_braided_fixed_leg : g_conj = gjCouplingBar q qi`), no instance, no term anywhere. No `sorry`/`axiom`/`native_decide`. `by_contra` at l.411, 416, 634 (not claimed absent here). Fits the known template.
  - T1 `gl5_sl5_casimir_difference_eight` (l.85): (b) `decide` on 15 small integer equalities. Fine.
  - T2 `braided_R13_R31_exact_inverse_and_adjoint` (l.267): (a) inverse and transpose laws for four hard-coded 4×4 Toeplitz maps.
  - T3 `braided_R_eigenvalues_and_monodromy_q8_lock` (l.307): (a) eigenvector and spectral identities; `q⁸·ḡ = g` is a one-line identity on the definitions `g = −q⁴[3]`, `ḡ = −q⁻⁴[3]`.
  - T4 `braided_R_non_unitarity_at_real_q` (l.405): (a) proves only `1 < q²`, `qi⁶ < 1`. "Non-unitary" is the reading, not the statement.
  - T5 `braided_pullback_transforms_g_to_gbar` (l.436): (a) four pullback scalings plus `g·ḡ = [3]²`. The titled "double ratio transforms g ↦ ḡ across three colour slots" is not a Lean statement; it is checked only in SymPy (producer l.363–366).
  - T6 `canonical_unitary_polar_intertwiner_exact` (l.477): (a) `ŨᵀŨ = (q⁴+1)²I` and the two factorisations. Uniqueness ("unique polar intertwiner") is not proved.
  - T7 `compact_star_channel_orthogonality_and_norm_ratios` (l.582): (a).
  - T8 `leptoquark_slot_mixing_no_go` (l.618): (a) genuine no-go, quantified over all maps `Φ` that pull back the two specific functionals; the strongest result in the file.
  - T9 `v_to_vop_braided_scaling_and_monodromy` (l.676): (a), but `R24 := q·R13` is a definition (l.182–183), so "R₂₄ = q·R₁₃" is true by definition in Lean; only SymPy checks it against the fused braiding (producer l.385–386).
  - T10 `f11_braided_leg_swap_conditional_synthesis` (l.747): (c) rewrites `g_conj` by the premise field (l.756) and reuses T3/T5/T7.
- Not proved but claimed: (i) that the 4×4 matrices `R13`, `R31` are the restriction of the universal `Ř_{5,10̄}` — they are typed in (l.140–154); the link is SymPy only. (ii) That the compact-`*` inner product on `W` is `q⁶I₄` (doc l.29, 125–126) — assumed, never stated as a theorem. (iii) The physical statement: that the conjugate Yukawa vertex enters `M†M` through the braided fixed-leg basis, i.e. `g_conj = ḡ`. That is exactly premise field l.740 `conjugate_coupling_braided_fixed_leg : g_conj = gjCouplingBar q qi`, and it is the conjecture `conj:bar-even-vertex-conjugate-mass` itself. The file says so (l.730–733); the docstring line "reducing Premise B strictly to" one axiom is fair.
- Producer: **CLEAN**.

| class | line | what | quote |
|---|---|---|---|
| input | 487 | only model input is the proton-pinned `q_0` (Cal_q) | `q0_mp = q_at(WORK_DPS)` |
| measured, comparison only | 575–580 | PDG `m_μ, m_s, m_τ, m_b` used only inside `comparison_boundary_experimental`, no assertion reads them | `m_mu_mev = mp.mpf("105.6583755")` |
| literature constant | 574 | classical GJ factor 9, comparison only | `gj_classical_sq = mp.mpf(9)` |
| convention | 368–384 | braid-word orders for `R24`/`R42` are typed in, then checked against `q·R13` | `for pos in (1, 2, 3, 4, 0, 1, 2, 3)` |
| weak cross-check | 504 | FLINT seeded from mpmath | `q0_fl = arb(fmt_mp(q0_mp, WORK_DPS))` |

  `selected = "none"`, "zero-fit" and "0 measurement-based assertions" are true of the code path the 11 assertions read. Nothing is predicted against data, so "non-circular" is not at issue.
- Wiring: none (no scorecard row, no paper block).
- Confidence: high on the Lean classification and on the producer. Not determined: whether `Λ³(5)` as the model of `10̄` and the functionals `Y45/Y5` (l.206–219) are the paper's own objects; whether the file compiles.

---

#### QOU.StandardModel.F4SpectralActionPlancherelQuartic  (#19314)

- Claim: "attacking the remaining open dynamical UV atom of F4 (`λ_Pl = [3]_q²/72`, classical `1/8`, radiative excess `h_0²/(6π)`)": a Chamseddine–Connes sub-1/8 no-go "at every scale", the "origin of `h²/(6π)`" on the Goldstone triplet, a 4-way Casimir separation, and an RGE no-go (Lean l.11–17, 26–28, 186, 360). The witness status string is "…NO_GO_BOUNDARY_ESTABLISHED_UV_ATOM_OPEN" (producer l.540).
- Lean: 7 theorems: 3 genuine algebra/order on free variables, 3 that follow from defining hypotheses, 1 conditional closure. Premise `F4SpectralActionPlancherelPremise` (l.381–420; fields `q qi piVal hq1 hq hpi yt rho g2Sq lamCC hyt hrho3 hg2_pos hg2_lt hCC dVhalf dPhi dV1 I2 I4 JPl hdH hdP hd1 hI2 hI4 hJ lam1K lam0 lam2K lamPl h1K h0 h2K hPl`), no instance, no term anywhere. No `sorry`/`axiom`/`native_decide`/`decide`/`Classical`. Partly off the template: the premise holds only definitions, not a physical identification (see below).
  - T1 `chamseddine_connes_yukawa_ratio_bracket_quarter_to_third` (l.76): (a) two SOS identities and `8λ_CC < 1` from the hypotheses `4·g2Sq < 3`, `ρ² ≤ 3`, and `hCC`. "Holds across `[M_Z, M_U]`" is the hypothesis `hg2_lt`, not a result.
  - T2 `chamseddine_connes_eight_mode_cauchy_schwarz_floor` (l.138): (a) SOS identity; the 3-generation part needs `hb1..hb3` as hypotheses.
  - T3 `woronowicz_pivotal_excess_hierarchy_and_one_over_six_pi` (l.196): (a) for the four `q`-identities; the "origin of `h²/(6π)`" part is (d): `6·π·dV1 = h²` is hypothesis `hd1` (l.201), and the conclusion is only the ordering of three quantities defined with divisors 4π, 8π, 6π.
  - T4 `su2_plancherel_moment_and_six_pi_cleared_identity` (l.252): (d) `6π·J = 1` follows from `2·I2 = π` and `3π²·J = I2`, both hypotheses. The `1/(3π²)` normalisation of `J_Pl` (l.257) is the choice that produces `1/(6π)`.
  - T5 `pivotal_quartic_casimir_strict_separation_from_plancherel` (l.286): (a) genuine ordering `λ_1K < 1/8 < λ_2K < λ_Pl` once the four are defined by hypotheses `h1K, h0, h2K, hPl`.
  - T6 `uv_downward_rge_no_go_above_one_eighth` (l.367): (a) but trivial: `λ_IR = λ_UV − β·L`, `β < 0`, `L > 0` gives `λ_UV < λ_IR`. A single averaged negative β is assumed (l.369–370); no RGE is in Lean.
  - T7 `f4_spectral_action_plancherel_quartic_capstone` (l.429): (c) conjunction of T1, T3, T4, T5 on the structure's fields.
- Not proved but claimed: nothing in Lean says the electroweak quartic equals `[3]_q²/72` or that the loop shift is `h_0²/(6π)`; `lamPl` and `dV1` are just names for those expressions (fields `hPl`, `hd1`). The premise does not even carry the physical identification, so the capstone is not "F4 conditional on a physics premise"; it is four algebra lemmas bundled. The file is honest that the atom is open (producer l.550–554). The claim "the Goldstone triplet is the unique channel giving `h_0²/(6π)`" (producer l.19–20) is a pick among three channels with divisors 4π, 8π, 6π, chosen to match a prefactor already in use.
- Producer: **EMPIRICAL-INPUT** (upstream, in the path the assertions read); also SELECTED-INGREDIENT and one built-in circularity in a reported column.

| class | line | what | quote |
|---|---|---|---|
| EMPIRICAL-INPUT | 262–263 | all five couplings at `μ = m_t` come from an upstream witness whose producer uses the Buttazzo et al. (2013) interpolation; its central values are the measured-SM couplings | `y0_mt_a = [arb(s) for s in w_stab[...]["arm_upward_as_0_11795"]["y0_mt"]]` |
| EMPIRICAL-INPUT (source) | `higgs_vacuum_stability_and_rge_bridge_probe.py` 137–145 | literals fitted to measured `M_W, m_t, m_H, α_s`; QOU values enter only as small linear offsets | `g2 = arb("0.64779") + arb("0.00004") * dmt + arb("0.00011") * (dMW / arb("0.014"))`; `dmt = mt - arb("173.34")`; `dMW = MW - arb("80.384")` |
| assertion reads it | 361–367, 481–486 | the "CC sub-1/8 at all 4 scales" assertion tests `4·g2² < 3` with that `g2` | `g2_sq = y_s[1] ** 2` |
| assertion reads it | 389–423, 501–507 | the downward-RGE ordering assertion integrates from those couplings | `y_start_a = [y_uv_a[0], y_uv_a[1], y_uv_a[2], y_uv_a[3], lam_uv_a]` |
| CIRCULAR (reported column, not asserted) | 267–274, 424–425 | the MS-bar→pole factor is defined so that the upstream `λ(m_t)` maps exactly onto QOU's own `m_H = ([3]v/6)(1+h²/6π)`; every `mH_pole_GeV` in the table is rescaled by it | `ms_to_pole_a = mBG_a / (vEW_a * (arb(2) * lam_ms_mt_a).sqrt())` |
| CIRCULAR (source) | upstream 143, 205–206 | that `λ(m_t)` is itself Buttazzo's `0.12604 + 0.00206·(m_H − 125.15)` evaluated at QOU's `m_H = 125.193`, so the quantity "predicted" (m_H) is an input to the column | `lam = arb("0.12604") + arb("0.00206") * dmH - arb("0.00004") * dmt` |
| SELECTED-INGREDIENT | 395–402 | six UV boundary conditions run side by side with PDG pulls for each | `bcs = [("BC1_criticality_zero", …), … ("BC5_QOU_plancherel_q3sq_over_72", …)]` |
| SELECTED-INGREDIENT (highlight) | 543 | best-scoring arms written up as "positive structural identifications" | `"…lam(M_R) = 0 (125.73 GeV) or … h_0^2/(6 pi) (126.44 GeV) lands within ~0.5-1.2 GeV of PDG 2024 m_H"` |
| SELECTED-INGREDIENT | 442–447 | four quartic candidates each scored against PDG `m_H`; witness pulls −19.5σ, −16.4σ, −10.4σ, −0.06σ | `("lam_Pl_QOU_tree", lamPl_a)` |
| SELECTED-INGREDIENT (upstream) | 260–261 | the vev is the `σ = −1` arm of an upstream three-arm menu (`v_sigma_minus1`, `v_T_EW`, `v_sigma_plus1`) | `vEW_a = arb(w_f41[...]["v_sigma_minus1_GeV"])` |
| UNEXPLAINED-LITERAL (upstream) | `electroweak_precision_mw_and_zwidth_bridge_probe.py` 277 | `α_s(M_Z)` falls back to a bare literal if the witness lookup fails | `alpha_s_MZ = arb(alpha_s_upward_str) if alpha_s_upward_str else arb("0.11795")` |
| LITERATURE-IMPORT | 60–63 | two-loop SM beta functions (Machacek–Vaughn) imported; derived, not fitted | `from f4_f1_higgs_quartic_effective_action_probe import (rk4_integrate_arb, …)` |
| measured, comparison only | 381–382, 428 | PDG `m_H` used only for the reported pulls | `mH_pdg_a = arb(COMPARISON_BOUNDARY_EXPERIMENTAL[...]["m_H_pole_GeV"])` |

  Verdict on the labels: `fitted_parameters = 0` / `selected = "none"` (l.470–471, 530–531) is not true of the path assertions 2 and 5 read, because the starting couplings are a measured-SM fit. "ZERO measurement-based pass/fail gates" (l.8) is true in the narrow sense: no assertion compares to a PDG target. The no-go conclusions (CC value and `λ ≥ 1/8` overshoot by 11–27 GeV) are robust to this; the "lands within 0.5–1.2 GeV" remark is not a prediction, since it restates SM near-criticality with measured couplings and a pole conversion tuned to QOU's `m_H`. `scripts/measured-input-baseline.json` already lists this producer (`"MIX": 11`).
- Wiring: none.
- Confidence: high on Lean and on the Buttazzo provenance (read directly). Not determined: how the upstream `m_t = 172.5135…` (85-dps string padded with zeros), `α_s = 0.11795`, `M_R`, `M_U`, `M_4C` and `m_D` were produced; I did not audit those producers.

---

#### QOU.StandardModel.F7AlphaBringSelbergNormalizationBridge  (#19314)

- Claim: "first-principles tree normalization" of `1/α` as `q[9]_q[10]_q`, with `(9,10)` the "unique strict global maximizer", a "prefactor uniqueness" result for the `(1/(8π))^L` loop ladder, sub-10⁻⁴ ppb three-loop convergence, and an instanton "α-shielding no-go"; header says "`0` empirical literals" (Lean l.13–20, 37, 44). Witness status: "NARROWED_AND_STRATIFIED_STILL_OPEN" (producer l.1026).
- Lean: 7 theorems: 3 genuine algebra/order, 1 numeric coincidence list plus a trivial ring split, 1 unpacking of defining hypotheses, 1 inequality on literal bounds, 1 self-fitting closure. Premise `F7BringSelbergNormalizationPremise` (l.664–682; fields `g b1 hg_eq hb1_eq kIdx mIdx hk_eq hm_eq E6_m res_m hE6_lo hE6_hi hres_pos hres_hi`), no global instance, but a term is built over `ℤ` inside T7 (l.696–701). No `sorry`/`axiom`/`native_decide`/`decide`/`Classical`. Does not fit the template: the premise contains no physical identification at all.
  - T1 `f7_tree_index_9_10_structural_identities` (l.175): (b) eight integer facts (`2·4+1 = 9`, `8+2 = 10`, `(3−1)·5 = 10`, `3² = 9`, `4·90 = 3·120`, …) plus a trivial ring split. Three different "origins" each for 9 and 10; none is derived.
  - T2 `f7_schur_cassini_sum19_global_maximality` (l.204): (a) genuine and general: `[N][N+1] − [N−j][N+1+j] = [j][j+1] > 0`. Proves `(9,10)` maximises `[k][m]` on `k+m = 19`. Why the sum is 19 and why a maximum is wanted is not addressed.
  - T3 `f7_tree_framing_ladder_and_neighbor_separation` (l.356): (a) `q^r·P` is increasing in `r`; plus `90 − 78 = 12`. Says nothing about which `r` is right.
  - T4 `f7_unified_bring_schwinger_loop_ladder_and_prefactor_uniqueness` (l.410): (c)/(d). `z0, Hq, c2, c3` are defined by hypotheses `hz0, hHq, hc2, hc3` with the prefactors already in them; conclusions are their ratios and `(8π)³ = 512π³`. No uniqueness statement is proved despite the name.
  - T5 `f7_three_loop_quartic_convergence_and_ratio_bound` (l.494): (a) genuine secant identity and bound for free `T, H, K, c3, A2, A3`.
  - T6 `f7_nonperturbative_sdual_instanton_alpha_shielding_nogo` (l.609): (b) linear arithmetic on literal bounds. `hres_hi : 1000 * res_abs_ppb < 25` and `hsig_hi : 10000 * sig1_ppb < 1534` are the Form-C residual against CODATA 2022 (−0.0241 ppb) and CODATA's relative uncertainty (0.1533 ppb). These are measurement-derived literals in a Lean hypothesis, contrary to "`0` empirical literals" (l.17) and to the rule that measured values stay out of formal proofs.
  - T7 `f7_honest_open_premise_and_nonvacuity` (l.690): (d). `P.kIdx = 9`, `P.mIdx = 10` follow from fields `g = 4`, `kIdx = 2g+1`, `mIdx = b1+2` written to give 9 and 10; `Nonempty (… ℤ)` does not depend on `P`; the witness uses `E6_m := 142343, res_m := 24` (l.699), the second being the CODATA residual again.
- Not proved but claimed: that `1/α` has tree value `q·[9]_q·[10]_q`; that the framing power is `+1`; that the zero mode is `2/(3π)`; that the loop measure is `(1/(8π))^L`; that the cubic `A³ − A₀A² − c₁A − c_eff = 0` governs `1/α`. None of these appears as a Lean hypothesis either: the "premise" structure is satisfied by integers and carries only `g = 4` and two inequalities, so nothing about α is proved even conditionally. The witness's own open-premise text (producer l.1038–1043) states the gap correctly.
- Producer: **SELECTED-INGREDIENT**. Not circular: no measured α enters the model path.

| class | line | what | quote |
|---|---|---|---|
| input | 430 | only model input is `q_0` (Cal_q) | `q_m = q_at(WORK_DPS)` |
| SELECTED-INGREDIENT | 473, 596 | index triple `(r,k,m) = (1,9,10)` and zero mode typed in | `tree_m = q_m * q9_m * q10_m`; `A0_m = tree_m + zero_mode_m` |
| UNEXPLAINED-LITERAL | 592 | zero mode `2/(3π)` | `zero_mode_m = mp.mpf(2) / (mp.mpf(3) * pi_m)` |
| UNEXPLAINED-LITERAL | 600–604 | loop prefactors | `kap1_m = mp.mpf(1) / (mp.mpf(8) * pi_m)` |
| SELECTED-INGREDIENT | 636–637, 645–648 | two-loop coefficient uses `ζ(3) − Li₃(q⁻²)` and a recoil term `−c₁h²`; each is a modelling choice with no derivation here | `ceff_m = c2_m - c1_m * h2_m` |
| vacuous assertion | 535–544, 565, 881–893 | the "605-candidate census" ranks candidates by distance from the canonical value itself, so the canonical is rank 1 by construction (distance 0) | `diff_abs = abs(val - tree_m)`; `canonical_is_rank1 = (candidates[0][1], candidates[0][2], candidates[0][3]) == (1, 9, 10)` |
| SELECTED-INGREDIENT (menu) | 688–692, 1064–1076 | three three-loop arms, CODATA pull reported for each | `("Bring_DeltaB4_over_512pi3", …), ("Bring_DeltaB3sq_over_512pi3", …), ("QED_4D_DeltaB4_over_4pi6", …)` |
| SELECTED-INGREDIENT (menu) | 673–680 | Form B (1-loop) and Form C (2-loop) both scored; witness pulls −2.38σ and −0.157σ, Form C called "canonical" | `# Form C (2-loop canonical F7):` |
| stub | 411 | theorem-7 "check" is hard-coded to pass | `defects["thm7_honest_premise_nonvacuity"] = 0` |
| measured, comparison only | 52–90, 795–799 | CODATA 2022 and three experiments used only for reported pulls | `cod_val = mp.mpf(EXPERIMENTAL_BENCHMARKS["CODATA_2022"]["alpha_em_inv_0"])` |
| magic thresholds | 742–743, 776, 888 | assertion thresholds typed in | `min_neighbor_gap_m > mp.mpf("0.36")` |

  Numbers from the witness: tree `q[9][10] = 136.8232`; Form C `1/α = 137.03599917370`, −0.0241 ppb (−0.157σ) from CODATA 2022. The tree value is 0.16% low and the remainder is supplied by `2/(3π)`, `[2]/(8π)`, `[2]Δ_{B₃}/(64π²)` and `−c₁h²`. With an integer pair, a framing power, and four closed-form corrections all free to choose, a 0.02 ppb match is not evidence without a preregistered derivation of each. `selected = "none"` (l.961) is true only in the sense that this file does no scan; the choice was made upstream and this file's census cannot test it. "0 measurement-based assertions" is true.
- Wiring: none in `ACCURACY.md`, the scorecard generator, or `folio/**`. The producer is listed in `computations/q0_anchor_manifest.json` l.736.
- Confidence: high on the Lean classification and on the census being self-referential. Not determined: where `(1,9,10)`, `2/(3π)` and the `−c₁h²` term were first chosen and whether that choice looked at α; I found no audit note for this bridge and no earlier census producer by grep on "605".

---

#### QOU.MassTheory.MuonQedEwAndFigureEightFramingBridge  (#19314)

- Claim: "closing out both perturbative QED/EW mass-dependent self-energy channels AND algebraic/polynomial figure-eight ribbon-framing, Habiro colored-Jones, and Kuperberg A₂/A₁ channels as explanations for the −211.206 ± 22.2 ppb muon-side gap" (Lean l.14–17); the witness says "EXHAUSTIVELY RULED OUT" and that the gap is "forced strictly into the non-perturbative … 4₁ saddle sector" (producer l.706, 716, 724–727).
- Lean: 11 theorems: 6 genuine algebra/order on free variables, 4 trivial identities, 1 numeric non-vacuity. Structure `MuonGapNonPerturbativeResidueHypothesis` (l.346–354; fields `q qi hq nonpert_saddle_envelope stokes_multiplier`), no global instance, one term over `ℤ` at l.364. No `sorry`/`axiom`/`native_decide`/`decide`/`Classical`. Does not fit the template: the structure has no hypothesis beyond `q·qi = 1` and no theorem takes it as input.
  - `fig8_writhe_zero` (l.72): (b)/(d) `1 − 1 + 1 − 1 = 0` and `q^(k·0) = 1`. The braid word and its link to 4₁ are in the comment only.
  - `nonzero_framing_breaks_amphichirality` (l.79): (a) `qi^n < 1 < q^n`. The reading about framing is not stated.
  - `jones_41_amphichiral_and_N64_bulk_gap` (l.113): (a).
  - `habiroJ_amphichiral` (l.159): (a) symmetry under `q ↔ qi` of explicitly typed `J_2..J_5`; `J_2 = V_{4₁}`.
  - `sym_laurent_strict_mono_step` (l.175), `habiroFactor_pos_of_lt` (l.197): (a) genuine.
  - `habiroJ_strict_ordering` (l.215): (a) `1 = J_1 < J_2 < … < J_5` for `q > 1`; genuine.
  - `kuperberg_A2_vs_A1_fig8_exact` (l.275): (a) for two typed-in polynomials.
  - `bgss_equal_mass_and_massless_cleared` (l.309): (d) four `ring` identities such as `(71 + 8π²) − (143 − 16π²) = 24(π² − 3)` with `pi2` free. Proves nothing about the BGSS function.
  - `ew_flavor_universal_cancellation_cleared` (l.319): (d) `(U + c·a²) − (U + c·b²) = c(a−b)(a+b)`.
  - `bgss_power_suppressed_wrong_sign_obstruction` (l.328): (a) but trivial: a positive number is not equal to a negative one.
  - `nonvacuous_muon_qed_ew_framing_int` (l.359): (b) builds the structure over `ℤ` with `q = qi = 1`, envelope `216`, and uses `64`, `10`, `−211`. Those three are rounded ppb values of the QED shifts and of the gap against CODATA, i.e. measurement-derived literals in Lean.
- Not proved but claimed: that perturbative QED/EW and the polynomial 4₁ invariants are "exhaustively ruled out". Lean proves sign and ordering facts about five Habiro polynomials and two HOMFLY specialisations; the size estimates (+64.2, −9.6, +54.7 ppb etc.) are numerical, in the producer only, and use measured inputs. "Exhaustive" is an enumeration of the channels the author thought of. The positive suggestion (non-perturbative saddle) is not a hypothesis of any theorem.
- Producer: **EMPIRICAL-INPUT** (disclosed).

| class | line | what | quote |
|---|---|---|---|
| EMPIRICAL-INPUT | 395, 399–407 | measured `α`, `m_e`, `m_μ/m_e`, `m_τ`, `G_F`, `M_W`, `M_Z`, `m_H` set the size of every Part A channel | `alpha0_a = arb(1) / arb(cod["alpha_inv_0"])`; `m_mu_GeV = r_mu_exp_a * m_e_GeV` |
| assertion reads it | 412, 428–435, 614–620 | the "wrong sign" assertion is evaluated at the measured mass ratios and measured α | `x_emu_a = arb(1) / r_mu_exp_a`; `net_2l_qed_power_ratio_a > arb(0)` |
| assertion reads it | 437–443, 603–613 | the asymptotic-expansion check is evaluated at measured `m_e/m_μ`, `m_τ/m_μ` | `y_tm = arb(1) / r_tau_mu_a` |
| allowed calibration | 379, 238–254 | `q_0` re-solved locally from CODATA `m_p/m_e` (Cal_q) with a typed-in bracket | `q0_a = solve_q_proton_arb(vol_a, arb(cod["m_p_over_m_e"]))`; `a, b = arb("1.1099"), arb("1.1101")` |
| UNEXPLAINED-LITERAL | 235 | the proton-pin formula is re-typed here with a bare `− 12` | `… * (arb(1) - (h ** 4) * q3 / (q2 ** 2)) - arb(12)` |
| LITERATURE-IMPORT | 257–288 | BGSS (2007) Eq. 15 two-loop function; analytic, not fitted | `num = (arb(48) * (x ** 4) * (lx ** 2) + …) ; return num / arb(96)` |
| LITERATURE-IMPORT (numeric) | 468, 471 | three-loop coefficients quoted to 3–4 digits | `-(arb("0.842") + arb("-1.958") + arb("-0.067"))`; `arb("4.333") + arb("0.501") - arb("3.403") * x_emu_a.log()` |
| SELECTED-INGREDIENT (reported) | 516, 726–727 | saddle envelope with a bare prefactor, quoted as "matching" the gap: 216.3 ppb against −211.2 ppb, opposite sign, 2.4% apart | `saddle_env_a = (arb(2) / (arb(3) ** (arb(1) / arb(4)))) * (-(pi_a ** 2) / (arb(6) * q0_a.log())).exp()` |
| measured, comparison only | 387–392 | the gap itself (bare `m_μ/m_e = Vol(4₁)/(1 − 1/q_0)²` against CODATA) is reported, not asserted | `diag_gap_rel_a = r_mu_exp_a / r_mu_qou_a - arb(1)` |

  Verdict on the labels: "Every assertion … tests ONLY pure algebraic, SymPy, analytic-expansion, or dual-engine identities" (l.28–29) and "ZERO measurement gates" (l.588) are inaccurate for assertions 3 and 4, whose computed values depend on CODATA and PDG numbers. No assertion compares a model value with a measured target, so the narrow claim holds. The measured inputs are appropriate for the question asked (how large are the standard radiative shifts?), and a later edit says so in the docstring (l.33–35) and in a witness caveat (l.735–739); the file is on `scripts/measured-input-baseline.json` (`"FLOW": 13, "MIX": 17`) and in bean `qou-tr16`. `fitted_parameters = 0` is true. This is an audit, not a prediction, so "non-circular" does not apply; note that the −211 ppb gap is a 9.5σ miss of the bare muon formula, which the bridge explains away rather than tests.
- Wiring: none in `ACCURACY.md`, the scorecard generator, or `folio/**`. Cited by `docs/audits/2026-12-25-muon-qed-ew-and-figure-eight-framing-closure.md`, whose header still says "`0` measu[rement]…" assertions.
- Confidence: high. Not determined: whether the three-loop BGSS coefficients are transcribed correctly, and whether the two HOMFLY specialisations at l.265–270 are the standard ones.

---

#### Summary

1. None of the four is cited by any scorecard row or paper block; all four are free-standing Lean plus witness, so nothing here currently inflates `ACCURACY.md`.
2. Lean is sound as far as it goes (no `sorry`, axiom, `native_decide`, or instance in any file) but proves elementary algebra and order facts; the physical statement is assumed in F11 (premise field `g_conj = ḡ`), and is not even stated as a hypothesis in F4, F7 and Muon, whose "premise" structures hold only definitions or free numbers.
3. F11 is clean: only input is `q_0`, measured values stay in the comparison block, and its no-go theorem is a real result. Its open atom is exactly the conjecture it names.
4. F4 is not zero-fit on the path its assertions read: the couplings at `m_t` come from the Buttazzo fit to measured SM inputs, and the reported `m_H` column is rescaled by a factor defined from QOU's own `m_H`. Its no-go conclusions survive; its "lands within 0.5–1.2 GeV" remark does not count as a prediction.
5. F7 adds no fitted number, but the 0.02 ppb match for `1/α` rests on a chosen index triple and four chosen closed-form terms; the "605-candidate census" ranks by distance from the chosen value and cannot fail; Lean T6/T7 contain CODATA-derived literals despite "0 empirical literals".
6. Muon is an honest size audit that uses measured `α`, masses, `G_F`, `M_W`, `M_Z`, `m_H` (now disclosed); "exhaustively ruled out" and "forced into the saddle sector" are not proved in Lean, and its non-vacuity theorem carries the measured gap as integer literals.


### Reviewer 2

### Review batch 1 — six bridges merged 2026-12-24..26

Read-only review. Nothing was run (no Lean, no producers). Every Lean file and every producer below was read in full; witnesses were skimmed with a JSON reader.

Conventions used here:
- Theorem classes: (a) algebra/order on free ring variables, (b) numeric fact on literals, (c) conditional closure that unpacks a premise structure, (d) vacuous or self-assuming.
- Line numbers refer to the files on disk, except the two import shims (see their sections).
- "Not run" caveat for all six: `0 sorry / 0 axioms / 0 Classical` is checked by text search only. No `sorry`, `axiom`, `native_decide` or explicit `Classical` occurs in any of the six files. Whether `by_contra`, `positivity`, `nlinarith` pull in `Classical.choice` was not checked (needs `#print axioms`).
- Wiring, all six: `ACCURACY.md` and `scripts/generate-accuracy-scorecard.py` contain neither the witness name nor the Lean module name (0 hits each). No `folio/**/*.md` or `*.ts` block cites any of them. Each Lean module is imported only by `QOU.lean` (plus one exception noted under N18). No `instance` or term of any of the six premise structures exists outside its own file (grep over `lean/QOU`).

---

#### QOU.Core.N18N32KmsModularPositivityBridge  (PR 19323)

Lean file on disk is a 9-line shim to `MathlibContrib.Algebra.Order.N18N32KmsModularPositivityBridge`. That package is **not on disk** (no `.lake/packages`, no mathlib4 checkout). I reviewed the last pre-move revision instead: `git show 8d623620a9^:…/QOU/Core/N18N32KmsModularPositivityBridge.lean` (909 lines; the merged file was 928, two later refactor commits shortened it). Line numbers below are from that revision.

- **Claim:** "Woronowicz's SU_q(2) modular automorphism σ_{-i}(x) = K x K⁻¹ and Pusz–Woronowicz KMS passivity produce the SINGLE universal inverse-temperature Boltzmann step u = q⁻²" unifying N18, N64/F14, F7/N70, N28, F3; Haar state "strictly non-tracial"; "s = 2 uniquely" (l.12–41).
- **Lean:** 11 public theorems: 5 geometric-sum lemmas (a), 5 composite theorems (a), 1 capstone (c). Premise structure `N18N32KmsModularPositivityPremise` (l.837), no instance anywhere. No sorry.
  - `one_sub_mul_kmsPartSum`, `sub_one_mul_kmsPartSum`, `mul_kmsPartSum_add_one`, `kmsPartSum_deck_reflection`, `vermaPosSum_eq_qi_mul_kmsPartSum` (l.87–165): (a) finite geometric series identities.
  - `woronowicz_modular_automorphism_four_sector_kms_lock` (l.278): (a). Identities such as `q²·qi² = 1`, `q²+2+qi² = (q+qi)²`, `q³·qi²·(q+qi−2) = (q−1)²`. `zInf`, `nBE1` are free variables defined by hypotheses `hzInf`, `hnBE1`.
  - `woronowicz_haar_state_kms_asymmetry_and_n28_f3_lock` (l.374): (a). "Haar state values" `pPlus`, `pMinus` are free variables with hypotheses `(q²+1)·pPlus = q²`, `(q²+1)·pMinus = 1` (l.376–377); "Haar moments" `mk` are defined by `kmsPartSum(qi²) k * mk = 1` (l.379). The conclusions are algebra of those fractions.
  - `kms_partition_reflection_…dichotomy` (l.514), `kms_pusz_woronowicz_passivity_sign_dichotomy` (l.714), `f7_schwinger_bose_einstein_and_n70_fugacity_lock` (l.756): (a). Monotonicity of powers of q > 1 and of 1/(q^{2n}−1).
  - `woronowicz_kms_exponent_s_eq_two_uniqueness_no_go` (l.618): (a) but the "uniqueness" is `q^s = q^2 ↔ s = 2` for q > 1 (l.623). The 2 is in the statement; it is not derived from a modular operator.
  - `n18_n32_kms_modular_positivity_capstone` (l.862): (c). Unpacks the premise and re-states parts of the above.
  - Premise fields (l.839–854): `q qi pPlus pMinus zInf nBE1`, `hinv`, `hq1 : 1 < q`, `hpPlus`, `hpMinus`, `hzInf`, `hnBE1`, then two opaque fields `adopt_kms_passivity_and_verma_readout : Prop`, `adopt_n32_opposite_algebra_chiral_orientation : Prop` with proofs `h_n18_adopted`, `h_n32_adopted`. The two `Prop` fields are arbitrary propositions (they can be `True`) and are **never used** in the capstone proof. `hq1 : 1 < q` is the N18 conclusion (q > 1 side) put in as a field.
- **Not proved but claimed:** No Hopf algebra, no SU_q(2), no Haar state, no modular automorphism, no KMS condition and no passivity appear in the Lean. The Haar-state values are assumed as rational functions of q. "s = 2 is forced by the modular automorphism" is assumed (the exponent 2 is the hypothesis `q^s = q^2`). The selection q > 1 over q < 1 (root N18) is a premise field. The file's own scope note says this (l.42–46), so the docstring is honest; the PR title ("KMS Positivity") overstates.
- **Producer:** **CLEAN** (a numerical re-check of algebraic identities at q_0; nothing measured enters).

  | class | line | what | quote |
  |---|---|---|---|
  | input | 150 | only input is q_0 pin (Cal_q) | `q0_m = q_at(WORK_DPS)` |
  | tautology | 190–243 | every asserted residual is an identity true for all q | `abs(pPlus_a + pMinus_a - arb(1))` |
  | fixed list | 357–384 | s ∈ {1,2,3,4} labelled by hand, not computed | `"EXCLUDED_ODD_SPIN_PARITY" if s == 1` |
  | claim check | 441–442, 508–509 | `selected="none"`, `fitted_parameters=0` true of this code path | — |

  "Non-circular": nothing is predicted, so the question does not arise. The witness has 9/9 assertions passing; none tests a physical quantity.
- **Wiring:** not in ACCURACY.md, not in the scorecard generator, not in any paper block. The Lean module is named in the docstring of `QOU/StandardModel/N12N18N32TorusLinkAndVermaClosureBridge.lean` (l.22). Otherwise only audit witnesses list it.
- **Confidence:** high on the Lean reading (pre-move revision). Could not determine: whether the MathlibContrib copy differs from the pre-move text; axiom footprint.

#### QOU.StandardModel.DownSectorOptionAThresholdAndCkmTextureBridge  (PR 19323)

Also a 9-line shim; package not on disk. Reviewed `git show 13469d4318^:…` (433 lines). Line numbers are from that revision.

- **Claim:** Four mechanisms for the down sector under "Option A": (a) one-loop Pati–Salam thresholds cannot cure the +35% m_b overshoot, (b) a singlet bidoublet has no leverage on y_b/y_τ, (c) five Clebsch candidates are strictly ordered, (d) a skew (Bring–Cayley) 1–2 texture lowers m_s/m_d while Fritzsch/Hermitian textures raise it (l.6–43).
- **Lean:** 6 theorems: 4 (a), 1 mixed (a)+(b), 1 (c). Premise `DownSectorOptionAUVTexturePremise` (l.371), no instance. No sorry.
  - `patisalam_oneloop_threshold_bound_and_nogo` (l.54): (b)+(a). Five conjuncts are literal arithmetic (`45 − 32 − 1 = 12`, `1 − 9 = −8`). The bound `|25·δ| ≤ 1` follows from the hypotheses `gU² ≤ 1`, `150 ≤ 16π²`, `|K_thr| ≤ 6` (l.58–61): 6/150 = 1/25. The "no-go" `20·δ < 7` compares against the literal 7/20, which is the measured-side gap (QOU's m_b vs PDG) written into the theorem.
  - `custodial_bidoublet_singlet_invariance_and_adjoint_splitting` (l.128): (a)/(d). First conjunct `Md_singlet − Ml_singlet = 0` where both are `let`-bound to the same expression (l.131–132): true by definition.
  - `optionA_clebsch_and_qstep_ordering` (l.149): (a). Polynomial inequalities under hypotheses `3q² < 4 < 3q³`.
  - `fritzsch_gj_zero11_pushes_ms_over_md_strictly_up` (l.216), `hermitian_level_repulsion_vs_skew_attraction_ms_md` (l.287): (a). Genuine 2×2 eigenvalue/singular-value inequalities stated through trace/determinant relations.
  - `optionA_uv_premise_strictly_reduces_both_ratios` (l.393): (c). First conclusion `c_num·m < c_den·m` is the field `hc_lt_den` times a positive number; second repeats the skew half of the previous theorem.
  - Premise fields (l.373–387): `c_btau_num < c_btau_den` (i.e. the Clebsch is < 1) and `A_skew ≠ 0` with the skew singular-value relations. These are the two physical statements.
- **Not proved but claimed:** that the model has a Clebsch factor below 1 at M_U, and that the down Yukawa has a skew off-diagonal entry (both are premise fields); that the Bring curve supplies that entry; any value of m_b or m_s/m_d. Docstring discrepancy: "QOU's q_0 ≈ 1.10746" (l.30, l.147) but the pin and the witness use 1.109978…; the inequality `3q² < 4 < 3q³` holds for both.
- **Producer:** **UNEXPLAINED-LITERALS**, with reported (not asserted) candidate menus. No measured value other than m_e enters the model path that I could trace. This is a negative result honestly reported (baseline m_b = 5.658 GeV, +35.3% vs PDG).

  | class | line | what | quote |
  |---|---|---|---|
  | allowed input, mislabelled | 74, 1256 | m_e is read from the dict labelled "zero inputs to QOU!" and used as a model input (Cal_e, allowed) | `me_mev_mp = mp.mpf(ds_cod["m_e_MeV"])` |
  | bare constant | 506 | proton/electron ratio formula ends in a bare −12 | `… * (tr_bor * q3 * q2 / (qv**3)) - f(12)` |
  | imported phenomenology | 512–518 | Koide relation used to produce m_τ in the model path | `def _koide_tau(mmu_val)` |
  | bare constants | 521, 532 | α and v cubics built from hand-picked q-integers | `_qbal_g(9, qv, eng) * _qbal_g(10, qv, eng) + two / (three * pi)`; `_qbal_g(4…)*_qbal_g(6…)*_qbal_g(8…)` |
  | bare constant | 542 | Δρ is a pure number, no m_t | `drho = three / (f(32) * pi * pi)` |
  | chosen integer | 561 | right-handed scale exponent 14 | `mr14_gev = mz_gev * (w ** (-14))` |
  | bare constants | 565–566 | heavy-quark thresholds | `mc_seed_mev = f(3, 4) * mtau_typeb_mev`; `mb_seed_mev = f(12, 5) * mtau_typeb_mev` |
  | averaging | 611 | α_s(M_Z) is the mean of a 2-loop and a 4-loop route | `as_mz_mid = (as_mz_2l + as_mz_4l) / two` |
  | bare constants | 920–922, 931 | top Yukawa formula; seeds y_b = 2 y_τ, λ = 1/8 | `(f(20) * g3_mut0**2 + f(45) * … + f(17) * …) / f(90)`; `two * ytau_mz, ytau_mz, f(1, 8)` |
  | candidate menu | 1001–1008 | 6 threshold ratios M/μ ∈ [1/2, e]; the "< 4%" assertion holds only on this hand-chosen range | `("euler_e", eng.exp(one))` |
  | candidate menu | 1076–1082 | 5 Clebsch candidates, each scored vs PDG m_b in the witness | `("c_inv_q0_cube", qv ** (-3))` |
  | candidate menu | 1059–1064, 1110, 1203–1212 | 4 adjoint ratios, 2 GJ factors, 10 texture amplitudes (`A = V_us√(sd)`, `a_d·s0`, `½V_us·s0`, …) | `"skew_2x2_A_eq_half_Vus_s0"` |
  | hard-coded result text | 1591–1606 | verdict strings quote numbers and the closest arms as literals | `"c_GJ = 3 + 3x3 unframed gives 19.19, -3.59% vs FLAG"` |
  | literature | 432–470, 658–751 | 4-loop QCD β, 3-loop mass anomalous dimension, 2-loop SM RGEs: computed perturbative coefficients, not fits | — |
  | claim check | 1532, 1689 | `selected="none"`: true of the assertion path (no assertion reads PDG/FLAG, l.1339–1410). The witness prose says "no winner selected" (l.1595) but names the bracketing arms. | — |

  "Non-circular": m_b and m_s/m_d are not inputs. m_τ comes from Koide, m_μ from Vol(4_1). True as far as traced. The substrate function (l.487–652) is shared project machinery; I list its bare constants but did not trace their derivations.
- **Wiring:** none (see header). Witness 11/11 assertions, none physical.
- **Confidence:** high on Lean (pre-move revision) and on the producer. Could not determine: whether the bare constants at l.506–566 are derived elsewhere in the paper.

#### QOU.StandardModel.F6OptionASeesawAndYukawaUnificationBridge  (PR 19323)

- **Claim:** "Pati-Salam Yukawa Unification & Type-I Seesaw Bridge" for F6; the producer claims a "zero-PDG-Yukawa" stress test over "6 … observables (m_t^pole, m_b(m_b), m_tau^pole, y_e^pole, dm2_31, dm2_21)" with "ZERO measurement-based pass/fail gates" (py l.2, l.11).
- **Lean:** 10 theorems: 8 (a), 1 conditional nonemptiness, 1 (c) capstone. Premise `F6OptionASeesawPremise` (l.479), no instance (only a `Nonempty` under hypotheses). No sorry. `by_contra` is used (l.294, 406, 451).
  - `patisalam_option_a_ynu_fixed_point_flip` (l.107), `lr_desert_su4_double_ratio_invariance` (l.135), `option_a_qcd_b_tau_splitting_sign` (l.150): (a) but about `def`s. The "anomalous dimensions" are four polynomials written into the file (l.63–76, e.g. `20*yt^2 + 4*ynu^2 + 8*yb^2 - 32*g3^2 - 18*g2^2 - gBL^2`). The theorems are `ring` identities on those definitions. The beta-function coefficients are not derived.
  - `f6_seesaw_and_d5_double_seesaw_locks` (l.172): (d)/(a). Squares the hypothesis `2·MN3·mnu3 = v²·ynu²`; last conjunct `(MZ·S^15)(MZ·S^13) = (MZ·S^14)²` is a `ring` identity.
  - `f6_f3_neutrino_splitting_and_leptogenesis_cancellation` (l.208): (a) rearrangement of five hypotheses (seesaw, Davidson–Ibarra, `371063·etaB = 3612·eps`). The neutrino ratio `[2]²·rInv = 16 h²` is hypothesis `hF3`.
  - `option_a_seesaw_monotonicity_and_yukawa_suppression_scaling` (l.262): (a).
  - `n70_bring_pole_ceiling_k13_k14_k15_pos_k16_neg` (l.388): (a). "D_15 > 0 > D_16" is the pair of hypotheses `hw15`, `hw16` rewritten (l.428–435).
  - `option_a_gauge_hierarchy_vs_low_m4c` (l.444): (a); first conjunct `MR ≤ MU` is hypothesis `hRltU` weakened.
  - `f6OptionASeesawPremise_nonempty` (l.522): conditional. Builds a term with toy values (`v := 1, MR := 2, MU := 4, piVal := 1`) given a ring containing inverses and a q in the window. Shows consistency only.
  - `f6_option_a_seesaw_and_yukawa_master_bridge` (l.600): (c). Ninth conjunct `P.MR ≤ P.MU` is field `hRltU`.
  - Premise fields (l.480–518): 20 scalars; `hw15`, `hw16` (q lies in the k=15 window), `hSeesaw`, `hDouble`, `hF3`, `hSplit`, `hDI`, `hSph`, orderings. `cBtau` is carried but unused.
- **Not proved but claimed:** Yukawa unification itself; the seesaw relation, the d=5 double seesaw, the neutrino splitting ratio and the leptogenesis bound are all premise fields; the placement of q in the k = 15 window is a premise field; no mass or splitting value is derived. Docstring l.471–478 says these are open, which is accurate.
- **Producer:** **EMPIRICAL-INPUT** (with a selected arm reported in prose, and partial circularity for m_τ and m_t). The header's "experimental anchors used ONLY for gauge boundary evolution & diagnostic residual reporting" (l.587–588) concedes the point: measured values feed the model path.

  | class | line | what | quote |
  |---|---|---|---|
  | measured in model | 589 | Fermi-constant vev used in every mass and seesaw formula (l.696–705) | `v_phys = from_str("246.21965")` |
  | measured in model | 591–593, 595 | PDG m_t, m_b, m_τ, α_s set running endpoints and conversion factors (l.603–607, 632, 660) | `mt_ref = from_str("172.57")`, `as_mz = from_str("0.1180")` |
  | measured in model | 610–619 | Full SM MS-bar state at m_t (Buttazzo et al.), including measured y_t, y_b, y_τ, λ. It is run up to give `gU_k` (l.660–671), and `y_t(M_U) = cfac * gU_k` (l.674) is the boundary of every "prediction". | `st_mt_ref = [from_str("0.35830"), from_str("0.64779"), from_str("1.1666"), from_str("0.93690"), …]` |
  | circular (m_τ) | 620, 698 | the τ conversion factor is built from measured m_τ, then used to output "m_τ pole" | `r_qed_tau = st_mt_ref[5] / ytau_pole_ref` |
  | circular (m_t, weak) | 667, 674, 696 | measured y_t seeds y_ν in the run-up that fixes g_U; K_t uses α_s(m_t measured) | `…, st_mr_ref[5], st_mr_ref[3]],` |
  | unexplained literals | 627–628 | unification and right-handed scales as bare decimal exponents | `M_U_2L = pow_fn(ten, from_str("16.0254"))`, `M_R_2L = pow_fn(ten, from_str("11.0142"))` |
  | literal | 599 | sphaleron/entropy factor | `d_SM = q_rat(3612, 371063)` |
  | arm menu | 647–651, 658 | 3 boundaries × 3 rungs = 9 arms | `("g_U_over_sqrt2", q_rat(1) / sqrt2)` |
  | arm menu, best reported | 773–778, 1201–1208 | 4 heavy-mass arms; rel. error on m_ν3: −42.7%, +147%, **+11.3%**, −61.5% (witness). The +11% arm is named "viable_f6_resolution_path". | `("d5_2L_MR_over_Lam15", M_N3_2L_Lam15)` |
  | measured in "required" column | 596, 709–710 | NuFIT splitting solves for M_N3 (reported as diagnostic) | `MN3_req_GeV = (mD_GeV * mD_GeV) / m3_nf_GeV` |
  | file read | 47–49 | M_Z read from another witness at import time | `"MZ_qou_onshell_GeV_85dps"` |
  | claim check | 1136–1139 | `fitted_parameters: 0`, `selected: "none"`, "zero-PDG-Yukawa": **not true of the code path**. No assertion reads a measured value (l.1060–1133), which is the only sense in which the claim holds. | — |

  Witness numbers: the nine strict Option-A arms give m_t = 162–191 GeV (−5.9% to +10.9%), m_b(m_b) = 4.10–5.56 GeV, m_τ = 1.08–1.42 GeV, m_ν3 = 16–539 eV (measured 0.05 eV). So Option A as stated fails by 3–4 orders of magnitude on neutrinos; only the hand-built suppressed arm lands near.
- **Wiring:** not in ACCURACY.md or any paper block. But the witness **is consumed downstream**: `computations/probes/neutrino_scale_running/probe.py` l.108–109 reads the selected arm `d5_2L_MR_over_Lam15` and labels it "predictions_chapter_arm" ("The predictions chapter uses another seesaw arm", l.106); `computations/standard_model/f3_f6_neutrino_mass_scale_triad_probe.py` l.302 also reads this witness. Neither of those witnesses is in ACCURACY.md today.
- **Confidence:** high. Could not determine: whether a paper block quotes the 55.8 meV number by value; the provenance of 10^16.0254 and 10^11.0142 (seven other producers share the literals).

#### QOU.StandardModel.N70BringTowerCeilingAndMajoranaParityBridge  (PR 19323)

- **Claim:** For root N70: the Bring denominators D_k(q) have a strictly descending ladder of critical roots; at q_0 the ceiling is k = 15 ("+0.884 ppm" margin); a Majorana "bilinear doubling" forces even k_R = 2m and hence k_R = 14; CPT alone does not exclude k = 15 (l.14–60).
- **Lean:** 7 public theorems: 4 (a), 1 (b), 1 (a) on a hypothesised sequence, 1 (c)/(d) capstone. Premise `N70MajoranaOptionAPremise` (l.540, a `Prop`-valued structure), no instance or term anywhere. No sorry. Imports two sibling bridges (`F2F6BringCeilingAndDoubletSeesaw`, `QouQk25KR14F19ReconciliationBridge`) which I only grepped (no sorry/axiom), not read.
  - `n70_bring_denom_sweedler_factorization_and_low_rung_polynomials` (l.87): (a). `D_{n+1} = 1 − (q²−1) q^n`; roots for k = 1,2,3 are `q² = 2`, `q³−q−1 = 0`, `q⁴−q²−1 = 0`.
  - `n70_majorana_bilinear_bar_parity_dichotomy` (l.131): (a). From `AR·w^m = MZ` and `MR·MZ = AR²` gets `MZ·(MR·w^{2m} − MZ) = 0`; parity identities of `(qi²−1)^k`.
  - `n70_bring_critical_root_strict_antitonicity` (l.248): (a). Genuine monotonicity argument.
  - `n70_nuclear_magic_chamber_and_calibration_stability_separation` (l.353): (b). Sign of D_k at seven rational points, by `norm_num` on integers up to (10⁶)¹⁷ — about 100 digits; this is kernel arithmetic, not `decide`. The brackets 1.11493/1.11494, 1.109979/1.109980, 1.10550/1.10551 are brackets of algebraic roots (mathematics). The point 1.11793 is the upper edge of the "7/7 nuclear magic chamber (1.10417, 1.11793)" imported from PR 19278 — a number obtained from matching the seven measured magic numbers. The header's "0 empirical literals" (l.18) is therefore not accurate for this one literal.
  - `n70_optionA_consistent_hierarchy_all_rungs_12_to_16` (l.404): (a) on an assumed sequence. Hypothesis `44·LUV k = C − 109·k·dLS` (l.406) is the whole one-loop model; hypothesis `0 < LUV 16` gives positivity for all k ≤ 16 by monotonicity.
  - `n70_typeI_and_d5_seesaw_per_rung_scaling` (l.442): (a).
  - `n70_bring_tower_and_majorana_parity_capstone` (l.562): (c) and in substance (d). Conclusions `kR = 2m ∧ kR = 14 ∧ m = 7`. Fields used: `rung_lock : MR·w^kR = MZ`, `half_rung_amplitude`, `majorana_bilinear_square` (together force kR = 2m); `n70_pole_safe : 0 < D_kR`; `maximal_even_termination : ∀ j, 0 < D_{2j} → 2j ≤ kR`; windows `hw14`, `hw16`. The last two fields say "kR is pole-safe and at least every pole-safe even rung", i.e. kR is the largest pole-safe even rung, which is the conclusion kR = 14 once the window is given.
- **Not proved but claimed:** that the right-handed scale is a Sweedler rung at all (`rung_lock`); that the Majorana mass is a bilinear square of a half-rung amplitude; that nature picks the maximal rung; that q lies in the window (r₁₆, r₁₄). So "k_R = 14" is assumed, not derived. The docstring (l.533–539, "keeping ALL THREE unproved structural targets explicitly conditional") says so. A substantive scientific caveat the file itself records: the k = 15 ceiling holds only because q_0 sits 0.88 ppm below r₁₅; that margin is a statement about the Cal_q pin, not a theorem.
- **Producer:** **UNEXPLAINED-LITERALS** (mild). The asserted path is root-finding of polynomials plus the q_0 pin; no measured value is asserted against.

  | class | line | what | quote |
  |---|---|---|---|
  | imported interval | 308–309 | magic-chamber edges as bare decimals; used in asserted `chamber_ok` (l.321–326) | `chamber_lo = mp.mpf("1.10417")`, `chamber_hi = mp.mpf("1.11793")` |
  | bare literal | 317 | q_p → q_μ shift, reported ratio only | `q_mu_shift_ppb = mp.mpf("11.614")` |
  | knife edge | 305, 324 | the headline "ceiling 15" is q_crit(15) > q_0 by 0.88 ppm | `q0_sandwich_ok = bool(roots_mp[15] > q0_mp > roots_mp[16])` |
  | measured in diagnostic | 358–359 | NuFIT √Δm² solves for m_D; declared in the docstring (l.24–26) and caveat | `mnu3_nufit_GeV = mp.mpf("0.05013e-9")` |
  | upstream values | 331–335 | M_Z, 1/α(M_Z), sin²θ_W, m_t from `derived_sm_reference_state.derived_scales` (four upstream witnesses). That module's own docstring admits "Two small measured inputs remain upstream" (hadronic vacuum polarisation; α_s thresholds). Feeds the diagnostic table and the monotonicity assertion only. | `sc = derived_scales(q0_mp, vol_4_1_at(WORK_DPS))` |
  | tautology | 388–390 | "seesaw per-rung scaling" assertion is `w^(k+1)/w^k = w` | `abs((w0_mp ** (k + 1)) / (w0_mp**k) - w0_mp) < mp.mpf("1e-110")` |
  | table | 342–379 | k_R ∈ {12..16} scan, all five reported, none chosen | — |
  | claim check | 479–480 | `selected="none"`, `fitted_parameters=0`: true of the asserted path. | — |

  Witness diagnostic worth noting: the one-loop α_s(M_Z) column is 0.171, 0.136, **0.113**, 0.097, 0.084 for k_R = 12..16, so only k_R = 14 is near the measured 0.118. That comparison is not asserted, but it is how one would pick 14.
- **Wiring:** none in ACCURACY.md / scorecard / paper blocks. Named in `docs/audits/2026-12-26-fn-master-cross-row-dag-audit.md`.
- **Confidence:** high on this file; medium on the capstone because two lemmas it uses (`f2_n70_even_rung_ceiling_k4c_le_7`, `qou_qk25_sweedler_rung_parity_vs_gauge_order_contradiction`) live in the two imported files I did not read.

#### QOU.StandardModel.F4ElectroweakPrecisionAndTrilinearBridge  (PRs 19705; 19713 closed unmerged)

- **Claim:** PR title: "1-Loop delta_1 = h_0^2/(6 pi), Trilinear Higgs lambda_3 (HL-LHC/FCC-hh), Custodial rho_0 = 1, m_W, Gamma_Z & Oblique (S, T, U) Bridge". Docstring adds a "non-circular pure-QOU (M_Z, M_W)" closure and a Z-width minimum at s = 3/8 (l.15–69).
- **Lean:** 12 theorems: 10 (a), 1 (c) capstone whose fourth conclusion is a premise field verbatim (d), 1 degenerate witness (b). Premise `F4ElectroweakPrecisionContinuumPremise` (l.777, `Prop`-valued); one term is constructed, over ℤ at q = 1 (l.823). No sorry. `by_contra` at l.325, 329, 427, 685, 751; `positivity` used.
  - `f4_unified_six_tree_to_loop_proportionality` (l.120): (a). The "lock" `π v δ₁ = m_H0 − m_0` is two hypotheses with the same 6 in them: `6·mH0 = [3]·v` (l.125) and `6·π·δ₁ = h²` (l.126), plus `[3] = 3 + h²`. It shows the two assumptions are compatible, not that δ₁ is a one-loop effect.
  - `f4_trilinear_and_quartic_self_coupling_identities` (l.169): (a). λ₃, λ₄ are defined by hypotheses (`lam3 = 6·lam·v`, …).
  - `f4_dim6_qh_potential_six_to_one_lock` (l.229): (a). Genuine: with mass, cubic and quartic given by the stated dimension-6 formulas (hypotheses l.232–234), κ₄ − 1 = 6(κ_λ − 1).
  - `f4_kappa_lambda_candidate_strict_hierarchy` (l.311): (a). Orders six candidate expressions; uses hypothesis `3 < piVal`.
  - `f4_custodial_bidoublet_rho_zero_one_and_triplet_nogo` (l.401): (a). Standard tree algebra from assumed mass formulas.
  - `f4_ew_sirlin_f1_vev_and_oblique_dr_stu_bridge` (l.453): (a). First conjunct is hypothesis `hSir` with `hA0` substituted. The Peskin–Takeuchi relation is hypothesis `hPT` (l.461).
  - `f4_veltman_top_rho_and_m_h_screening_signs` (l.553): (a). "−11 α L_H" is a linear combination of the three hypothesised one-loop formulas (l.563–565).
  - `f4_ew_precision_noncircular_qou_mz_mw_consistency` (l.627): (a)/(d). Third conclusion `MW²(MZ²−MW²)(1−Δr) = A0²·MZ²` follows from hypotheses `MW² = MZ²·cW²` and `MZ²·cW²·sW²·(1−Δr) = A0²` by substitution. "Non-circular" is in the name only; `MZ2`, `cW2`, `dr` are free variables.
  - `f4_z_boson_width_polynomial_and_three_eighths_minimum` (l.663), `f4_z_width_n_nu_step_and_neutrino_lepton_ceiling` (l.712): (a). Facts about the quadratic `960 s² − 720 s + 378` whose coefficients are definitions (l.90–100). The minimum at s = 3/8 is completing the square; its identification with a unification angle is commentary.
  - `f4_ew_precision_and_trilinear_conditional_capstone` (l.797): (c). Fourth conclusion `16·π²·v²·Δρ_t = 3·m_t²` is exactly `hPrem.continuum_veltman_top` (l.809).
  - `f4_ew_precision_nonvacuity_witness_int` (l.823): (b). Inhabits the premise at `(q, qi, π, v, …) = (1, 1, 1, 6, 3, 3, 3, 0, 24, 3)`: q = 1, π = 1, δ₁ = 0. Consistency only; the physical regime is not inhabited.
  - Premise fields (l.781–791): `q_inv`, `classical_o4_ref : 2·m0 = v`, `f4_tree_casimir_ratio : 6·mH0 = [3]·v`, `f4_one_loop_delta1 : 6·π·δ₁ = h²`, `f4_dressed_mh : mH1 = mH0·(1+δ₁)`, `continuum_veltman_top`.
- **Not proved but claimed:** The title's lead item, δ₁ = h₀²/(6π), is the premise field `f4_one_loop_delta1`. The Higgs mass ratio m_H/v = [3]_q/6 is the premise field `f4_tree_casimir_ratio`. No loop integral appears. Sirlin's relation, the Peskin–Takeuchi map, the Veltman term and the Higgs logarithms are hypotheses. m_W, Γ_Z, S, T, U have no value in Lean. Docstring Part IV (l.770–776) states this split correctly.
- **Producer:** **UNEXPLAINED-LITERALS**, and "non-circular" needs qualifying. No PDG number enters a model equation in this file (I checked every use of the comparison dict: l.394–395 for reporting, l.451–470 for pulls).

  | class | line | what | quote |
  |---|---|---|---|
  | bare formula | 349, 129–136 | vev from a cubic with hand-set q-integer product and constants | `nv_tree_a = q0 * q2_a * q4_a * q6_a * q8_a / arb(2)`; `t_ew = n_tree + arb(1) / pi`; `h_coeff = s / (arb(8) * pi)` |
  | premise as number | 369–371 | the two premise fields evaluated: m_H tree 124.903, with δ₁ 125.193 GeV (−0.06σ of PDG 125.20 ± 0.11). The 6π lands the value on the measurement; the bridge does not derive it. | `delta1_bg = h0_sq / (arb(6) * pi_a)` |
  | upstream inputs | 324–327, 346–365 | four upstream witnesses supply α, cos θ_W, sin²θ_eff, m_t, Δr, Γ_Z. Not traced in full. In the upstream chain, α_s(M_Z) appears as `0.11795000…` with a hard fallback literal `arb("0.11795")` (`electroweak_precision_mw_and_zwidth_bridge_probe.py` l.277) and m_t as 172.5135388924580000… (15 digits then zeros). | `dr_stage4a = arb(w_n12[…]["stage4a_plus_vdBH_2L_EW_r0_CHJ"]["dr"])` |
  | self-reference | 416–419 | "non-circular" M_Z is computed from Δr, and Δr was computed upstream at a model M_Z anchor of 91.0565 GeV (`n12_electroweak_torus_link_and_mw_probe.py` l.91, 607). So M_Z is an input (through Δr) and an output (91.1614 and 91.2136). No measured M_Z is involved, so the narrow claim holds; "closure" does not: three different model M_Z values coexist. | `mz_qou_stage4a = (a0_sq / (cW2_n12 * sW2_n12 * (arb(1) - dr_stage4a))).sqrt()` |
  | two arms, both reported | 416–419 | the two Δr arms straddle PDG M_Z (−0.029%, +0.028%) and give M_W 80.332 and 80.378; the upstream values for the same quantity are 80.202, 80.184, 80.240 GeV (−12.6σ, −9.7σ). None selected. | `mz_qou_analyt = …` |
  | tautological assertion | 417, 420–421, 550 | ρ₀ = 1 is asserted after defining M_W = M_Z·c_W | `mw_qou_stage4a = mz_qou_stage4a * cW_n12` |
  | candidate menu | 386–393 | six κ_λ candidates, 9/[3]² … 1+h²; one is labelled canonical in text | `("canonical_QOU_d4_custodial", "1 (canonical minimal d=4 …)", arb(1))` |
  | literature | 424, 429–433 | Veltman, Higgs-log S/T, −11αL_H: standard one-loop results, computed not fitted | `drho_top_1l = arb(3) * (m_t_pole ** 2) / (arb(16) * (pi_a ** 2) * (v_weak ** 2))` |
  | claim check | 312–314 | `selected="none"`, `fitted_parameters=0`: true of this file's code path. | — |

  "Verified" (title of 19713) means 9/9 assertions pass; all nine are identities, orderings or engine cross-checks. Γ_Z from upstream sits at −4.75σ, reported, not gated.
- **Wiring:** none in ACCURACY.md / scorecard / paper blocks. Cited by `docs/audits/2026-12-26-f4-ew-precision-mw-stu-lambda3-audit.md`.
- **Confidence:** high on Lean and on this producer; low on the upstream chain (four producers not read). Could not determine: where 6π in δ₁ comes from (an audit `2026-12-25-f1-f4-custodial-effective-action-derivation.md` exists; not read); whether upstream α_s = 0.11795 is the fallback literal or a rounded derived value.

#### QOU.Nuclear.N43N47WignerCuspDeformationAndUnbindingBridge  (PRs 19700, 19707)

- **Claim:** "Stage-T2 Wigner |N-Z| cusp, A=5/8Be unbinding, Casten mid-shell deformation & Q_beta/Q_alpha bridge"; "Non-Circular"; "zero-fit"; PR 19707's title advertises "0.235% Nuclear Binding" (docstring l.14–61).
- **Lean:** 11 theorems: 6 (a), 2 (b) by `decide`, 1 self-assuming (d), 2 (d) on definitions made to fit; master theorem aggregates. Structure `N43N47WignerDeformationUnbindingPremise` (l.456); a term **is** constructed (l.467) but only for a hypothetical arm. No sorry. `decide` at l.204 (`|1| = |1−2|` in ℤ), l.295 (13 small ℕ evaluations), l.440 (5-case Bool table): all small.
  - `wigner_casimir_identities` (l.117), `wigner_casimir_strict_hierarchy` (l.126), `wigner_nz_cusp_discontinuity` (l.156), `wigner_qbeta_and_qalpha_laws` (l.191): (a). Facts about the polynomial `D·(D+k)`, e.g. `W_k(D) − W_k(D−2) = 4(D−1) + 2k`.
  - `wigner_exact_mirror_symmetry` (l.140): (a), `|N−Z| = |Z−N|`.
  - `a5_and_be8_unbinding_and_smooth_nogo` (l.238): (d) for the two "unbinding" parts. `S_n < 0` is hypothesis `hPauli : dESO < 3·hw5 + 3·Vcent` restated through `hSn : 3·Sn = dESO − 3·hw5 − 3·Vcent` (the two are equivalent). `0 < dTet + Vcaa` is `hdTet : 0 ≤ dTet` plus `hVcaa : 0 < Vcaa`. The liquid-drop inequality (third part) is (a), under `4·aC < aS` and `5/4 < u < 4/3`.
  - `n43_seven_magic_dist_certificate` (l.290): (b). The seven magic numbers `[2, 8, 20, 28, 50, 82, 126]` are written into `magicDist` (l.279–285); the theorem checks that the distance from 2 to 2 is 0, etc.
  - `casten_P_magic_zero_mirror_and_bounds` (l.307), `casten_P_above_closure_qalpha_jump` (l.393): (a). Harmonic-mean algebra.
  - `n43_n47_structural_tradeoff_independence` (l.433): (d). Three Bool-valued functions are defined by pattern match (l.416–428) so that only `localizedWignerCluster` returns `true` on all three; the theorem reads that table back. The constructor comments carry fit scores against AME2020 ("best Q_beta (16.0%)", "lowest binding (0.24%)", l.409–413).
  - `n43_n47_premise_unique_and_nonvacuous` (l.463): (d). Same table.
  - `n43_n47_wigner_deformation_unbinding_master_theorem` (l.473): aggregation of the above under 23 hypotheses.
- **Not proved but claimed:** that ⁵He, ⁵Li and ⁸Be are unbound in the model (the inequality that makes S_n negative is a hypothesis; Q_α(⁸Be) > 0 is "Coulomb repulsion is positive"); that the seven magic numbers come out of the model (they are literals); that any arm has a Wigner cusp of the right size; that the arm `localizedWignerCluster` exists as a model — it is a name with three `true` flags, and the docstring (l.448–455) lists it as open. "Non-circular" in the pillar titles has no content in Lean.
- **Producer:** **SELECTED-INGREDIENT**. The model path takes no measured mass, but the integer k in D(D+k) and its placement are swept over six arms scored against AME2020, and the best-scoring arm is the headline and the PR title.

  | class | line | what | quote |
  |---|---|---|---|
  | arm menu scored on data | 511–518, 569–576 | six arms: k ∈ {0, 2, 4} × {bond, kinetic} + a Casten arm | `"arm_3_bond_SU4_k4": bs_y4 + kin_0 + sh_pn3 + pair_e` |
  | best reported | 764–768 | witness medians: 0.759%, 0.434%, **0.235%**, 0.500%, 0.255%, 0.414%; the 0.235 arm is the headline and the title of PR 19707 | `"slashes 2,542-nuclide median binding error nearly in half to 0.235%"` |
  | trade-off | 769–770 | the same arm is worst on Q_β (23.8% vs 16.0% for k = 0); reported honestly | `"16.04% (k=0) -> 18.18% (k=2) -> 23.83% (k=4)"` |
  | measured pattern in model | 60, 121–141, 564 | the seven magic numbers as a literal tuple; they enter the model energy of arm 6 through the Casten term (and the asserted "Casten P = 0 at magic closures", l.687) | `SEVEN_MAGIC: tuple[int, ...] = (2, 8, 20, 28, 50, 82, 126)` |
  | imported phenomenology | 564 | Casten N_pN_n scheme (an empirical systematics, 1985) with coefficient set to `b_like` | `b_like_a * casten_p_arb(z, n)` |
  | imported phenomenology | 329–332, 388–389 | Walecka QHD-I saturation, Hermite–Strutinsky shell correction, Nilsson-type deformed tables from `base_rmf` (not read) | `base_rmf._solve_walecka_qhd1_95dps(m_n_avg, kf_mev, a_vol_inf)` |
  | bare constants | 304, 317, 388 | nearest-neighbour distance 3/2 pion Compton lengths; oscillator prefactor; a 6/5 argument | `d_nn_fm = (three / two) * lbar_pi`; `(five / four) * … * mp.cbrt(three / two)`; `six / five` |
  | bare constants | 321–328, 370, 548–550 | volume-term weights 6, 4, 2, ½, 3/2, 1/6; a 2/3 on the octahedral term; powers u, u², u⁴ | `+ (three / two) * w_hinge + (one / six) * w_oct` |
  | bare constant | 566–567 | pairing term of the textbook ±δ/√A form with strength 3·w_tet | `pair_e = half_a * flint.arb(p_sgn) * (three_a * w_tet_a) * inv_sq` |
  | special-casing | 502–508, 525–530 | A ≤ 4 nuclei bypass the general formula with hand-written bond counts | `(2, 2): four_a * b_pn_a + two_a * b_like_a + four_a * w_face_a + w_tet_a` |
  | unbinding by construction | 384–386, 683–684 | Q_α(⁸Be) is defined as the α–α Coulomb energy; B(⁸Be) = 2B(⁴He) − that. Asserted positive. | `b_be8_cluster_mp = two * b_he4_mp - v_c_aa_mp` |
  | magnitude | 376–381 | S_n(⁵He) = −24.7 MeV, S_p(⁵Li) = −25.5 MeV, Q_α(⁸Be) = +1.358 MeV (witness). Measured: about −0.74 MeV, −1.97 MeV, +0.092 MeV. Signs right, sizes off by 13–34×. Not compared in the witness. | `sn_he5_pauli_mp = (d_eso_5_mp - three * hw_5_mp - three * v_cent_5_mp) / three` |
  | allowed inputs | 280, 302 | m_e (Cal_e), q_0 (Cal_q), m_π from the atlas "pred" field (Cal_π) | `m_pi = mp.mpf(master_atlas["observables"]["m_pi_pm_MeV"]["pred"])` |
  | defined constants | 298–300 | SI h, c, e: exact by definition, not measurements | `h_si = mp.mpf("6.62607015e-34")` |
  | comparison only | 392–438, 597–611 | AME2020 enters cohort selection and error medians only | `ame_entries = json.loads(base_rmf.AME_JSON.read_text(…))["entries"]` |
  | claim check | 761–762, 797–798 | `selected="none"`, `fitted_parameters=0`: true in the literal sense (no continuous parameter is tuned; no assertion picks an arm). Not true as a description of how the 0.235% headline was reached. Docstring l.22–23 "zero hardcoded empirical literals" is contradicted by l.60. | — |

  "Non-circular": binding energies are not inputs; true. AME enters only on the comparison side; true.
- **Wiring:** none in ACCURACY.md / scorecard / paper blocks (no "0.235" row in ACCURACY.md). Cited by `docs/audits/2026-12-26-n43-n47-wigner-deformation-qbeta-qalpha-audit.md`, whose table bolds the per-column best arm.
- **Confidence:** high on Lean and on this file. Could not determine: what `canted_isovector_rmf_2548_binding_collapse_probe.py` does internally (Walecka couplings, shell tables, `alpha_em_hbar_c_mev_fm`, proton/neutron masses); whether the magic numbers are derived by another N43 probe and merely restated here.

---

#### Summary

1. All six follow the known template: elementary but genuine algebra on free ring variables, then a premise structure holding the physics. None has an instance in the physical regime (F4 has one at q = 1, π = 1; N43 has one for a hypothetical arm; F6 has a conditional `Nonempty` with toy values). No `sorry`, `axiom` or `native_decide`; axiom footprint not checked.
2. In every bridge the headline physical statement is a premise field or a hypothesis: q > 1 and the Haar values (N18), Clebsch < 1 and a skew texture (Down), seesaw/leptogenesis relations and the q-window (F6), "maximal even pole-safe rung" which is k_R = 14 itself (N70), δ₁ = h²/(6π) and m_H/v = [3]_q/6 (F4), the Pauli inequality that makes A = 5 unbound and a made-to-fit truth table (N43).
3. Producers: N18 CLEAN; Down, N70 and F4 UNEXPLAINED-LITERALS; N43 SELECTED-INGREDIENT (k = 4 arm chosen by AME2020 score, magic numbers as literals); F6 EMPIRICAL-INPUT (G_F vev, PDG m_t/m_b/m_τ/α_s and the measured SM couplings at m_t drive the "predictions"; m_τ conversion calibrated on measured m_τ).
4. `selected = "none"` / "zero-fit" is literally true of the asserted code path in five of six, because no assertion ever reads a measured value; it is false for F6's model path and misleading for N43's headline. "Verified" everywhere means identities and engine cross-checks pass, not that a prediction was tested.
5. "Non-circular" holds for N43 and Down, is empty for N18, and is qualified for F4 (model M_Z enters through Δr and comes out with two other values) and F6 (measured m_τ and y_t sit upstream of the outputs).
6. None of the six is cited by ACCURACY.md, the scorecard generator, or a paper block today. One leak to watch: F6's selected seesaw arm is read by `computations/probes/neutrino_scale_running/probe.py` as the "predictions_chapter_arm". Two shims (N18, Down) point at a MathlibContrib package that is not on disk; they were reviewed from git history.


### Reviewer 3

### Review batch 2 — six "Stage-T2 bridges" merged 2026-12-26 (read-only)

Method: every Lean file and every producer read in full; witnesses read for headline numbers; audit
notes skimmed. Nothing run except `grep` and JSON reads. No Lean build was run, so "no sorry"
means "no `sorry`/`axiom`/`native_decide`/`Classical`/`instance` token in the file", not "compiles".
None of the six Lean files is an import shim; all hold their own proofs. Two import
`MathlibExt.UnitGtOneDichotomy`, which is on disk at
`folio/quantum-observable-universe/lean/MathlibExt/UnitGtOneDichotomy.lean` (not opened).

Paths: Lean under `folio/quantum-observable-universe/lean/QOU/…`, producers and witnesses under
`computations/standard_model/`. "L" = Lean line, "P" = producer line.

Theorem classes: (a) algebra/order fact on free ring variables, (b) numeric fact on literals,
(c) conditional closure unpacking a premise structure, (d) vacuous / self-assuming.

Common to all six:
- All fit the known template: elementary algebra on free variables of an ordered commutative ring,
  then one premise structure. No theorem states a value of any physical observable.
- `grep` for each premise structure name finds only its own Lean file, its audit note,
  `computations/audits/lean-axiom-field-and-mathlib-gap-audit.witness.json`, and (three cases) the
  producer/witness as a string. No `instance`. Where a term exists it is a toy algebraic witness.
- Wiring: zero hits for all six in `ACCURACY.md`, `scripts/generate-accuracy-scorecard.py` and
  `folio/**/*.md|*.ts|*.jsonld`. They are registered in `QOU.lean`, listed in
  `docs/coordination/lean-placement-plan.json` with `"why": "model vocabulary"`, and appear in the
  generic audit witnesses (`witness-provenance-audit`, `q0-anchor-consistency-audit`,
  `q0-value-drift-audit`, `derivation-chain-audit`). No scorecard row or paper block cites them.
- Every producer's assertions are algebraic identities, engine-agreement checks and sign/ordering
  checks. None compares to a measurement, which is true as claimed; it also means "all assertions
  passed" says nothing about agreement with data.

---

#### QOU.StandardModel.F18FcncMesonMixingAndLfvSuppressionBridge  (PR 19702)

- Claim: "Non-Circular Rare FCNC, Neutral Meson Mixing (ΔM_s, ΔM_d, ε_K) & LFV … Bridge" (L11);
  GIM cancellation, Pati–Salam proton stability, quartic LFV suppression at `M_4C^(7)`, MFV ratio
  locks, seesaw `μ→eγ` lock; "ZERO measured literals in model expressions" (P2, P10).
- Lean: 9 theorems + 5 private helpers: 6 algebra (a), 1 numeric on small integers (b), 1 toy
  non-emptiness (b), 1 conditional closure (c). Premise `F18FcncMesonMixingLfvPremise` (L423–443),
  no instance, one toy term. No `sorry`/axiom/`native_decide`/`Classical`; `decide` only on 7 tiny
  integer facts (L190).
  - T1 `f18_gim_tree_level_z_fcnc_exact_cancellation` (L113): (a). Hypotheses `hRe`, `hIm` are the
    off-diagonal unitarity sums = 0; conclusion `gZ * (same sum) = 0`. One `rw` from the hypothesis.
  - T2 `f18_pati_salam_3b_l_charge_conservation_and_proton_stability` (L179): (b). "Proton
    stability" is `(-3 : ℤ) ≠ 0` and `(-3 + (-1) : ℤ) ≠ 0` plus `1 = 0 + 1`-type facts on charges
    written in as `let` literals.
  - T3 `f18_pati_salam_m4c_quartic_lfv_suppression_kl_bs` (L207): (a). From `4 q² < 5` and the
    ladder hypotheses `M4C7 * (q²-1)^7 = MZ` etc., `4^7 MZ < M4C7`. The rung numbers 7, 6, 13 are
    hypotheses. The "rate ratio" part is `K_KL * BR_Bs = K_Bs * BR_KL` from two definitions.
  - T4 `f18_neutral_meson_mixing_dms_dmd_and_epsk_bk_scaling` (L263): (a). The MFV formulas for
    `ΔM` and `BR` are hypotheses (`hDMs`…`hBRd`); the "golden cross-ratio" is `ring` on them.
  - T5 `f18_h2_mfv_alignment_vs_m4c_quartic_suppression` (L301): (a). `Gam_sd = 0 → C4 = 0` from
    the hypothesis `MH2² * C4 = -(Gam_sd²)`.
  - T6 `f18_seesaw_nr_lfv_mu_e_gamma_quartic_lock` (L350): (a). "Quartic lock" is the square of
    hypothesis `hEta`.
  - T7 `f18_fcnc_lfv_honest_yukawa_alignment_boundary` (L394): (a) monotonicity.
  - T8 `f18FcncMesonMixingLfvPremise_nonempty` (L448): toy term `MU := 1, MZ := (q²-1)^20, ynu := 1`.
  - T9 `f18_fcnc_meson_mixing_and_lfv_master_bridge` (L485): (c).
  - Premise fields: `q MZ MH2 M4C6 M4C7 MR MU eta v ynu`, `hlo : 1 < q`, `hhi : 4*q^2 < 5`,
    `hMU`, `hStepU6 : MU*(q²-1)^6 = MR`, `hStep7R`, `hStep67`, `hStep5`, `hStep2`, `hEta`.
- Not proved but claimed: that the model has a leptoquark at rung 7, a doublet at rung 2 and a
  seesaw scale at rung 14 (all are the `hStep*` fields; the header itself says `k_H = 2` is "the
  display row … not a selection: `k_H` is a free named integer that no structural route fixes",
  L16–18); that quark mixing is unitary and MFV holds (T1/T4 hypotheses); any value or bound for
  `ΔM_s`, `ΔM_d`, `ε_K`, `BR(K_L→μe)`, `BR(μ→eγ)`, `BR(B_s→μμ)`; proton stability beyond the
  arithmetic of three assigned charges.
- Producer: **EMPIRICAL-INPUT** (in a benchmark block, not in an assertion).

  | class | line | what | quote |
  |---|---|---|---|
  | measured literal in model block | P223–230 | rounded PDG/lattice B-meson masses, decay constants, bag parameters, lifetimes feed `dms_dmd_ratio`, `br_bs_bd_ratio`, written to the witness as `Delta_Ms_over_Delta_Md_bench` = 125.24 | `M_Bs_b = q_rat(537, 100)`, `f_Bs_b = q_rat(23, 100)`, `tau_Bs_b = q_rat(151, 100)` |
  | measured literal | P246 | `v/M_Z ≈ 246/91.2` | `v_over_MZ = q_rat(27, 10)` |
  | measured literal | P250 | fine-structure constant | `alpha_b = q_rat(1, 137)` |
  | unexplained literal | P221–222 | arbitrary short-distance constants | `K_SD_b = q_rat(7, 13)`, `Y_SD_b = q_rat(5, 19)` |
  | unexplained literal | P248 | neutrino Yukawa suppression | `ynu_supp = (h02 / q3) * q_rat(1, 2)` |
  | unexplained "CKM proxy" | P231–232 | `|V_ts|² := c_d²`, `|V_td|² := (a_d c_d)²`, comment admits a proxy | `# Exact tree-level |V_ts / V_td|^2 proxy` |
  | chosen integers | P198–202 | ladder rungs 2, 6, 7, 14, 20 | `M4C7_over_MZ = s0 ** (-7)` |
  | false header claim | P2, P10, P404–405 | "ZERO measured literals flowing into … any model expression", `"measured_literals_in_model": 0` | contradicted by P223–230, P246, P250 |
  | tautological assertions | P383, P391 | golden-ratio residual is an identity for any inputs; the five "bounds" are all `4·s0 < 1` | `res_golden_mfv < 1e-110` |
  | hard-coded prose numbers | P446–451 | verdict string carries "344.87x", "2.28e-47" as literals | `"decouples K_L -> mu e by 344.87x"` |

  `selected = "none"`: true of the assertion path (nothing is scored). "Non-circular": true, in the
  weak sense that nothing is predicted. `BR(μ→eγ) ≈ 2.28e-47` rests on `1/137`, `27/10`, `h0²/(2[3])`.
- Wiring: none (see top). Also named in `docs/audits/2026-12-26-h2-second-doublet.md`.
- Confidence: high on Lean and producer. Not determined: where rung 7 for `M_4C` comes from (the
  header mentions a "k=7 vs k=6 E871 separation", which reads as k=6 being disfavoured by the BNL
  E871 limit; I did not find the rationale in the audit note).

---

#### QOU.StandardModel.StrongCpBarInvolutionAndAlphaSBridge  (PR 19702)

- Claim: "Non-Circular Strong-CP θ̄_QCD = 0 Bar-Involution Protection … & α_s(M_Z) Structural
  Bridge" (L13); "0 empirical literals" (L18).
- Lean: 9 theorems + 2 private lemmas: 6 algebra (a), 2 numeric (b), 1 conditional closure that is
  partly self-assuming (c/d). Premise `StrongCpAndAlphaSContinuumBridgePremise` (L669–694); no
  instance; one toy term over ℤ inside T8. No `sorry`/axiom/`native_decide`/`Classical`. `decide`
  on one 20-digit integer inequality (L416–418, fine) and on small integer equalities (L561).
  - T1 `strong_cp_hermitian_det_imaginary_zero` (L197): (a). A 3×3 Hermitian array has real
    determinant. True, elementary; Hermiticity is built into `hermArray3`.
  - `strong_cp_skew_cayley_det_commRing` (L223): (a) determinant of diagonal + skew-Hermitian.
  - T2 `strong_cp_skew_cayley_det_and_dashen_exclusion` (L248): (a).
  - T3 `strong_cp_bare_theta_bar_involution_and_vafa_witten_min` (L320): (a), trivial:
    `θ = -θ → θ = 0`; `c < 1 → V0 - χ < V0 - χ c`.
  - T4 `strong_cp_jarlskog_coexistence_and_explicit_witness` (L352): (a) Vandermonde bounds + (b)
    determinant of two integer matrices `= (10, 0)`.
  - T5 `strong_cp_ellis_gaillard_12power_bound_and_n2edm_falsifier` (L431): (a). The hypotheses
    `mt ≤ 3 MW`, `50 mc ≤ MW`, `15 mb ≤ MW`, `600 ms ≤ MW`, `25000 J ≤ 1` are measured mass ratios
    and the measured Jarlskog invariant rounded into brackets. The "n2EDM falsifier" part is
    `d_rad ≤ d_ceil`, `1000 d_ceil < d_n2 < d_obs` ⟹ `1000 d_rad < d_obs` (linarith).
  - T6 `n12_n34_colour_electroweak_casimir_and_beta_bridge` (L545): (b) `3²-1 = 8`, `1+2+3 = 6`,
    `11·3 − 2 n_f` values; (a) `[3]_q = 3 + (q − q⁻¹)²`.
  - T7 `alphas_asymptotic_freedom_and_threshold_bracketing` (L586): (a). Larger β-coefficient gives
    smaller coupling, given the one-loop running relation as hypotheses `ha2/ha3/ha4`.
  - T8 `strong_cp_and_alphas_conditional_master_and_int_nonvacuity` (L702): (c), with (d) content:
    concludes `P.theta_qcd = 0` from field `htheta_odd : theta_qcd = -theta_qcd`, and
    `Im(det M_u · det M_d) = 0` from fields `hMu_im : det_Mu_im = 0`, `hMd_im : det_Md_im = 0`.
  - Premise fields: `theta_qcd det_Mu_re det_Md_re det_Mu_im det_Md_im q3 q2p2 m_p Lam0 LamB`,
    `htheta_odd`, `hMu_im`, `hMd_im`, `hMu_pos`, `hMd_pos`, `hq3_gt3`, `hq2p2_gt`, `hmp_pos`,
    `hLam0_lock : q3*Lam0 = m_p`, `hLamB_lock : q3^2*LamB = q2p2*m_p`.
- Not proved but claimed: θ̄_QCD = 0. It is assumed twice over: the bare angle is assumed odd
  (hence zero) and the mass-determinant phases are assumed zero. That the model's quark mass
  matrices are Hermitian or nearest-neighbour skew-Cayley is nowhere derived. No value of
  `α_s(M_Z)` is proved or even stated in Lean; the two "confinement scale" relations are premise
  fields. "0 empirical literals" is false for T5's brackets.
- Producer: **SELECTED-INGREDIENT**.

  | class | line | what | quote |
  |---|---|---|---|
  | chosen integer matching a measurement | P542, P545 | `M_Z/m_p` scale set to `q0^44`; comment gives the target; measured `M_Z/m_p` = 97.19 | `L_Z = ln(q_0^44) (q_0^44 ~ 97.42)` |
  | chosen integers | P545 | charm and bottom thresholds at `q0^4` (1.52), `q0^15` (4.78) vs measured `m_c/m_p` ≈ 1.35, `m_b/m_p` ≈ 4.45 | `mp.mpf(4) * ln_q0_mp, mp.mpf(15) * ln_q0_mp` |
  | hand-picked exponents | P411–413 | "pure q0" quark/W ratios built to satisfy T5's brackets, asserted by `brackets_ok` (P419–427, P482) | `r_mu_mp, r_mc_mp, r_mt_mp = h_mp**7, h_mp**3, mp.mpf(2) * q0_mp`; `j_sub_mp = (h_mp**6) / mp.mpf(3)` |
  | hand-picked toy matrices | P279–282, P308–309 | mass-array entries are arbitrary powers of `h0`, described as "zero measured inputs" (P364) | `du_mp = (h_mp**4, h_mp**2, mp.mpf(1))` |
  | unexplained literals | P438–439 | "substrate couplings" | `alpha_w_sub_mp = (h_mp**2) * mp.mpf(3) / mp.mpf(4)`; `alpha_s_sub_mp = mp.mpf(1) / (mp.mpf(3) * q3_mp)` |
  | unexplained literal | P470 | θ scale for n2EDM | `mp.mpf("1e-12") / theta_eg_corner_mp` |
  | literature import | P560–577 | standard 2-loop MS-bar Λ-expansion, n_f = 5 fixed all the way down to Λ | `# Standard MS-bar 2-loop asymptotic expansion` |
  | two arms | P567–577 | bare `Λ0 = m_p/[3]` and "Type-B" `Λ_B`; both reported, only their order asserted (P612) | `"selected": "none"` |

  Witness: `α_s` = 0.12351 (bare) and 0.12470 (Type-B) against the PDG 0.1180 ± 0.0009 held in the
  comparison block: +4.7 % and +5.7 %, about 6σ and 7σ. Neither number is compared anywhere in the
  producer, and the audit note does not state the miss in the places I searched.
  `selected = "none"`: true for the two Λ arms; not true of the path as a whole, because the scale
  exponent 44 is a selected integer. "Non-circular": `α_s(M_Z)` is not an input; `M_Z/m_p` is, via
  the 44. A third and fourth "pure QOU" `α_s(M_Z)` exist in other witnesses (0.11840 in
  `f15-f16-quark-yukawa-hierarchy`, 0.11770 in `hadron-octet-decuplet-spectrum-bridge`), so the
  repo holds four values.
- Wiring: none. Producer names `folio/meqou-empirics/predictions-and-falsifiers/n2edm-strong-cp-falsifier.md`
  as companion; that file exists but does not mention this module or witness. One bean
  (`beans/defs/qou-au3d--…dangling-lean-ref-citation-keys…`) lists the module.
- Confidence: high. Not determined: whether exponents 4/15/44 are documented elsewhere as derived
  rungs; the producer gives only the numerical target.

---

#### QOU.StandardModel.NeutrinoMassScaleZeroNuBetaBetaAndLeptogenesisBridge  (PR 19710)

- Claim: "Non-Circular Neutrino Absolute Mass Scale (Σm_ν, KATRIN m_β, 0νββ |m_ββ|) & Thermal
  Leptogenesis (M_R, Davidson–Ibarra ε_1, η_B) Bridge" (L13); PR title "k_R=14 thermal
  leptogenesis bridge".
- Lean: 8 theorems + 3 private lemmas: 6 algebra (a), 1 toy non-emptiness (b), 1 conditional
  closure (c). Premise `NeutrinoTriadAndLeptogenesisPremise` (L665–702); no instance; one toy
  term. No `sorry`/axiom/`native_decide`/`Classical`; `decide` on `28*(3*43) = 3612`,
  `79*4697 = 371063`, `14 ≠ 0`. This is the most careful file of the six: its header says "No
  theorem below takes a hypothesis read off the numerical value of q_0 or off a measured mass
  splitting" (L69–70), and that is accurate.
  - T1 `f3_rinv_cleared_identity_and_threshold` (L165): (a). `s_r` is introduced by hypothesis
    `hsr_lock : [2]² s_r = 16 h²`; the theorem rearranges it.
  - T2 `neutrino_mass_ordering_dichotomy_and_sigma_floors` (L230): (a) textbook floor on Σm.
  - T3 `katrin_effective_mass_sq_unitarity_and_ordering_lock` (L295): (a) convexity / Cauchy–Schwarz.
  - T4 `majorana_0nubb_complex_phase_envelope_and_io_strict_floor` (L390): (a) triangle
    inequalities for a sum of three phased amplitudes; the least trivial proof in the batch.
  - T5 `davidson_ibarra_ceiling_and_thermal_leptogenesis_bounds` (L549): (a), but the
    Davidson–Ibarra bound is hypothesis `hdi` and the sphaleron conversion is hypothesis `heta`;
    conclusions are their product.
  - T6 `kr14_n70_seesaw_rung_bounds` (L625): (a). Rung 14 is hypothesis `hM14`; docstring says
    "neither is selected".
  - `neutrinoTriadAndLeptogenesisPremise_nonempty` (L708): toy term (`u_i = 1/3`, masses 0, 1, 2,
    `eps_abs := 371063`), stated as "algebraic, not a physical parameter point".
  - T7 `neutrino_triad_and_leptogenesis_section3b_cond_master` (L742): (c).
  - Premise fields: `u1 u2 u3 m1 m2 m3 c1 s1 c2 s2 c3 s3 pi_val v M1 eps_abs kappa_f eta_B`,
    positivity fields, `hunit`, `hm12`, `hm23`, `hph1..3`, `hdi` (Davidson–Ibarra), `hkap_le1`,
    `heta : 371063*eta_B = 3612*eps_abs*kappa_f`.
- Not proved but claimed: an absolute mass scale. No theorem and no producer line fixes
  `m_atm` or any mass in eV; the producer normalises to `m_atm = 1` (P162, P172). The mass ordering
  is left open (both treated). The splitting ratio `Δm²_21/Δm²_31 = s_r²` is a hypothesis, not a
  derivation. "Leptogenesis bridge": the Davidson–Ibarra bound, the conversion factor and the
  washout efficiency are assumed; `η_B` is not derived.
- Producer: **UNEXPLAINED-LITERALS** (with literature imports; no measured number in the model path).

  | class | line | what | quote |
  |---|---|---|---|
  | unexplained literal | P441 | mass-ratio formula with coefficient 16 (from row F3, not derived here); gives `s_r²` = 0.029907 vs NuFIT 0.029805 in the comparison block | `sr_mp = mp.mpf(16) * (h0_mp * h0_mp) / (q2_mp * q2_mp)` |
  | unexplained literal | P455, P463 | `sin²θ13 := h0²/2` = 0.02185 vs NuFIT 0.02215 | `u3_a_mp = (h0_mp * h0_mp) / mp.mpf(2)` |
  | literature import + arm menu | P453–468 | tri-bimaximal 1/3 with two "reactor-shifted" variants; both reported and both asserted (`ok_a and ok_b`, P488) | `# Two zero-fit pure-q0 PMNS first-row weight arms (selected = "none")` |
  | arm menu | P332 | `M_1/M_3 = w^r`, r ∈ {2, 3, 4}; none asserted | `for r_exp, label in ((2, …), (3, …), (4, …))` |
  | unexplained literals | P324, P336–337, P358 | `y_3 = 1`, washout 1/100 and 1/20, `K_3 = 1/w²` | `# taking y_3 = 1, zero fit!`; `k3_bench_mp = one_mp / (w_mp * w_mp)` |
  | literature import | P319, P333 | Harvey–Turner 28/79 with SM entropy dilution; Davidson–Ibarra `3/(16π)` | `d_sm_mp = mp.mpf(3612) / mp.mpf(371063)` |
  | chosen integer | P311–312 | seesaw rung 14 (15 also reported) | `m14_over_mz_mp = one_mp / (w_mp**14)` |
  | regression-pin assertions | P256, P376–378, P449 | numeric windows around the computed values, not physics | `mp.mpf(500000000) < m14_over_mz_mp < mp.mpf(1000000000)` |
  | funnel witness literal | P210 | `m_1/m_atm = 1/12` for the cancellation example | `m1_fun_mp = mp.mpf(1) / mp.mpf(12)` |

  Witness: the six `η_B` values (3 hierarchies × 2 washout benchmarks) are 14× to 1278× the
  6.12e-10 in the comparison block. They are built from the Davidson–Ibarra *maximum* asymmetry, so
  they are ceilings, not predictions: the fair reading is "the observed value is not excluded", and
  nothing more. No arm is compared in code.
  `selected = "none"`: true. "Non-circular": true — no measured value enters; but nothing absolute
  is predicted, so there is little to be circular about.
- Wiring: none. Companion chapter `folio/meqou-empirics/predictions-and-falsifiers/juno-ordering-and-mass-triad.md`
  exists but does not cite the module or witness. A per-module QA record exists at
  `docs/audits/lean-mathlib-qa/quantum-observable-universe.lean.QOU.StandardModel.NeutrinoMassScaleZeroNuBetaBetaAndLeptogenesisBridge.json`.
- Confidence: high. Not determined: the provenance of the F3 coefficient 16 and of `h0²/2`.

---

#### QOU.Cosmology.F27N28EpochFreeJwstDesiBbnBridge  (PRs 19708; 19713 closed unmerged)

- Claim: "Non-Circular Epoch-Free Cosmology & Astrophysics Bridge (F27 + N28): JWST … Forbidden
  Quadrants, DESI Varying-q(a) Dark Energy & Atomic-Clock No-Go, and BBN (Y_p, D/H, X_f)
  Coupled-Sensitivity Algebra" (L16).
- Lean: 14 theorems: 12 algebra (a), 1 non-emptiness with a trivial term (b), 1 "capstone" that is
  a conjunction of the earlier ones under 30 explicit hypotheses (c). Premise
  `F27N28CosmicBoundaryPremise` (L722–745): only positivity of `T_CMB0 H_0 η_B G_N E_Λ` plus a free
  `u_a`; a term `ofStaticVacuum` (L749) sets everything to 1 and `u_a := 0`. No `instance`. No
  `sorry`/axiom/`native_decide`/`Classical`/`decide`.
  - T1 `jwst_quasar_1d_ray_minors_and_forbidden_quadrants` (L102): (a). Four quantities each
    defined as `constant × u` are proportional (the six "minors" are `ring`); sign statements
    follow from assumed signs `0 < E_α`, `E_p < 0`, `2 E_α < -E_p`, `0 < κ`.
  - T2 `jwst_and_21cm_ray_slope_thresholds` (L209): (a) rearrangement.
  - T3 `jwst_dual_line_cosmological_and_peculiar_redshift_cancellation` (L235): (a), `ring`:
    `(-(a+b) + κ_i u) − (-(a+b) + κ_j u) = (κ_i − κ_j) u`.
  - T4 `qbal_even_elasticity_positivity_2468` (L267), T5 `f1_electroweak_nv_tree_elasticity_strictly_gt_one`
    (L292): (a) genuine polynomial factorisations; the elasticities are introduced by hypotheses.
  - T6 `n28_palatini_curvature_golden_ratio_maximum_and_vacuum_elasticities` (L372): (a). The
    "golden-ratio maximum" is the sign of `(1 − H)(3H + 8)` for a rational function supplied by
    definition `n28KPivLogDerivNum`.
  - T7 `varying_q_friedmann_eos_and_cpl_slope_lock` (L446), T8 `desi_phantom_crossing_forces_nonmonotonic_q_turnaround`
    (L495), T9 `desi_to_atomic_clock_amplification_and_nogo_bound` (L528): (a). All consequences of
    the assumed linear relation `3(1 + w) = −E_Λ u_a`; T8 is "if `−E_Λ u` changes sign then `u` does".
  - T10 `bbn_freezeout_unit_invariance_and_elasticity_lock` (L588): (a), `3 − 4 + 1 = 0`.
  - T11 `pathway_a1_np_splitting_cancellation_amplification` (L611), T12 `bbn_helium4_differential_and_same_sign_reinforcement`
    (L652): (a). `7 r = 1` (the standard n/p ≈ 1/7) is a hypothesis in T12.
  - T13 `f27_n28_boundary_nonempty_and_rescaling` (L769): non-emptiness and "rescaling the four
    inputs gives another term" — true because the structure constrains nothing but positivity.
  - T14 `f27_n28_epoch_free_jwst_desi_bbn_capstone` (L802): (c).
- Not proved but claimed: nothing about JWST, DESI or BBN data. Assumed, not derived: that α, μ and
  the other channels depend on one modulus `q` with the stated signs; the Friedmann/Bianchi relation
  linking `w` to `d ln q/d ln a` and the existence of any vacuum-energy elasticity; the freeze-out
  law and `Y_p = 2r/(1+r)`. "Epoch-free" means these relations contain no `T_CMB0, H_0, G_N`; that
  is true of the algebra, and is a statement about what was written down.
- Producer: **SELECTED-INGREDIENT** (plus rounded measured benchmarks in a sensitivity table).

  | class | line | what | quote |
  |---|---|---|---|
  | arm chosen, others dropped | P763–766, P773–778, P1050–1051 | three α formulas (`form_a/b/c`) computed; ray slopes and the asserted windows use `form_c` only. In `master-atlas-80dps.witness.json` form_c is the best-scoring α arm (pull −0.16σ vs −2.4σ for form_b, −160σ and −3052σ for two others) | `a_c_mp, ainv_c_mp, Ea_c_mp = alpha_mp["form_c"]`; `mp.mpf(10726) < ten_k * R_21_a_mp < mp.mpf(10728)` |
  | second arm used silently | P421 | the n–p splitting uses a different α arm | `# Pathway A1 uses Bring-Schwinger Form B alpha(q)` |
  | unexplained literals | P209, P211 | α formula | `T_em = q * q9 * q10 + two / (three * pi)`; `H_hab = q2 / (eight * pi)` |
  | unexplained literals, one admitted fitted | P408–416 | proton/electron ratio; `tools/qou-substrate/python/qou_substrate/constants.py` L24 calls the constant "the fitted 12" | `N_bor = four + h**2 - three * (h**4) - h**6`; `R_p = two * R_mu * F_bor - twelve` |
  | unexplained literals | P482, P488, P496 | n–p splitting | `J_wl = i_e + (five / (q * q)) * i_m`; `D_qcd_mp = (q * q - one) ** 4`; `rec_fac = one - one / (ninety_six * q * q)` |
  | literature import | P434–479 | Walker-Loud Cottingham kernels | `# Exact Walker-Loud Cottingham kernels I_E_WL(kap), I_M_WL(kap)` |
  | unexplained literal | P309, P358 | electroweak hierarchy shift, "custodial σ = −1" branch | `T_ew = Nv_tree + one / pi` |
  | measured benchmark in model table | P1009–1015 | BBN sensitivity uses `r = 1/7`, `X_f = 1.62`, `t/τ_n = 1/4`, `|δY_p| = 0.006` (twice the PDG error); the sign of the result is asserted at P1103 | `Xf_bench = mp.mpf(162) / mp.mpf(100)`; `yp_tol_bench = mp.mpf(6) / mp.mpf(1000)` |
  | measured value shaped as "clean" | P939 | clock benchmark 1e-8; measured bound/H0 = 1.45e-8 | `eps_H_bench = mp.mpf(10) ** (-8)  # clean rational benchmark` |
  | measured numbers, comparison side (allowed) | P979–981, P990–993 | Planck `H0`, PTB clock bound, DESI `w0, wa` used only to build diagnostic rows | `eps_H_clock_exp = clk_alpha_bound / H0_yr_inv` |
  | regression pins as assertions | P1050–1051 | windows 1e-4 wide around computed slopes | see above |
  | hard-coded prose numbers | P1182–1199 | verdict string with literal values | `"R_21/alpha = 1.07270 and R_JWST/alpha = 3.40761"` |

  `selected = "none"`: false for α (form_c is read by the assertions); true for the two `M_Pl`
  normalisation arms (both asserted positive, P1100–1101). "Non-circular": the outputs are
  elasticities (logarithmic derivatives in q), not predictions of a measured number, so there is
  nothing to feed back; but they inherit every fitted or selected constant of the α, `m_p/m_e` and
  n–p formulas. The headline "> 1.1e7× optical-clock exclusion" (P30) is a statement that the
  model's own varying-q reading of DESI is ruled out by clocks, i.e. a negative result.
- Wiring: none. PR 19713 (the "consolidation") is closed unmerged; the file on main is the 864-line
  version from 19708.
- Confidence: medium-high. Not determined: provenance of each constant in the α and n–p formulas
  (they are copied from other modules; I did not audit those), and whether `form_c` was chosen
  before or after scoring.

---

#### QOU.Nuclear.ProtonRadiusAndBaryonOctetDecupletBridge  (PRs 19704, 19707)

- Claim: "Non-Circular Proton Charge Radius r_p, Strict Neutron ⟨r_n²⟩ < 0, & Full 3-Flavor Baryon
  Octet–Decuplet Mass-Splitting Bridge from Kepler-Locked R_Bor" (L8–9); producer "Zero-Fit" (P3).
- Lean: 20 theorems: 19 algebra (a) (12 are `ring` identities on the defined mass formula, 7 are
  order facts), 1 conditional closure (c). Premise `ProtonRadiusAndBaryonPremise` (L546–583); no
  instance and, unlike the other five, no non-emptiness theorem or term anywhere (the file says so,
  L545). No `sorry`/axiom/`native_decide`/`Classical`/`decide`. No copyright header.
  - `mit_1s_massless_core_rms_cleared_identity` (L106), `mit_1s_massive_core_rms_reduces_to_massless`
    (L116): (a) identities between polynomials supplied as definitions; the bag-model integral that
    yields those polynomials is not formalised.
  - `charge_radius_isoscalar_isovector_decomposition` (L126), `cloudy_bag_charge_conservation_and_isoscalar_sum`
    (L144), `finite_size_vmd_recoil_decomposition` (L155): (a), near-(d): from `r_p = core + π` and
    `r_n = −π` conclude `r_p + r_n = core`.
  - `coleman_glashow_octet_isospin_sum_rule_exact` (L243), `coleman_glashow_decuplet_isospin_and_cubic_identities`
    (L255), `sigma_isospin_deltaI2_quadratic_identity` (L270), `gmo_octet_hyperfine_defect_exact`
    (L282), `decuplet_equal_spacing_and_two_to_one_curvature_law` (L295), `sakharov_zeldovich_dgg_universal_sum_rule`
    (L317), `gmo_isospin_averaged_sos_identity` (L338): (a). All are `ring` on `baryonMass3Q`
    (L174), the 1975 constituent-quark hyperfine formula written in as a definition with the spin
    factors as integer arguments. Correct and classical; they are properties of that formula.
  - `mit_1s_massless_core_rms_strict_bounds` (L360), `neutron_charge_radius_strictly_negative_Npi`
    (L388), `neutron_charge_radius_strictly_negative_ND_su6` (L406), `kepler_locked_rBor_strictly_below_r4_core_radius`
    (L431), `gmo_and_decuplet_strict_positive_curvature_obstruction` (L446), `gmo_isospin_broken_strict_positivity`
    (L469), `octet_decuplet_strict_mass_hierarchy_from_borromean_hyperfine` (L498): (a). "⟨r_n²⟩ < 0"
    is: given hypothesis `3(1+P_N) r_n = −2 P_N (r_π − r_core)` with `P_N > 0`, `r_core < r_π`,
    then `r_n < 0`. "Kepler-locked" is `0 < G < 1 → G² x < x`.
  - `wave4_proton_radius_and_baryon_conditional_closure` (L593): (c).
  - Premise fields: `x0 R2_Bor r2_core P_N P_D r2_piN r2_piD r2_n r2_p_bare dr2_vmd dr2_recoil
    r2_p_phys M0 H mu md ms u d s`, `hx0`, `hR2`, `h_core`, `hPN`, `hPD_nonneg`, `h_su6`, `h_ext`,
    `h_range`, `h_rn`, `h_rp_bare`, `h_vmd_gt_recoil`, `h_rp_phys`, `hH`, `hs0`, `hsu`, `hms`.
- Not proved but claimed: any value of `r_p` (the Lean never mentions `R_Bor = 4 G_q ħ/(m_p c)` or
  a number); that the proton is an MIT bag of that radius with a pion cloud; the neutron radius
  formula (`h_rn`); the vector-meson and recoil terms (`h_rp_phys`, `h_vmd_gt_recoil`, stated as
  open); that baryon masses follow the hyperfine formula. The file also proves the static formula
  gives the wrong-sign Gell-Mann–Okubo defect (L446) and says a further unmodelled effect must
  reverse it (L542–543).
- Producer: **SELECTED-INGREDIENT** (with heavy literature imports).

  | class | line | what | quote |
  |---|---|---|---|
  | ingredient added after the base model missed | P706–710, P1184–1186 | bag + pion cloud gives `r_p` = 0.61–0.64 fm (−24 % to −27 %); a vector-meson term is added to reach 0.84; the verdict says so | `"Bare Cloudy-Bag r_p^{bare+pi} (~0.64..0.68 fm) honestly requires vector-meson (rho/omega) core dressing (+6/m_rho^2)"` |
  | arm menu, best sub-band reported | P673–677, P698–701, P1186 | 3 quark-mass partitions × 2 `f_π` × 2 channels. Witness, full-channel `r_p`: 0.8577, 0.9307, 0.8452, 0.8375, 0.8454, 0.8385 fm (pulls +26.6σ, +140.7σ, +7.1σ, −4.9σ, +7.3σ, −3.4σ). Verdict quotes only the last four | `"tightly brackets CODATA 2022 0.84075 +/- 0.00064 fm across [0.8376, 0.8453] fm (-0.38% to +0.54%)"` |
  | headline arm hard-wired | P1220–1226 | console summary prints one partition and one scale arm | `["arms_by_quark_mass_partition"]["mq_Mp_over_3"]` |
  | arm menu, better prescription headlined | P867–875, P1190 | 3 scales × 2 strange-mass prescriptions. Witness mean error on 7 baryons: 0.84 %, 1.77 %, 2.66 % (kaon-based) and 9.3 %, 8.0 %, 7.6 % (quark-mass-based). Verdict quotes "0.84%..2.13%"; 2.13 is not a witness value | `"to 0.84%..2.13% mean accuracy under chiral Delta_s = (m_K - m_pi)/2"` |
  | nucleon mass imposed | P890 | constituent mass set so the nucleon comes out at the input mass (N excluded from the 7) | `m_u_eff_a = (mN_avg_a + three_a * ab_a) / three_a` |
  | unexplained literals | P587, P589, P595 | axial factor; radius; Δ–N ratio | `g_cov_a = (q3_a * q3_a + one_a) / (q3_a * (q3_a - one_a))`; `mp_rbor_a = four_a * g_q_a`; `delta_m_ratio_qou_a = q5_a / (q2_a * q2_a) - one_a` |
  | unexplained literal | P699 | `f_π = (1 − 1/q0) m_p` = 92.97 MeV | `"f_pi = hbar_{q_0} M_p = (1 - q_0^{-1}) M_p"` |
  | unexplained literals | P974, P1009–1010 | electromagnetic channel weights | `c3_a = em_scale_a / arb(4)`; `c4_a = em_scale_a * (m_hat_bor_a**2) / arb(4)` |
  | literature imports | P299–345, P375–414, P417–467, P707, P714, P470–502 | MIT bag eigenvalue; cloudy-bag Bessel integrals; bag colour-magnetic integral; KSRF `m_ρ = 2√2 π f_π` and `6/m_ρ²`; SU(6) 32/25; 2-loop QCD running | `# Zero-fit KSRF vector-meson core pole` |
  | seed literal (harmless) | P304, P313 | Newton start values | `x = arb("2.0427869427")` |
  | upstream inputs not audited here | P547–552, P567–572, P809–829 | reads `m_p, m_n, m_π, m_K, α` from `master-atlas-80dps`, quark masses from `f15-f16…`, `α_s(m_c)` from `hadron-octet-decuplet-spectrum-bridge` | `w_ma["observables"]["m_k_pm_MeV"]["pred"]` |
  | dead load / inconsistent source | P809–810, P829 | loads `α_s(M_Z)` = 0.11840 from one witness, never uses it; uses `α_s(m_c)` from another whose `α_s(M_Z)` is 0.11770 | `as_mz_a = _arb_from_str(w_f15["alpha_s_MZ_qou_4loop_85dps"])` |
  | constant-true assertion | P1136–1138 | "zero fit, zero selection" asserted as a literal | `"passed": True` |
  | unreported wrong sign | P1065 | witness `M_n − M_p` = −0.221, −0.157, −0.097 MeV in the three arms (measured +1.293); not mentioned in the verdict | `"M_n_minus_M_p_MeV_85dps": _fmt_arb(mn_i - mp_i)` |

  Upstream notes (read, not audited): `m_p` and `m_π` are calibration pins (allowed). `m_K` is
  marked `is_calibration_pin: False` yet "pred" = 493.67702539 against 493.677 ± 0.013, a pull of
  0.002σ (51 ppb); agreement 500× tighter than the measurement error deserves its own look. The
  quark-mass witness reports `m_t` pole 172.63 GeV and `m_b` 4.20–4.57 GeV as "pure QOU".
  `selected = "none"`: no arm is picked in code, and the assertions read all 12 radius sub-arms
  only for the sign of `⟨r_n²⟩`; but the reported result is a hand-chosen sub-band, so the label is
  not true of what a reader is told. "Zero-fit": no parameter is numerically fitted here; the
  vector-meson term is a model choice made because the base model missed. "Non-circular": `r_p` is
  not an input, directly or through the pins — true.
- Wiring: none. Mentioned in `beans/surveys/docs-audits/2026-12-27-fcc-use-inventory.md`.
- Confidence: high on what the code does and on the witness numbers. Not determined: whether `m_K`
  and the quark masses upstream are free of measured inputs; origin of `g_cov`, `[5]/[2]² − 1`
  and `f_π = (1 − 1/q0) m_p`.

---

#### QOU.MassTheory.ChargedLeptonTriadKoideAndTauBridge  (PRs 19699, 19707)

- Claim: "Complete Charged-Lepton Triad (m_e, m_μ, m_τ): Non-Circular Koide Q = 2/3 (N5), m_τ/m_e
  & m_τ/m_μ Exact Algebra, Universal (9, 6√3) Sensitivity Lock, q-Deformed Koide Monotonicity &
  Q_piv(q) Exclusion" (L5–8).
- Lean: 8 theorems + 1 private lemma: 7 algebra (a), 1 conditional closure (c). Premise
  `ChargedLeptonTriadFlavorPremise` (L670–683); no instance, no term, no non-emptiness theorem. No
  `sorry`/axiom/`native_decide`/`Classical`/`decide`. MIT licence header where the others say
  Apache 2.0.
  - T1 `charged_lepton_koide_cone_quadratic_and_discriminant` (L87): (a). Expands the Koide
    condition into a quadratic in `√m_τ`; bound `11(s_e+s_μ) < 3 s_τ` *given* `koideQuad = 0`.
  - T2 `koide_elasticity_jacobian_and_ratio_antitilt` (L161), T3 `koide_universal_nine_to_six_sqrt3_sensitivity_lock`
    (L238): (a), genuine polynomial certificates, all under hypothesis `hP : koideQuad se sm st = 0`.
  - T4 `deformed_koide_discriminant_and_boundary_obstructions` (L324), T5 `deformed_koide_heavy_branch_strict_monotonicity`
    (L400): (a).
  - T6 `pivotal_q_koide_strict_deficit_and_h_factorization` (L480): (a). Shows the q-deformed
    candidate `Q_piv(q) = (q²+1)²/(3(q⁴+1))` is below 2/3 by more than 0.005 for `q > 1.1`. Its
    docstring carries a measured comparison: "−1,352σ from PDG 2024" (L478–479).
  - T7 `charged_lepton_flavor_residual_rank2_decomposition` (L618): (a) linear algebra given `hP`.
  - T8 `charged_lepton_triad_conditional_closure` (L689): (c).
  - Premise fields: `se sm st dMu dTau`, `hse_pos hsm_pos hst_pos`, `h14 : 14*se < sm`,
    `hheavy : 2*(se+sm) < st`, **`hkoide : koideQuad se sm st = 0`**, `hkoide_preserving`.
- Not proved but claimed: the Koide relation. `Q = 2/3` is the premise field `hkoide` and the
  hypothesis `hP` of T1(4), T2, T3, T7; the structure's own docstring says a "first-principles
  substrate mechanism producing … exact Q = 2/3" is what remains open (L665–669). No lepton mass or
  mass ratio is derived. The only thing Lean shows about the model's own candidate is that it does
  *not* give 2/3.
- Producer: **EMPIRICAL-INPUT** (measured muon mass in the model block), on top of an imported
  empirical relation selected against the model's own candidates.

  | class | line | what | quote |
  |---|---|---|---|
  | measured input outside the three calibrations | P37, P243, P253, P260, P273, P314 | `q_muon_at` is q fixed from the measured `m_μ/m_e` (`constants.py` L25–27: "The muon-anchor closed form q = 1/(1 − √(Vol/(m_μ/m_e)))"). It produces `r_mu_CODATA_anchor`, `r_tau_CODATA_koide`, `delta_mu_QOU_minus_CODATA_ppb`, written inside `pillar1_koide_triad_and_jacobian` (P504–518), not in the comparison block | `qmu_m = q_muon_at(WORK_DPS)`; `rmu_cod_m = vol_m / (hb_mu_m**2)` |
  | imported empirical relation | P272 | `m_τ` is obtained by imposing Koide's 1983 relation, found from the measured lepton masses | `st_qou_m = solve_deformed_koide_heavy_mp(mp.mpf(2), mp.mpf(3), se_m, sm_qou_m)` |
  | candidate menu scored against data | P345–356, P424–434 | ten alternative values of Q (the model's pivotal one, ±h²/3, ±ħ²/3, ±h⁴/3, ±ħ⁴/3) each given a pull against PDG `m_τ`; witness pulls from ±5.9σ to ±3099σ; the model's own `Q_piv` is −1352σ (1655.2 MeV) | `"pull_vs_PDG2024_sigma": fmt_mp((mt_report - mtau_pdg_exp) / mtau_sig_exp, 10)` |
  | verdict depends on measurement | P521 | "excluded" is a statement about PDG `m_τ`, stored as a model verdict | `"verdict": "Q_PIV_AND_ALL_O_H2_O_HB2_O_H4_O_HB4_DEFORMATIONS_STRICTLY_EXCLUDED"` |
  | unexplained literal | P259 | muon/electron ratio formula | `rmu_qou_m = vol_m / (hb_p_m**2)` |
  | calibration (allowed) | P245 | electron mass | `me_m = mp.mpf(M_E_MEV_STR)` |
  | literal in assertion (harmless) | P406, P409 | decimal bounds | `mp.mpf("0.9") < E_tau_mu_m` |

  Witness: `m_τ` = 1776.96937 MeV from the model muon ratio, 1776.96903 from the measured one, both
  +0.43σ from PDG 1776.93 ± 0.09. That is Koide's known agreement, reproduced.
  `selected = "none"`: false in substance. The audit note states the selection in plain words:
  every deformation "is decisively excluded by PDG 2024, confirming exact untwisted Q = 2/3 (N5)
  against all naive finite-q drifts" (`docs/audits/2026-12-26-charged-lepton-triad-koide-tau-audit.md`,
  §1 item 3). The value of Q is chosen by the measured `m_τ`. No assertion reads the pulls.
  "Non-circular": `m_τ` is not a literal input, but the relation used to "predict" it was found by
  fitting `(m_e, m_μ, m_τ)`, and the alternatives were rejected using `m_τ`; calling the result a
  non-circular prediction of `m_τ` is not justified. The "+211 ppb" quantities throughout are the
  gap between the model's muon ratio and the measured one, i.e. a measured input.
- Wiring: none in scorecard or paper. The producer is listed in `computations/q0_anchor_manifest.json`
  (L413).
- Confidence: high. Not determined: whether using `q_muon_at` as a diagnostic arm is covered by the
  standing "muon pin is CODATA 2022" precision ruling; under the 2026-12-01 three-calibration rule
  read literally it is a fourth empirical input in a model data block.

---

#### Summary

1. All six fit the template: 60-odd theorems that are correct, mostly elementary algebra on free ring variables, plus one premise structure each with no instance; no theorem states a value of any physical quantity, and no `sorry`, axiom, `native_decide` or `Classical` appears (not compiled by me).
2. The headline physics is assumed, not proved: θ̄ = 0 (fields `htheta_odd`, `hMu_im`, `hMd_im`), Koide Q = 2/3 (field `hkoide`), the ladder rungs 2/7/14 (`hStep*`), the neutron-radius and vector-meson terms (`h_rn`, `h_rp_phys`), Davidson–Ibarra and the sphaleron factor (`hdi`, `heta`); "absolute neutrino mass scale", "α_s(M_Z)" and "r_p" have no Lean statement at all.
3. Producers: 2 EMPIRICAL-INPUT (F18 benchmark block with PDG/lattice B-physics numbers, 1/137, 246/91; Koide with the measured muon mass), 3 SELECTED-INGREDIENT (Strong-CP exponent 44 ≈ M_Z/m_p; F27 uses the best-scoring α arm; proton radius reports 4 of 6 arms after adding a vector-meson term), 1 UNEXPLAINED-LITERALS (neutrino); none CLEAN, none strictly CIRCULAR, Koide closest to it.
4. "Zero measured literals" is false in F18; `selected = "none"` is false in substance for Koide (Q chosen by PDG m_τ over ten model candidates), F27 (form_c) and the proton-radius verdict band, and true for the neutrino producer.
5. Where the producers do yield numbers they mostly miss or are unreported: α_s = 0.1235/0.1247 (6–7σ high), r_p arms from −4.9σ to +141σ with bare −25 %, M_n − M_p wrong sign, model Koide candidate −1352σ, η_B only as ceilings 14–1278× the observed value; the only good number (m_τ, +0.43σ) is Koide's own.
6. Wiring: none of the six is cited by `ACCURACY.md`, the scorecard generator or any paper block; they are registered in `QOU.lean` and generic audit witnesses only, so today they add no fitted row to the scorecard and support no published claim.


### Reviewer 4

### Review batch 3 — six "Stage-T2 bridges" merged 2026-12-26

Read-only review. Nothing was edited, built or run (no Lean, no producer). Lean line numbers are the
on-disk files at HEAD; all six were reworked after their PR merged ("Lean symbolic in q: replace q_0
windows", "Use the general quantum integer…"), so line counts differ from the PR diffs. None of the six
Lean files is an import shim; the only non-Mathlib import is `MathlibExt.QuantumSixJ.QInt` (bridge 1),
which is on disk at `folio/quantum-observable-universe/lean/MathlibExt/QuantumSixJ/QInt.lean`.

Common facts, checked by grep on all six Lean files: no `sorry`, no `axiom`, no `native_decide`, no
`Classical`, no `instance`. `decide` appears only on small naturals/integers (noted per bridge).
All six witnesses on disk have every assertion passed (4, 5, 6, 5, 8, 5).

Theorem classes used below: (a) algebra/order on free ring variables; (b) numeric fact about
literals; (c) conditional closure that unpacks a hypothesis structure; (d) self-assuming (conclusion
is a hypothesis, or equivalent to one by a one-line identity, or true by a definition made to fit).

---

#### QOU.Gravity.N28F26BlackHoleThermoKssAndAreaSpectrumBridge  (PR 19722)

- **Claim.** Title: "non-circular N28+F26+N32 BH horizon thermo, KSS eta/s=1/(4pi), d/dG_N=0 Smarr &
  SU_q(2) area spectrum". Docstring L15-20: "Universal KSS `η/s = 1/(4π)` … `SU_q(2)`
  Quantum-Dimension Area Spectrum … 12 Certified Stage-T2 Theorems".
- **Lean.** 12 public theorems: 8 algebra/order on free variables, 2 numeric (`Int`), 1 conditional
  closure, 1 that is self-assuming in its headline conjunct; premise structure
  `N28F26BlackHoleThermoAndAreaPremise` with **no instance, no term and no `Nonempty` theorem anywhere
  in the repo**; no sorry. Fits the known template exactly.
  - T1 `schwarzschild_smarr_gn_invariance_and_kss_universal_lock` (L200): (a), but the KSS conjunct is
    (d): hypotheses `heta : 16*pi*G_N*eta_H = 1` and `hs : 4*G_N*s_H = 1` (L208-209) are the membrane
    values, and the proof of `4*G_N*(4*pi*eta_H - s_H) = 0` is `linear_combination heta - hs` (L231-232).
    Hawking temperature (`hTH`, L207) and Bekenstein–Hawking entropy (`hS`, L206) are hypotheses too.
  - T2 `schwarzschild_first_law_negative_heat_capacity_and_evaporation_law` (L252): (a). `C_BH` and
    `P_H` are introduced by hypotheses `hC`, `hP` (L264-265); the conclusions rearrange them.
  - T3 `kerr_newman_smarr_christodoulou_and_gn_free_ratios` (L326): (a). Genuine polynomial identities
    from the horizon definitions (`hkap`, `hOm`, `hPhi` are the textbook formulas, assumed).
  - T4 `kerr_extremal_bound_penrose_efficiency_and_area_theorem` (L393): (a). "Cosmic censorship
    `a ≤ M_g`" is: if two reals have sum `2M_g` and product `a²` then `a ≤ M_g` (existence of the
    horizon is assumed by `hsum`/`hprod`). The "Hawking area theorem" conjunct (L411-412) is only
    `c*(x+y) ≤ c*z ↔ x+y ≤ z` for `c > 0`; it does not prove an area theorem.
  - T5 `suq2_all_spin_bar_even_monotonicity_and_universal_area_gap` (L550): (a). The one substantive
    result: induction on `qInt` giving `[n]_q ≥ n` and a cubic lower bound for every `q > 1`.
  - T6 `suq2_low_spin_exact_h2_area_polynomials_and_f5_n64_lock` (L613): (a). The "F5 lock" conjunct
    `[2]²·w1 = [2]² - 1` is `by rw [hw1, h3_eq]` from the hypothesis `hw1` that defines `w1` (L614, L668).
  - T7 `n28_area_spectrum_barbero_immirzi_and_gn_independence_nogos` (L681): (a), trivial injectivity
    (`λ²A ≠ A` for `λ ≠ 1`). Honest content: γ and G_N are **not** fixed.
  - T8 `kss_viscosity_hierarchy_and_horizon_membrane_saturation` (L729): (d). `s_H ≤ 4π η_H` is proved
    `by linarith` from `hmem : 4*pi*eta_H = s_H` (L733, L747); the fluid inequality is the hypothesis
    `1 < c_fluid`. No KSS bound is proved.
  - T9 `suq2_area_ratio_excess_and_horizon_cell_threshold` (L762): (a).
  - T10 `n28_f26_bh_thermo_area_spectrum_conditional_capstone` (L870): (c).
  - T11 `nonvacuous_bh_thermo_kerr_int_model` (L899): (b), `norm_num`; docstring says "not a full
    model of the premise".
  - T12 `nonvacuous_suq2_area_spectrum_int_q2` (L910): (b).
  - Premise fields (L804-860): `q qi hq hq1 pi G_N M hpi hG hM R_s A_H l_P2 S_BH T_H eta_H s_H C_BH
    hTHpos hRs hA hlP hS hTH heta hs hC M_g a J r_p r_m A_K S_K kappa T_K Om_H M_irr ha hMg hJ hsum hprod
    hle hAK hSK hkap hTK hOm hMirr gamma_BI hgam`. The area-spectrum identification
    `A² = γ²([2j+1]_q² − 1)` is **not even a field**; it exists only in the docstring (L801-803).
- **Not proved but claimed.** (i) `η/s = 1/(4π)` for anything in QOU: assumed (`heta`, `hs`).
  (ii) Hawking temperature and `S = A/4G`: assumed (`hTH`, `hS`). (iii) That a horizon's area spectrum
  is the `SU_q(2)` quantum dimension at `q = q_0`: stated nowhere as a hypothesis or conclusion.
  (iv) "N28+F26": the file contains classical GR thermodynamics identities plus `qInt` algebra; no
  statement connects them.
- **Producer: CLEAN** (no measured, fitted or selected input in any model expression; but also no
  model prediction that could be circular).

  | class | line | what | quote |
  |---|---|---|---|
  | tautology | 134-135, 142 | KSS "check" compares two definitions | `eta_H = 1 / (16 * pi_s * G_N)`, `s_H = 1 / (4 * G_N)`, then `_check_zero("kss_membrane_4pi_eta_eq_s", …)` |
  | regression bracket | 404-419 | hard-coded windows around the computed values; gate assertion 4 | `"horizon_cells_per_nat_in_452_453"` |
  | no physics link | 264-266 | "core quantities" are pure numbers independent of q_0 | `kss_dimless_fl = arb(1) / (arb(4) * pi_fl)`; `shadow_ratio_fl = arb(27).sqrt() / arb(2)` |
  | comparison only | 435-475 | EHT / LIGO / RHIC values in the boundary block, read by no assertion | `"role": "experimental_comparison_target_only"` |
  | label | 512-515 | `fitted_parameters 0`, `selected "none"`: true of the code path | — |

  The assertion name "…all_60…" matches the witness (`identities_checked = 60`).
- **Wiring.** Witness name and module name: 0 hits in `ACCURACY.md`, 0 in
  `scripts/generate-accuracy-scorecard.py`, 0 in `folio/**/*.md|*.ts`. Imported by `QOU.lean`; listed in
  `docs/coordination/lean-placement-plan.json` and audit witnesses only. Not cited by any scorecard row
  or paper block.
- **Confidence.** High on Lean and producer. Not determined: whether the `substrate_derivation_lean_module`
  pointed to at producer L517 supplies any of the missing identifications (not in scope).

---

#### QOU.StandardModel.LeptonAnomalousMagneticMomentBridge  (PR 19711)

- **Claim.** Title: "Stage-T2 non-circular lepton g-2 (a_e, a_mu, a_tau), QOU alpha(q_0) elasticity,
  EW & Sweedler UV bridge". Docstring L12-14: "proving the exact algebraic structure connecting QOU's
  zero-fit `α_EM(q_0)` … to the lepton anomalous magnetic moments".
- **Lean.** 10 numbered theorems + 2 lemmas: 9 algebra/order on free variables (one with a
  self-assuming conjunct), 1 conditional closure, 1 inhabitation by a toy witness; premise structure
  `LeptonAnomalousMagneticMomentPremise`, **no instance**, one algebraic term inside the `Nonempty`
  proof; no sorry; `decide` only for `2 ≠ 0`, `5 ≠ 0` on ℕ (L378, 427, 431, 447, 449). Fits the template.
  - T1 `universal_qed_lepton_equality_and_flavor_splitting` (L103): (a), `by ring`; says a common
    summand cancels in a difference.
  - `qed_finite_difference_and_elasticity_identities` (L125), `inverse_alpha_shift_cleared` (L140): (a).
  - T2 `qed_polynomial_exact_finite_difference_and_sub_unit_elasticity` (L166): (a) but near (d): the
    hypothesis `htan_neg : C2 + 2*C3*x + 3*C4*x^2 < 0` (L169) is the conclusion divided by `x²`
    (identity at L129-130).
  - T3 `qed_sub_unit_elasticity_on_interval` (L208): (a). Sign conditions on `C2,C3,C4` are hypotheses;
    no coefficient value is in Lean.
  - T4 `electroweak_one_loop_cleared_identity_and_custodial_minimum` (L234): (a). The 1-loop EW formula
    is three hypotheses (`he`, `hmu`, `htau`, L238-240). Last conjunct is (d): conclusion
    `6*A_Z*(1-4*s2) = 109*t_F - 3*A_Z` is `linear_combination -hGQW` (L242, L333-334).
  - T5 `electroweak_one_loop_two_sided_bound` (L341): (a).
  - T6 `hvp_hadronic_scaling_and_flavor_hierarchy_law` (L370): (a), given `hKernel` (L374), which is
    the assumed mass-squared scaling.
  - T7 `sweedler_heavy_bsm_suppression_mh2_and_m4c` (L392): (a), given `hMH2 : M_H2 * s0^2 = M_Z` and
    `hM4C : M_4C * s0^7 = M_Z` (L395).
  - T8 `lepton_flavor_tau_scaling_and_uv_sensitivity_ratio` (L438): (a).
  - T9 `lepton_anomalous_magnetic_moment_capstone` (L533): (c).
  - T10 `leptonAnomalousMagneticMomentPremise_nonempty` (L567): term with `π = v = 1`, masses
    `12, 24, 48`, `s_W² = 1/4`; docstring L565-566: "it is not a physical parameter point".
  - Premise fields (L474-527): `q s0 pi_val sqrt2 x C1..C4 GF vEW s2 M_Z M_H2 M_4C m_e m_mu m_tau
    aEW_e aEW_mu aEW_tau aHVP_e aHVP_mu δ_K C_bsm dH2 d4C` and 26 hypotheses including `hEW_e/mu/tau`,
    `hHVP_kernel`, `hMH2`, `hM4C`, `hOp_H2`, `hOp_4C`.
- **Not proved but claimed.** No value of `a_e`, `a_μ` or `a_τ`; no statement that `x = α(q_0)/π`; the
  QED coefficients enter by sign only; the 1-loop EW formula, the HVP scaling and the two heavy masses
  `M_Z/s_0²`, `M_Z/s_0⁷` are all premise fields. `a_μ` and `a_τ` are not computed anywhere (HVP is
  declared an outside input, L468-469).
- **Producer: LITERATURE-IMPORTS** (secondary: UNEXPLAINED-LITERALS). No measured value enters a model
  equation; `selected = "none"` is true of the assertion path. "Non-circular" is true in the narrow
  sense (no measured `a_ℓ` is an input) but the headline comparison is not a test of `a_e`.

  | class | line | what | quote |
  |---|---|---|---|
  | literature import | 66, 213 | 4-loop QED coefficient as a 90-digit literal | `LAPORTA_2017_A1_8_STR = "-1.9122457649…"` |
  | literature import | 191-212 | 1–3-loop QED coefficients (standard QED, not derived from QOU) | `c2 = 197/144 + π²/12 − …` |
  | phenomenological formula | 402-412 | τ mass ratio from the Koide relation imposed on (1, R_μ) | `# Koide-exact dimensionless R_tau(q_0)` |
  | unexplained literals | 98, 101 | Form-C α cubic | `q0 * _q_int_mp(9, q0) * _q_int_mp(10, q0) + mp.mpf(2) / (mp.mpf(3) * mp.pi)` |
  | unexplained literals | 139-140 | custodial cubic | `_q_int_mp(4, q0) * _q_int_mp(6, q0) * _q_int_mp(8, q0)` … `+ mp.mpf(1) / mp.pi` |
  | unexplained literals | 399 | proton ratio | `rp_q0_mp = mp.mpf(2) * rmu_q0_mp * fbor_mp - mp.mpf(12)` |
  | unexplained literals | 447 | F5 weak angle | `(9 * a_mz − 109 * t_f) / (24 * a_mz)` |
  | modelling choice | 420, 436-441 | tree M_Z with `s_W² = 1/4`; all five quark thresholds placed at the proton mass | `log(rz0_over_me_mp / rp_q0_mp) - mp.mpf(5) / mp.mpf(6)` |
  | integer exponents | 475-478 | heavy masses at rungs 2 and 7 | `mz_over_me_mp / (s0_mp**2)`, `/ (s0_mp**7)` |
  | assumed coupling | 488-493 | BSM bound uses an assumed loop coupling | `# Perturbative gauge-strength upper envelope` |
  | bracket gate | 539-549, 711 | hard-coded windows gate assertion 2; two coincide with literature values | `mp.mpf(1159) < 10**6 * a_4l_mp < mp.mpf(1160)`; `mp.mpf(194) < 10**11 * a_ew_mu_mp < mp.mpf(196)` |
  | measured, comparison only | 647-655 | CODATA α and the Fan 2023 σ used only in the passive block | `codata("inverse fine-structure constant")`, `mp.mpf("1.3e-13")` |

  Two points on the headline "δa_e = 0.215 σ of Fan 2023" (audit note §1): (1) it is the QOU-vs-CODATA
  difference in α multiplied by the elasticity, not a predicted `a_e` compared with the measured `a_e`;
  CODATA's α is itself largely determined from the measured `a_e`, so this is not an independent test.
  (2) The witness's universal-core value `a_univ(q_0) = 0.00115965217560` differs from the measured
  `0.00115965218059` by 5.0e-12, about 38 σ_exp, because mass-dependent, hadronic and EW terms are
  omitted. That is expected, but it means the bridge makes no `a_e` prediction, and it reports no pull.
- **Wiring.** 0 hits in `ACCURACY.md`, scorecard generator, or `folio/**/*.md|*.ts`. `QOU.lean` import
  and audit witnesses only.
- **Confidence.** High. Not determined: whether Form-C α, the custodial cubic, `R_p` and the F5 formula
  are derived or fitted upstream (they arrive here as bare formulas).

---

#### QOU.StandardModel.ElectroweakVacuumStabilityAndH2PortalBridge  (PRs 19709 merged; 19713 closed unmerged)

- **Claim.** Title: "Non-Circular Electroweak Vacuum Stability, Top Near-Criticality & H_2 Portal
  Stabilization Bridge". Docstring L15-21: unites `λ_Pl = [3]_q²/72`, an `H_2` doublet at
  `M_Z (q²−1)^{-2} ≈ 1.691 TeV`, and a UV ladder.
- **Lean.** 8 theorems: 6 algebra/order on free variables, 1 inhabitation by a toy witness, 1
  conditional closure with a self-assuming conjunct; premise structure
  `EwVacuumStabilityH2PortalPremise`, **no instance**, one algebraic term in the `Nonempty` proof; no
  sorry. Fits the template.
  - T1 `ew_1loop_sm_quartic_beta_sign_criterion` (L129): (a); a regrouping of the textbook β-function
    polynomial (`def smBetaLamCleared8`, L64-67) and `linarith`.
  - T2 `ew_two_doublet_bfb_necessary_and_sufficient` (L159): (a). Genuine and the most substantive:
    square-root-free Deshpande–Ma boundedness, both directions.
  - T3 `ew_h2_portal_landau_pole_ceiling` (L273): (a), given the 1-loop solution as hypothesis `hLandau`.
  - T4 `ew_f4_plancherel_quartic_and_h2_to_mu_desert_span` (L300): (a). `λ_Pl` is defined by hypothesis
    `hPl` (L303); the ladder is four hypotheses `hStep20/14/7/2` (L306-309). `λ_Pl < 1/7` is only an
    `↔` with a polynomial inequality, not proved.
  - T5 `ew_h2_portal_sos_lift` (L385), T6 `ew_h2_portal_lift_strictly_monotone` (L415): (a). T6's own
    docstring: "the portal coupling is a separate input" (L413-414).
  - T7 `ewVacuumStabilityH2PortalPremise_nonempty` (L470): term with `π = 2`, `t = 8`, `λ3 = 1`,
    `y_t = 1 + 4L`; "it is not a physical parameter point" (L469).
  - T8 `ew_vacuum_stability_and_h2_portal_master_bridge` (L536): (c). The conjunct "β < 0" is obtained
    from fields `hYuk`, `hGauge` (L454-455), which are exactly the sign criterion of T1 part 3: (d).
  - Premise fields (L433-465): `q p lamPl yt g2Sq g1Sq MZ MH2 M4C MR MU lam3 lam4 lam5 pi_v tDesert
    lam3U hqp hq1 hq2 hPl hYuk hGauge hMU hStep20 hStep14 hStep7 hStep2 hl3 hpi ht hLandau hPert`.
- **Not proved but claimed.** That the electroweak vacuum is metastable in the SM branch or stabilised
  by `H_2`; that the Higgs quartic at `M_Z` is `[3]_q²/72`; that `β_λ < 0` at the physical couplings
  (fields `hYuk`, `hGauge`); the `H_2` mass (field `hStep2`; the docstring itself says `k_H` is "a free
  named integer … that no structural route fixes … `k_H = 2` is one display row", L18-20); the portal
  couplings (free).
- **Producer: EMPIRICAL-INPUT.** Four rounded measured couplings drive the model RGE and three of the
  six pass/fail assertions; the file labels them honestly in one place and denies them in another.

  | class | line | what | quote |
  |---|---|---|---|
  | measured in model | 329-335 | top Yukawa and three gauge couplings at M_Z | `# External benchmark inputs: electroweak couplings at M_Z, rounded from measurement, NOT derived from q_0.` `yt0 = q_rat(99, 100)`, `g30 = q_rat(12, 10)`, `g20 = q_rat(65, 100)`, `g10 = q_rat(36, 100)` |
  | gates on measured | 435-444, 481-503 | assertions 4-6 read results computed from those couplings | `"sm_1loop_beta_lambda_strictly_negative_at_MZ"`, `"pure_sm_branch_crosses_zero_below_MU"`, `"h2_portal_branches_stabilize…"` |
  | selected values | 330, 353-358, 437-444 | portal `λ3 ∈ {1/2, 3/4}` chosen by hand and asserted to stabilise | `# The portal values lam3 = 0.5 and 0.75 used below are illustrative choices.` Witness: `λ3 = 0.5` gives `lambda_min_across_desert = 0.0055`, i.e. just above zero |
  | contradicting labels | 2 vs 10-11; 510 | header and metadata still say no measured literal / no measurement gate | L2: `ZERO measured literals in model expressions`; L510: `"measurement_based_pass_fail_gates": 0` |
  | integer exponents | 323-326 | ladder rungs 2, 7, 14, 20 | `t_H2 = q_rat(2) * ln_s0_inv` … `t_U = q_rat(20) * ln_s0_inv` |
  | unexplained literal | 319 | quartic normalisation | `lam_Pl = (q3 * q3) / q_rat(72)` |
  | toy corner | 111-119 | "benchmark corner" with hand-picked rationals | `lam: 1/7, yt: 9/10, g2Sq: 1/2, g1Sq: 1/5` |
  | numerics | 351 | fixed 240-step RK4, no error bound (dual-engine agreement only checks arithmetic) | `n_steps = 240` |
  | comparison only | 563-585 | PDG m_H, m_t; Buttazzo et al. | `"role": "experimental_comparison_target_only"` |

  `selected = "none"` (L508, L544) is defensible for the SM-vs-portal comparison (both branches
  reported) but not for the portal values. "Non-circular" holds: neither m_H nor a stability verdict
  is an input. "Zero-fit / no empirical input" does not hold: the result is "SM running of
  `λ_Pl(q_0)` with measured `y_t, g_i`".
- **Wiring.** 0 hits in `ACCURACY.md`, scorecard generator, `folio/**/*.md|*.ts`. Mentioned in
  `docs/audits/2026-12-26-h2-second-doublet.md` and its own audit note.
- **Confidence.** High. PR 19713 (the consolidation) is recorded as closed, not merged; the on-disk
  files descend from 19709.

---

#### QOU.MassTheory.HeavyQuarkTriadAndYukawaThresholdBridge  (PRs 19706 merged; 19713 closed unmerged)

- **Claim.** Title: "Stage-T2 heavy-quark triad F11/F15/F16, QCD MS-bar->Pole, and quark Koide
  obstructions". Docstring L5-8: "Non-Circular Georgi–Jarlskog `m_b/m_τ`, `m_t/v_weak` (`y_t(q_0)`),
  `F11` `c_10 = [3]_q²` Charm Lock, Bring `H_5(q)` Jucys–Murphy Hierarchy".
- **Lean.** 9 theorems: 7 algebra/order on free variables, 1 conditional closure that is self-assuming
  for the hierarchy, 1 inhabitation by a toy witness; premise structure
  `HeavyQuarkTriadThresholdPremise`, **no instance**, one algebraic term in the `Nonempty` proof (the
  header L15 still says "zero-instance"); no sorry. Fits the template.
  - T1 `heavy_quark_f11_c10_lift_and_h5_jm_lock` (L87): (a). `jmEig q k := q^(2k) − 1` is a bare
    definition (L52); nothing about a Hecke algebra or Jucys–Murphy elements is proved. The "charm lock"
    conjunct (L95-96) rewrites the hypothesis `yb^2*yc = c10*ys^2*yt` using two more hypotheses
    `yb = ytau`, `ymu = 3*ys`: the Georgi–Jarlskog relations are assumed, inside the implication.
  - T2 `qcd_mass_anomalous_dimension_and_b_tau_amplification` (L201): (a). `0 < 33 − 2n_f` for
    `n_f ≤ 6` by `linarith`; no running, no amplification, is proved.
  - T3 `top_yukawa_jacobian_and_perturbative_ir_band` (L260): (a). `y_t² < 2` from `m_t < v`; the
    Pendleton–Ross/Hill "gap" subtracts two hypotheses.
  - T4 `qcd_msbar_to_pole_conversion_and_renormalon_hierarchy` (L357): (a). Monotonicity of
    `3 + 4a + 3Ka²`; the orderings `a_t < a_b < a_c`, `K_t < K_b < K_c` are hypotheses.
  - T5 `quark_koide_universal_five_times_gap_obstruction` (L446): (a), genuine small inequality.
  - T6 `georgi_jarlskog_down_quark_koide_sign` (L503): (a), genuine and the most substantive
    (factorisation of the defect over a ring with √3).
  - T7 `cbt_scale_invariance_and_f11_antikoide_charm_weight` (L543): (a).
  - T8 `heavy_quark_triad_conditional_closure` (L600): (c)/(d). `ms < mc < mb` is obtained from fields
    `h10_lo`, `h10_hi` (L588-589), which T2 shows are equivalent to that conclusion.
  - `heavyQuarkTriadThresholdPremise_nonempty` (L629): term with `(m_s, m_c, m_b, m_t) = (1, 2, c, 2c)`;
    "not a physical parameter point" (L627).
  - Premise fields (L565-595): `q qi v mt mb mc ms yt at_ ab ac Kt Kb Kc hinv hq1 hms hmc hmb hmt
    hmt_lt_v hyt_rel h10_lock h10_lo h10_hi hat hab hac hKt hKb hKc`.
- **Not proved but claimed.** Any quark mass or ratio; `m_b = m_τ` and `m_μ = 3 m_s` at a unification
  scale; the F11 lock `m_b² m_c = [3]_q² m_s² m_t` (field `h10_lock`); the strict hierarchy (fields);
  `y_t(q_0)`; the "Bring `H_5(q)` Jucys–Murphy" origin of `q^{2k} − 1`.
- **Producer: SELECTED-INGREDIENT.** The file reads one arm per menu from two upstream witnesses by
  hard-coded key; in each menu the key chosen is the best-scoring one against PDG, and upstream itself
  labels one of the menus "Fit". `"selected": "none"` (L528) is not true of this code path.

  | class | line | what | quote / upstream evidence |
  |---|---|---|---|
  | selected arm | 236 | top sector: 1 of 6 arms in 1 of 3 families | `w_hq["top_sector_arms"]["type_b_alpha_s_mid__NH2"]["arms"]["yt_MR_eq_gU"]` — upstream pole-mass pulls: this arm −0.19 σ; others −8.5, +14.4, +52, +44, +165 σ |
  | selected loop order | 282 | 1-loop Yukawa key taken from that arm | `top_arm["mt_msbar_mt_1loop_yuk_gev"]` — same arm at 2 loops: 178.15 GeV, +19.2 σ |
  | selected threshold | 237-239 | Pati–Salam rung k = 7, 1 of 5 thresholds | `["thresholds"]["M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"]` — upstream `arm_label`: "legacy display window k in [6, 8] (named choice F19, Fit); b-tau below M_R, excluded by restated P2" |
  | selected charm arm | 284 | 1 of 4 `c_10` candidates | `["charm_arms"]["c10_eq_qDim3_sq"]` — upstream m_c pulls at k7: +0.59 σ vs −5.2, −21.6, −142 σ |
  | named convention | 280 | α_s(M_Z) as an average of two loop orders | `scales["alpha_s_MZ_type_b_midpoint_85dps"]` — upstream: "arithmetic midpoint of the 2-loop and 4-loop upward runs: named averaging convention"; status "legacy display at the retired seed thresholds (3/4, 12/5) m_tau(q_0)", seeds for which "no derivation was ever stated" |
  | phenomenological formula | 268-276, 279 | Koide τ | `scales["m_tau_koide_bare_MeV_85dps"]` |
  | invented quantity | 368 | "up-quark mass" as `m_c²/m_t` to feed a Koide ratio | `mu_geom_m … = (mc_f11_m**2) / mt_bar_m` |
  | literature import | 116-126, 356-360 | GBGS 2-loop pole coefficient; LO running exponents | `mp.mpf(307) / mp.mpf(32) + …`; `** (mp.mpf(12) / mp.mpf(23))` |
  | gate on selected numbers | 440-451, 500-506 | the "structural" assertion is orderings of the arm-selected masses | `(Q_cbt_pole_m < Q_cbt_self_m < Q_cbt_cl9_m < two_thirds < Q_cbt_mz_m)` |
  | measured, comparison only | 45-99, 454-471 | PDG / FLAG masses used for pulls only | `"role": "Post-derivation experimental comparison target only"` |

  No measured number is typed into a model equation in this file, and the quantities compared (quark
  masses) are not inputs, so it is not circular in the strict sense. The circularity is indirect: the
  arm keys can only have been chosen by looking at the PDG pulls stored beside them. Reported pulls in
  this witness: `m_t` pole −0.19 σ, `m_c` +0.59 σ, `m_s` +2.9 σ, `m_b` −12.3 σ (PDG) / −7.0 σ (FLAG).
- **Wiring.** 0 hits in `ACCURACY.md`, scorecard generator, `folio/**/*.md|*.ts`.
- **Confidence.** High on the selection finding (read from the upstream witness on disk). Not
  determined: how the upstream producers `heavy_quark_unification_rg_probe.py` and
  `bring_curve_cp_and_heavy_quark_bridge_probe.py` compute each arm (not read).

---

#### QOU.Nuclear.N43N47F26DenseMatterRmfAndNeutronStarBridge  (PRs 19703, 19707)

- **Claim.** Title: "Non-Circular N43+N47+F26 Dense-Matter RMF EOS, (K_0, J, L), Causality c_s^2 < 1, &
  G_N-Free Dimensionless Neutron-Star Bridge". Docstring L31-33: "unconditional global causality
  `0 < P < ε` and differential sound-speed bound".
- **Lean.** 12 theorems: 9 algebra/order on free variables, 1 self-assuming (causality), 1 numeric
  (`decide` on small integers, L683), 1 conditional closure; premise structure
  `DenseMatterRmfAndNsPremise` with **no instance, no term and no `Nonempty` theorem**; no sorry.
  Fits the template.
  - T1 `qhd1_hvh_saturation_and_dirac_gap_cleared` (L133): (a). The "Hugenholtz–Van Hove theorem"
    conjunct is `P = 0 → μ = M − a → ε = ρ(M − a)` from the Euler identity; saturation is assumed.
  - T2 `qhd1_dirac_effective_mass_bounds_and_spin_orbit_lock` (L175): (a). The "N47 FCC lock" follows
    from hypotheses `hdFCC : 2*d_FCC = 3*lam_pi`, `hnFCC`, `hkF` (L185-187). A bare literal `12000`
    sits in `hcub1/hcub2` (L183-184).
  - T3 `qhd1_global_subluminal_causality_and_asymptotic_stiff_limit` (L244): (d). `0 < P` is hypothesis
    `hP_pos : eps_s < P_kin + eps_v + eps_rho` rearranged; `0 < dP` is `hdP_pos` rearranged;
    `dP < dε` is `hdkin` plus `hdes_pos` (L247-250, L265-269, all `linarith`). Nothing shows an RMF
    equation of state satisfies these hypotheses, so "unconditional" is wrong.
  - T4 `nuclear_incompressibility_k0_and_softening_theorem` (L293): (a), given the implicit-derivative
    relations as hypotheses.
  - T5 `symmetry_energy_j_and_slope_l_exact_cleared_bridge` (L357): (a).
  - T6 `symmetry_slope_linear_rho_no_go_bound` (L420): (a), trivial (`L_kin ≤ L_kin + 3J_ρ`).
  - T7 `f26_tov_chandrasekhar_g_invariance_cleared` (L460): (a). Dimensional-analysis rescaling of the
    TOV right-hand sides; no ODE is involved.
  - T8 `f26_tidal_deformability_g_invariance_and_buchdahl_bound` (L517): (a). The Buchdahl limit
    `9*C1 < 4` is a hypothesis (L532); the theorem derives a bound on Λ from it.
  - T9 `rmf_dimensionless_eos_coupling_lock` (L601): (a), unit rescaling `↔`.
  - T10 `hyperon_and_quark_softening_honest_bound` (L656): (a), trivial.
  - T11 `nonvacuity_witnesses_int` (L678): (b), `decide` on `9^5 = 59049` etc.; unrelated to the premise.
  - T12 `n43_n47_f26_dense_matter_rmf_ns_capstone` (L747): (c), with 22 further free hypotheses
    (L752-767) beyond the structure, including the causality and Buchdahl hypotheses.
  - Premise fields (L702-740): `MN Mstar kF Efstar rho0 rhos0 Csig2 Com2 Crho2 GN MCh RCh hMN_pos
    hMs_pos hMs_lt hkF_pos hEf_pos hrho_pos hCsig_pos hCom_pos hCrho_pos hGN_pos hMCh_pos hdisp hgap
    hMCh_def hRCh_def`.
- **Not proved but claimed.** `c_s² < 1` for the model's equation of state (assumed); existence or
  values of saturation, `K_0`, `J`, `L`; the FCC spacing `d = (3/2) λ_π` (hypothesis); that the RMF
  couplings come from QOU; the Buchdahl bound; any neutron-star mass. The docstring itself lists the
  open parts (L689-699).
- **Producer: LITERATURE-IMPORTS** (secondary: UNEXPLAINED-LITERALS). No measured value in a model
  equation beyond Cal_π and exact SI constants; `selected = "none"` is true (all four arms reported,
  none preferred); but the "zero-fit" couplings are calibrated to targets and two reported outputs are
  inputs echoed back.

  | class | line | what | quote |
  |---|---|---|---|
  | calibrated couplings | 383-392, 408-409 | `c_σ²`, `c_ω²` solved so that `E/A = M_N − B_sat` and `P = 0` at `n_FCC` | `ef_target = m_n - b_sat`; `c_omega_sq = v0 * (m_n * m_n) / rho0` |
  | tautological assertion | 414-415, 1010-1016 | the HVH residual is zero by that construction | `"hugenholtz_van_hove_and_high_density_euler_residual_lt_1e-85"` |
  | output = input | 417-420, 1072 | `c_ρ²` is solved from `J_sym`, then `J` is reported | `j_pot = j_sym - j_kin`; `j_tot = j_kin + j_pot` |
  | unexplained literal | 842-843 | FCC spacing fixes the saturation density `0.14827 fm⁻³` | `d_fcc_a = (flint.arb(3) / flint.arb(2)) * lam_pi_a` — the comparison block quotes the PREX-implied `0.1480` (L1149) |
  | upstream inputs | 811-822 | binding energy, symmetry energy, QMC polarizability read from two witnesses | `b_sat_s = rmf_in["B_sat_QOU_L10_bulk_MeV"]`, `j_sym_s = ns_in["J_sym_QOU_MeV"]`, `alpha_qmc_s = rmf_in["qmc_polarizability_alpha"]` |
  | literature coefficient (upstream) | `rmf_magic_numbers_n43_probe.py:554`, `neutron_star_rmf_eos_tov_probe.py:703` | bag-model polarizability coefficient 0.18 | `alpha_qmc = (flint.arb(18) / flint.arb(100)) * r_bag_touch_fm * m_nuc_pred / hc_mev_fm` |
  | arm menu, none selected | 318-333, 824-829 | four scalar-field maps; results span `K_0 = 229 … 573 MeV`, `M_max/M_Ch = 0.99 … 1.63` | `("walecka_qhd1_qou_rho", "linear"), ("exp_nonlinear_qou_rho", "exp"), ("qmc_bag_qou_rho", "qmc"), ("zm1_nonlinear_qou_rho", "zm1")` |
  | literature models | 261-315, 597-731 | Walecka/ZM/QMC mean-field forms; Hinderer tidal ODE | `# Hinderer (2008) exact F(r) and Q(r)` |
  | modelling choices | 519, 582-586, 628-634 | electrons only, no muons, no crust; power-law extrapolation below the table | `(ultra-relativistic electrons)` |
  | gate on numerics | 905-913, 1026-1031 | causality is checked numerically at 7 densities per arm, not proved | `for mult in (1, 2, 3, 4, 6, 8, 12)` |
  | allowed inputs | 97-107, 819, 835 | exact SI ħc; `m_π = 139.57039` (Cal_π); predicted `m_p, m_n` | `m_pi_s = rmf_in["m_pi_MeV"]` |
  | measured, comparison only | 1137-1179 | PREX-2, ISGMR, NICER, GW170817 | `"role": "experimental_comparison_target_only"` |

  "Non-circular": no measured `K_0`, `L`, mass or radius is an input. But because four arms give
  `K_0` between 229 and 573 MeV, the bridge predicts no `K_0`, `L` or `M_max`; and `J` and `B_sat`
  are inputs returned as outputs.
- **Wiring.** 0 hits in `ACCURACY.md`, scorecard generator, `folio/**/*.md|*.ts`. Module named in
  `beans/surveys/docs-audits/2026-12-27-fcc-use-inventory.md`.
- **Confidence.** High on the Lean and on this producer. Not determined: whether upstream
  `B_sat_QOU_L10_bulk` (16.62 MeV) and `J_sym_QOU` (29.29 MeV) are derived or tuned
  (`rmf_magic_numbers_n43_probe.py` and `neutron_star_rmf_eos_tov_probe.py` were only grepped).

---

#### QOU.StandardModel.F5N34N64WeinbergVolumeBulkBridge  (PRs 19698, 19702)

- **Claim.** Title: "non-circular F5 Weinberg period + N34/N64 (F8/F14) 5D volume & A4* bulk-gap
  unification bridge". Docstring L34-36: "Non-circular bare-to-`M_Z` 1-loop RG structure from `N34`'s
  `sin²θ_W^bare = 3/8` (zero fitted `M_Z`, zero fitted `sin²θ_W`)"; L43-44: custodial parity plus
  deformation "uniquely selects `(3,1)`".
- **Lean.** 11 theorems: 7 algebra/order on free variables, 1 with a "uniqueness" conjunct true by a
  definition made to fit, 2 numeric (`Int`), 1 conditional closure; premise structure
  `F5N34N64UnifiedBridgePremise` with **no instance, no term and no `Nonempty` theorem** (it would
  need `√q` and `α = q^{-1/5}`); helper structure `Joint5DVolumeCharges` has one `Int` term (L864); no
  sorry. Fits the template.
  - T1 `f5_f3_triplet_weight_and_ae_exact_unification` (L216): (a). `a_e, w_0, w_1, r_inv` are defined
    by hypotheses (L219-222); the conclusions are identities among `[2]_q, [3]_q, q − q⁻¹`.
  - T2 `f5_f3_ordered_exact_cancellation_and_bounds` (L265): (a).
  - T3 `f5_bare_to_mz_weinberg_algebraic_structure` (L325): (a). Linear algebra with the SM 1-loop
    β-coefficients as literals `123, −95, −210` (L330-332). The part that produces a weak-angle shift
    is conditional on `L = tF q qi` (L343).
  - T4 `f5_four_d_partition_uniqueness_and_nogo_catalog` (L385): (a), except the uniqueness conjunct
    (L400) which is (d): `isBosonicSO3V` is a hand-written Boolean table on a five-constructor type
    (L123-128) and the proof is `cases p … simp [isBosonicSO3V]` (L465-476). The same theorem's No-Go A
    (L402-404) and No-Go C (L412, L481-483) prove that `t_F` and `L = t_F` are **not** forced.
  - T5 `n34_f8_5d_volume_cartan_and_branch2_equivalence` (L500): (a)/(c). `8·sin²θ_W^bare = 3` follows
    from structure fields `hqnu : qnu18 = 0`, `hqe : qe18 = −18`, `hvol` (L143-145): the SU(5)-type
    charge assignment is assumed.
  - T6 `n64_f14_bulk_gap_thermal_step_and_a4star_isotropy` (L590): (a).
  - T7 `f5_n34_n64_cross_sector_exact_master_lock` (L666): (a). The "5-row lock" `4(w_1 − a_5) = a_e²`
    is `4w_1 − 3 = a_e²` with `a_5 := 3/4` supplied by hypothesis `ha5` (L670); the N34 connection is
    that the number 3/4 occurs. The weak-angle conjunct needs `hLtF : 30*tau = tF q qi` (L676).
  - T8 `n34_n64_f5_three_independence_countermodels` (L724): (a). Arithmetic variations (replace 3/4
    by 1/2 or 3/8; replace `t_F` by 4 or `[4]_q`), not independence proofs in a logical sense.
  - T9 `f5_n34_n64_conditional_capstone` (L836): (c).
  - T10 `nonvacuous_f5_n34_n64_int_classical` (L863): (b) at `q = 1`.
  - T11 `nonvacuous_f5_n34_n64_int_cleared_q2` (L879): (b); pure integer arithmetic (`4 + 21 = 25`)
    that references none of the file's definitions, so it certifies nothing about them.
  - Premise fields (L789-827): `q qi sHalf siHalf hq hq1 hs2 hsi charges a5 sw2 sCol α αi μ hα hαpos
    ha5 hsw2 hf8 hV hW hMatch ae w0 w1 rinv hae hw0 hw1 hrinv uU tau uEM hEM hLtF`.
- **Not proved but claimed.** The scale identification `30 τ = [2]_q²` (field `hLtF`, described in the
  docstring L785-786 as a premise): this single assumption is what turns `q_0` into a value of
  `sin²θ_W(M_Z)`, and the file proves it is not forced. Also assumed: the charges behind 3/8; that the
  Higgs is the `(3,1)` representation by necessity. No value of `sin²θ_W` or `M_Z` appears in Lean.
- **Producer: SELECTED-INGREDIENT** (weak form; the assertion path itself is CLEAN). No measured
  number enters a model expression and no assertion reads the comparison block, so
  `selected = "none"`, `fitted_parameters = 0` are true of the code the assertions read. The
  selection is in what the bridge is named for:

  | class | line | what | quote |
  |---|---|---|---|
  | candidate menu vs PDG | 435-457 | three candidate RG periods, each differenced against the PDG-inferred shift | `"classical_t_G_eq_4"`, `"F5_custodial_t_F_eq_q2_sq"`, `"fermionic_t_Q_eq_q4"` — witness deltas −0.221, **−0.0227**, +0.277; the adopted one (`L = t_F`, Lean `hLtF`) is the best of the three |
  | tautological assertion | 181-190, 256-259, 579-584 | "uniqueness" asserted from hand-typed Boolean flags | `{"partition": "(3,1)", …, "so3v_bosonic": True, "non_trivial_q": True, …}` |
  | bare measured literal (comparison side) | 446, 474 | α⁻¹(M_Z) typed inline, not via named inputs | `inv_aEM_mz_pdg = mp.mpf("127.951")` |
  | measured via named input (comparison side) | 445, 472, 476 | PDG weak angle and M_Z | `_NI.str("SIN2_THETA_W_MSBAR_PDG2024")` |
  | literature literals | 125-127, 435 | SM 1-loop β-coefficients and `109/24` | `u1 = uU + 123 * tau` |
  | regression bracket | 380-411 | hard-coded windows around computed values gate assertion 5 | `"tF_in_4043_4044_e_3"` |

  "Non-circular" holds in the narrow sense: neither `sin²θ_W(M_Z)` nor `M_Z` is an input to any model
  value. The assertion name "…all_63…" matches the witness (`identities_checked = 63`).
- **Wiring.** 0 hits in `ACCURACY.md`, scorecard generator, `folio/**/*.md|*.ts`. A per-module QA JSON
  exists under `docs/audits/lean-mathlib-qa/`; audit note is
  `docs/audits/2026-12-26-f5-n34-n64-noncircular-bridge.md`.
- **Confidence.** High. Not determined: whether `L = t_F` has a derivation elsewhere in the corpus
  (this file and its producer present it as a premise with two rejected alternatives).

---

#### Summary

1. **Lean.** All six fit the known template: elementary but genuine algebra/order facts on free ring variables, a `…Premise` structure, and a capstone that unpacks it. None has `sorry`, `axiom`, `native_decide`, `Classical` or an `instance`. Three premises have only a toy `Nonempty` witness the files call "not a physical parameter point" (g-2, EW vacuum, heavy quark); three have no inhabitant at all (BH/KSS, dense matter, F5/N34/N64).
2. **Titles vs proofs.** In every bridge the physical statement in the title is a hypothesis or premise field: `η/s = 1/4π` (`heta`, `hs`), `c_s² < 1` (`hdP_pos`), `β_λ < 0` (`hYuk`, `hGauge`), the quark hierarchy (`h10_lo`, `h10_hi`), the weak-angle scale law (`hLtF`), the EW/HVP/heavy-mass relations for g-2. The genuinely non-trivial Lean results are the `qInt` induction (BH T5), the two-doublet boundedness theorem (EW T2) and the Georgi–Jarlskog Koide sign (HQ T6).
3. **Producers.** One uses measured numbers in a model equation: EW vacuum runs the RGE with rounded measured `y_t, g_3, g_2, g_1` and hand-picked portal couplings, while its header and metadata still say zero measured literals and zero measurement gates. One reads best-scoring arms by hard-coded key: the heavy-quark producer picks 1 of 6 top arms, the 1-loop rather than 2-loop value, 1 of 5 thresholds (upstream label "named choice F19, Fit") and 1 of 4 charm norms, yet records `selected: "none"`.
4. **Other producers.** BH/KSS is clean but predicts nothing. F5/N34/N64 is clean on the assertion path, but the adopted `L = t_F` is the best of three candidates it differences against PDG. Dense matter and g-2 use no measured model input beyond the allowed calibrations, but import literature formulas and bare constants (`d = 3/2 λ_π`, bag coefficient 0.18 upstream, Koide τ, Laporta `C_4`, rungs 2 and 7); dense-matter couplings are solved to hit targets, so its HVH and `J` outputs are true by construction.
5. **"Non-circular".** True in the narrow sense for all six: no predicted quantity is typed in as an input. It is weakened in heavy quark (arm keys can only have been chosen from PDG pulls) and in g-2 (the "0.215 σ" headline is an α difference against CODATA, whose α is largely fixed by the measured `a_e`; no `a_e` pull is reported, and the universal-core value sits about 38 σ_exp from the measurement because the non-universal terms are omitted).
6. **Wiring.** None of the six witnesses or Lean modules is cited in `ACCURACY.md`, `scripts/generate-accuracy-scorecard.py` or any `folio/**/*.md|*.ts` block; they are reachable only through `QOU.lean`, their audit notes and audit-inventory witnesses. Not determined here: the upstream derivations of Form-C α, the custodial cubic, `B_sat`, `J_sym` and the heavy-quark arm producers.


### Reviewer 5

### Review batch 4 — PR 19314 (second half): four bridges

Read-only review at the working tree of /home/user/qou on 2026-12-30. Nothing was run (no producer, no Lean build).
Lean line numbers are for the file named in each section; producer line numbers are for the current file on disk.

**Two Lean files are now 9-line import shims.** `N28LinearizedGravitonDispersionAndCtBridge.lean` and
`QTowerSDualityAndSaddleAmplitude.lean` import `MathlibContrib.Algebra.Order.<same name>`. The `MathlibContrib` package
(lakefile.toml line 98: `litlfred/mathlib4` rev `bee7336f`, subDir `MathlibContrib`) is **not on disk**: there is no
`lean/.lake/packages` directory (only `.lake/build`) and no mathlib4 checkout anywhere on the machine. I therefore
reviewed the **last in-repo version from git history** (N28: commit `12ea2d2c5a`, 768 lines; QTower: commit `0f9ce7a45b`,
281 lines), i.e. the state just before the 2026-12-29 "Lean split" moves. The moved copies were later touched by
`f7b7520583` ("tidy MathlibContrib names"), so names in the package may differ from what is listed here; I could not
check the moved text.

Common facts for all four:
- No `sorry`, no `axiom`, no `native_decide`, no `Classical`, no `by_contra` in any of the four Lean texts. `decide` is
  used only on tiny facts (`m < n` for small naturals; nine integer-literal inequalities in DownSector line 476).
- No `instance` and no term of any of the four premise structures exists anywhere in the repo (grep over all `.lean`
  files), except the in-theorem `ℤ[√3]` toy witness of the N5 premise (see below).
- Importers: only `QOU.lean` (root import list) and, for N28, `N28StrongFieldShadowQnmAndEchoBridge.lean`.
- Wiring: none of the four witness names, producer names or Lean module names appears in `ACCURACY.md`, in
  `scripts/generate-accuracy-scorecard.py`, or in any `folio/**/*.md`, `*.ts` or `*.jsonld`. See each section.
- Witness freshness: each witness's `scriptHash` starts with the same 12 hex digits as the sha256 of the producer on
  disk; all four say `allPassed: true`. I did not re-run them.
- No audit note under `docs/audits/2026-12-2*` is dedicated to any of these four bridges. Related notes exist
  (`2026-12-25-kr14-and-f19-fit-audit.md`, `2026-12-26-charged-lepton-triad-koide-tau-audit.md`,
  `2026-12-26-pati-salam-stage.md`); I read only the head of the first.

---

#### QOU.StandardModel.N28LinearizedGravitonDispersionAndCtBridge  (PR 19314; commit 744f7e3941, refactored 504a1fde02)

- **Claim.** Commit title: "Stage-T2 Lean bridge and 115-dps probe for linearized graviton dispersion & c_T vs GW170817".
  Docstring (lines 14-74): tensor perturbations on `R_t × SU_q(2)` have two polarisations, the unscreened pivotal
  weighting `K_V` gives `c_T > 1` and is excluded by GW170817, the "Woronowicz-isotropic" operator gives `c_T² = 1`
  exactly, and lattice corrections are suppressed far below the bound. The docstring itself says N28 "remains honestly
  OPEN" (line 71).

- **Lean.** 7 public theorems: 5 algebra/order on free ring variables, 1 numeric (`ℤ` witnesses), 1 conditional closure;
  premise structure `N28InhomogeneousGravitonSolderingPremise` (5 fields), no instance; second structure
  `N28LinearizedGravitonCtPackage` is the conclusion bundle; no sorry. Fits the known template.
  - `tt_gauge_two_polarizations_and_pivotal_breathing_mixing` (182): (a). Linear algebra on a 6-tuple; "two
    polarisations" is `h22 = -h11` from the trace hypothesis.
  - `pivotal_tensor_norms_and_birefringence_ring` (234): (a). Polynomial identities in `q, qi` with `q*qi = 1`, for
    norms *defined in this file* (`sym3DoublePivotalNormSq`, line 148).
  - `pivotal_ordering_and_directional_envelope` (295): (a). Order facts for `q > 1`.
  - `woronowicz_isotropic_lichnerowicz_dispersion_hierarchy` (406): (a), but every physical input is a hypothesis:
    `hkPal : palDen H ^ 2 * kPal = kPalNum H`, `hkHS`, `hkBM` (the three curvature formulas), `homPal … homGR` (the
    dispersion relation `a²ω² = a²k² + 2k_eff`), `hcg`. It proves `k_BM < k_HS < k_Pal < 1` for those rational functions.
  - `bare_pivotal_tensor_speed_exceeds_one` (526): (a). From the hypothesis `hcT_sq : 3 * cT ^ 2 = 3 + H` it proves
    `1 < cT`. The speed law itself is assumed.
  - `a4_star_uv_dispersion_envelope_and_scale_suppression` (578): (a). The lattice bounds `hN64_lo`, `hN64_hi`, the
    shift law `hdc2 : 6 * S2 * dc2 = -(a ^ 2 * I4)` and the suppression law `hHeff : lam ^ 2 * Heff = H0 * a ^ 2` are all
    hypotheses.
  - `nonvacuity_witnesses_int` (664): (b). `simp` on small integers; shows the definitions evaluate, nothing more.
  - `n28_linearized_graviton_dispersion_and_ct_capstone` (722): (c). Repackages theorems 2-5 under 20 hypotheses plus
    the premise.
  - Premise fields (689-696): `central_metric_leading_luminality : cBareSq = 1`, `scale_ratio_pos : 0 < N`,
    `macroscopic_scale_separation : N * a ≤ lam`, `wavenumber_wavelength_bound : k * lam ≤ κ`,
    `effective_deformation_suppression : lam ^ 2 * Heff = H0 * a ^ 2`.
    The first field **is** the statement "c_T = 1 at leading order". It is also unused: `cBareSq` does not occur in
    `N28LinearizedGravitonCtPackage`, so the capstone never draws a conclusion from it.

- **Not proved but claimed.**
  1. That gravitational waves in the model travel at `c_T = 1` (the result compatible with GW170817). It is the premise
     field `cBareSq = 1`, and in the producer it is three literal strings (lines 618-620: `"leading_O_k2_cT_plus_sq": "1"`).
  2. That the macroscopic deformation is suppressed as `H_eff = H_0 (a/λ)²`. Assumed in Lean (`hHeff`) and coded
     directly in the producer (line 324).
  3. The curvature formulas for the three connections and the `A₄*` bounds: hypotheses, imported from other modules
     by name only.
  4. "Falsified by GW170817" is no Lean statement at all (the docstring says so, line 68: "Evaluation at the input `q₀`
     (no Lean)").

- **Producer: EMPIRICAL-INPUT.** Three of the six assertions are pass/fail tests against measured numbers, and two
  measured lengths sit inside model equations. Nothing is circular: the model's `c_T - 1` values are computed from `q₀`.

  | class | line | what | quote |
  |---|---|---|---|
  | measured in assertion | 282, 558-570 | GW170817 bound decides an assertion | `fl["excl_piv_avg"] > flint.arb("2.2e12")` with `excl_piv_avg = dcT_piv_avg / gw_bound` |
  | measured in assertion | 571-595 | two more assertions divide the bound by model shifts | `fl["margin_a4s_nuc_gw"] > flint.arb("1e28")`, `fl["margin_a4s_pl_gw"] > flint.arb("1e67")` |
  | measured in model equation | 303, 329-338 | CODATA Planck length used as the lattice spacing `a` | `a_pl_m = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_planck_length_m"])` then `heff_pl_gw = H * ratio_pl_gw_sq` |
  | measured in model equation | 304, 346-351 | Planck-2018 Hubble radius used as the curvature radius | `inv_kRH_sq = flint.arb(1) / ((k_gw * R_H_m) ** 2)` |
  | allowed calibration | 298-300 | Cal_π sets the "nuclear" spacing | `a_nuc_m = lambda_bar_pi_m / flint.arb(2)` |
  | unexplained literal | 300 | factor 2 in `a_nuc = ħc/(2 m_π)`, cited only as "N47" | as above |
  | unexplained literal | 253 | pivotal curvature rescale `(H+3)/3` | `k_piv_pal = (H + flint.arb(3)) * k_pal / flint.arb(3)` |
  | arm menu | 615-684 | three arms (isotropic, bare `K_V`, scale-suppressed) and two spacings (pion, Planck); the bare arm is rejected by the measured bound, the survivors are those the bound allows | `"verdict": "FALSIFIED_BY_GW170817_OVER_12_DECADES_IF_UNSCREENED"` |
  | assumed, not computed | 618-620 | the headline `c_T² = 1` is a string literal | `"leading_O_k2_cT_plus_sq": "1"` |
  | post-hoc thresholds | 562-564, 575-589 | `2.2e12`, `3.5e12`, `1.4e13`, `1e28`, `1e30`, `1e67`, `1e69`, `1e26` set just under the computed values | — |
  | false docstring line | 41 vs 43-45 | "All external measurements strictly isolated in `comparison_boundary_experimental`" is contradicted by the same docstring's "Measured inputs" paragraph and by lines 282-351 | — |

  `selected = "none"`: not true in substance. Which weighting describes gravity is decided by GW170817. `fitted_parameters
  = 0` is true (no continuous parameter is tuned). The producer's own caveat (lines 702-706) discloses the measured inputs.

- **Wiring.** Not in `ACCURACY.md`, not in the scorecard generator, not in any folio block. Mentioned in
  `docs/coordination/lean-placement-plan.json` and `docs/audits/mathlib-contrib-naming-baseline.json` (the move), and in
  bean `beans/defs/qou-tr16--measured-literal-triage-group-iii.md` line 44 (measured-literal triage list). Imported by
  `N28StrongFieldShadowQnmAndEchoBridge.lean`.

- **Confidence.** High on the producer. Medium on Lean: reviewed from git history, not from the package now imported.
  Not determined: whether `N64`'s bounds and the three curvature formulas are proved elsewhere (they enter here only as
  hypotheses).

---

#### QOU.StandardModel.N5KoideS3CirculantAndRadiativeStabilityBridge  (PR 19314)

- **Claim.** Header (lines 5-7): "Active N-Table `N5` Deep Closure — `S_3`-Circulant `Q = 2/3` Uniqueness", paired
  elasticity sum rule, "Muon +211.206 ppb Cross-Sensitivity Decoupling", QED/EW radiative audit. Producer docstring:
  "certifies … all eight Stage-T2 theorems", "ZERO measurement-based pass/fail assertions", "zero-fit".

- **Lean.** 7 public theorems (numbered 1, 2, 3, 4, 6, 7, 8; **there is no Theorem 5**): 5 algebra/order on free
  variables, 1 genuine integer result, 1 conditional closure; premise structure `N5KoideEquipartitionPremise`, no global
  instance; no sorry. Fits the template exactly.
  - `n5_s3_circulant_equipartition_and_elementary_symmetric_uniqueness` (82): (a). Five rewritings of the same quadratic
    `3C₂ - 2e₁²` and iff's between them. "Uniqueness" here means "these forms of the Koide equation are equivalent";
    nothing singles out `Q = 2/3`.
  - `n5_koide_discriminant_positivity_and_heavy_branch_uniqueness` (170): (a). Given the two Vieta roots of the Koide
    quadratic, `s3m < s2 < s3p`. Elementary and correct.
  - `n5_koide_paired_elasticity_euler_sum_rule_and_bracket` (258): (a), with `hkoide : koidePoly s1 s2 s3 = 0` as a
    hypothesis. The "sharp bracket" needs `14 * s1 < s2`, `s2 < 15 * s1`, `58 * s1 < s3`, `s3 < 60 * s1` (264-265):
    windows that are the measured `√(m_μ/m_e) ≈ 14.4` and `√(m_τ/m_e) ≈ 59.0` rounded outward. They are hypotheses on
    free variables, so no measured number is asserted, but the windows are chosen from data.
  - `n5_koide_linear_weight_sum_rule_and_1l_qed_scale_invariance` (333): (a), with
    `hkoide : 3 * casimirC2 s1 s2 s3 = 2 * symE1 s1 s2 s3 ^ 2` assumed. "1-loop QED scale invariance" is the statement
    `(W1+W2+W3)*c = 0`; no QED appears.
  - `n5_s3_phase_blindness_and_e3_cubic_separation` (396): (a). The Koide norm is hypothesis `hnorm`. The docstring
    promises a "Counterexample Separation" with `e₃ ≠ e₃'`; the theorem only proves
    `e₃ - e₃' = d1 d2 d3 - d1' d2' d3'` and exhibits no two distinct triples.
  - `n5_koide_diophantine_irrationality_over_Z` (576): genuine. No nonzero integer triple satisfies `e₁² = 6e₂`
    (mod-3 descent, `omega`/`norm_num` on residues). The best mathematics in the file; unrelated to deriving Koide.
  - `n5_honest_koide_equipartition_premise_and_nonvacuity` (663): (c)/(d). Conclusions 2-4 are algebraic restatements of
    the field `P.hequipart`; conclusion 1 builds a term of the premise from `(3 - r3, 3 + r3, 24)` with `r3² = 3`.
  - Premise fields (643-653): `s1 s2 s3 : R`, `hs1 : 0 < s1`, `hs12 : s1 < s2`, `hs23 : s2 < s3`,
    `hequipart : symE1 s1 s2 s3 ^ 2 = 6 * symE2 s1 s2 s3`. **The last field is the Koide relation itself** (it is
    equivalent to `Q = 2/3` by Theorem 1). The file says so: "Remaining open dynamical premise" (line 652).
    The `ℤ[√3]` witness shows the premise is satisfiable by *some* numbers; it says nothing about lepton masses.

- **Not proved but claimed.** That the charged leptons satisfy Koide's `Q = 2/3`. The title's "Deep Closure" and
  "`Q = 2/3` Uniqueness" read as a derivation; the Lean assumes the relation in every theorem that uses it (`hkoide`,
  `hnorm`, `hequipart`). Also not proved: the Koide phase, the "+211 ppb decoupling" (no Lean statement), and any
  radiative statement beyond a sum-to-zero identity.

- **Producer: CIRCULAR** (for the Koide statements), with LITERATURE-IMPORTS and one post-hoc window.

  | class | line | what | quote |
  |---|---|---|---|
  | circular | 160-164, 457 | `m_τ/m_e` is *defined* by solving the Koide equation from `m_μ/m_e` | `r_tau_qou_m = koide_rtau_from_rmu_mp(r_mu_qou_m)` |
  | circular | 522-526, 858-864 | the assertion "s3_circulant_equipartition…" then checks `e₁² = 6e₂` on that triple to `1e-105` | `r_e1_6e2 = track_resid((e1_m**2 - mp.mpf(6) * e2_m) / (e1_m**2))` |
  | circular | 511-512, 525 | `b² := a²/2` is set, then `2b² - a²` is asserted zero | `bsq_m = (v0_m**2) / mp.mpf(2)` then `r_circ_2bsq = …(2 * bsq_m - v0_m**2)…` |
  | circular | 569, 583 | Euler sum rule and weight sum are identities *on* the Koide surface the triple was put on | `r_euler_sum = track_resid((E_tau_mu_m + E_tau_e_m) - mp.mpf(1))` |
  | stub counted as a check | 366-367, 852-856 | "8/8 theorems, zero defects" includes a hard-coded zero for a theorem that does not exist in Lean | `defects["thm5_four_tier_hierarchy_identities"] = 0` |
  | post-hoc window | 773-778 | EW/QED hierarchy assertion uses windows fitted to the computed value | `mp.mpf(430) < dQ_ew_rel_ppb_m < mp.mpf(450)` and `ew_vs_qed_ratio_m > mp.mpf(3800)` |
  | literature import | 251-305 | one-loop EW pole-to-MS-bar shift "Hempfling & Kniehl 1995", hand-coded, not derived in the model; lepton couplings `v_l = -1/4 + s²_W`, `a_l = -1/4` | `d_Z_nu = (gZ_sq / (mp.mpf(16) * pi2)) * (…)` |
  | literature import | 633, 643, 660 | standard QED mass anomalous dimension `1 + (3/4) ln(μ²/m²)`, `γ₀ = 3α/2π` | `-(alpha0_m / pi_m) * (mp.mpf(1) + mp.mpf(3) / mp.mpf(2) * mp.log(mu_m / me_GeV_m))` |
  | inherited inputs, not audited here | 413-418, 455-481 | `m_μ/m_e`, `1/α`, `M_Z`, `v`, `sin²θ_W` are read from three other witnesses; `M_H` uses `λ = [3]_q²/72` | `v_m = mp.mpf(cal["v_weak_q0_GeV_85dps"])`, `lam_pl_m = (q3_m**2) / mp.mpf(72)` |
  | allowed calibration | 590 | Cal_e, as a bare literal rather than read from the calibration source | `me_GeV_m = mp.mpf("0.00051099895069")` |
  | comparison side (correct) | 783-828 | CODATA `m_μ/m_e` and four measured `m_τ` values enter only pulls and ratios, no assertion | `r_mu_cod = mp.mpf(EXPERIMENTAL_BENCHMARKS[…]["m_mu_over_m_e"])` |

  - "ZERO measurement-based pass/fail assertions": **true**. No assertion reads a measured value.
  - "zero-fit" / `selected = "none"`: no parameter is tuned in this file, but the Koide relation is put in by hand, so
    the tau mass shown here (pull `+0.44σ` vs PDG 2024, witness `m_tau_QOU_pull_sigma`) is Koide's old prediction with
    the model's muon mass as input, not a model derivation. The witness says this under
    `honest_section_3b_cond_status` ("ACTIVE_OPEN_NARROWED_TO_IR_EQUIPARTITION_AND_PHASE").
  - "non-circular": **false** for assertions 2-6. They test consequences of `Q = 2/3` on a triple constructed to have
    `Q = 2/3`; they can only fail through arithmetic error.
  - The upstream `v = 246.2196436 GeV` agrees with the measured `246.21965` to 3 parts in 10⁸ and `M_Z = 91.0565` is
    conditional on `conj:wz-carrier-fibre-surface-mass` (per a comment in `higgs_quartic_plancherel_rg_probe.py`). That
    chain is outside this batch; it deserves its own check.
  - The witness reports `theta_K_rad = 0.22222205…` (close to 2/9). Reported only, not asserted.

- **Wiring.** Not in `ACCURACY.md`, the scorecard generator, or any folio block. Listed in
  `docs/coordination/lean-placement-plan.json` (stays in QOU) and in the measured-literal triage bean `qou-tr16`.

- **Confidence.** High. Not determined: correctness of the hand-coded Hempfling–Kniehl formula against the paper
  (the only check is its photon limit, assertion 8), and the provenance of the five inherited inputs.

---

#### QOU.StandardModel.DownSectorLRRunningAndGJBridge  (PR 19314; bean qou-qd25)

- **Claim.** Docstring (lines 12-66): exact one-loop anomalous-dimension shifts between Left–Right and Standard-Model
  running, RG invariance of `m_s/m_d`, a "universal Georgi–Jarlskog determinant lock", ordering of four Clebsch
  candidates, and a UV scale ladder. Producer: "Zero-fit … ZERO PDG/FLAG/Buttazzo inputs", `selected = "none"`.

- **Lean.** 7 theorems: 5 algebra/order on free variables (two of them are identities between *definitions written in
  this file*), 1 mixed with nine integer-literal inequalities, 1 conditional closure; premise structure
  `DownSectorLRUVMatchingPremise` (11 data fields, 6 equation fields), no instance; no sorry. Fits the template.
  - `lr_vs_sm_down_sector_anomalous_dimension_shifts_commRing` (170): (a)/(d). The anomalous dimensions are `def`s
    (lines 112-155) with the coefficients typed in; the theorem subtracts one `def` from another by `ring`. No beta
    function is derived from field content.
  - `lr_bidoublet_derived_vs_conventions_shift` (201): same kind. The docstring (lines 37-42, 143-146) records that
    "Convention 2 … was never checked against Rothstein" and "disagrees with the one-loop general formula". The row
    labelled "derived" (`gammaBTauDiffLRBidoublet`) is also a typed-in `def`, citing a computation outside Lean.
  - `lr_vs_sm_gauge_and_convention_strict_ordering` (224): (a). Sign of those differences for positive couplings.
  - `ms_md_flavor_blind_rg_invariance_and_gj_lock` (269): (a), trivially: if `ms = Rq*msUV` and `md = Rq*mdUV` then the
    ratio is unchanged; if `cGJ*ys = ymu` and `yd = cGJ*ye` then `ys*yd = ymu*ye`. **The Georgi–Jarlskog relations are
    the hypotheses `hgj_s`, `hgj_d`.**
  - `ms_md_threshold_bracket_and_four_arm_gj_ordering` (315): (a). Genuine order fact
    `q⁻⁴[3]_q < 3 < [3]_q < q⁴[3]_q` for `q > 1`, plus a two-sided bound.
  - `lr_gauge_beta_hierarchy_and_sweedler_threshold_ladder` (432): the first conjunct is (b): nine inequalities between
    integer literals (`(-420 : ℤ) < -190 ∧ …`, proved `by decide`) that are **not tied to any definition**; the docstring
    presents them as "Exact `60`-cleared gauge beta slopes". The rest is (a): if `w^k * M_k = M_Z` with `0 < w < 1` then
    the `M_k` increase, and `M7² = MZ*M14`. The exponents 6, 7, 8, 14 are in the hypotheses.
  - `down_sector_lr_premise_closure_and_non_redundancy` (523): (c). Unpacks the premise into theorem 4; the
    "non-redundancy" part is `c1 ≠ c2 → Rq*(c1*ye) ≠ Rq*(c2*ye)`.
  - Premise fields (493-510): data `Rq Rl cGJ ys yd ymu ye msIR mdIR mmuIR meIR`; equations
    `gj_strange_lock : cGJ * ys = ymu`, `gj_down_lock : yd = cGJ * ye`, `transport_s : msIR = Rq * ys`,
    `transport_d : mdIR = Rq * yd`, `transport_mu : mmuIR = Rl * ymu`, `transport_e : meIR = Rl * ye`.
    It is satisfied by all zeros, so it is not a strong assumption formally, but its first two fields are the
    Georgi–Jarlskog relation.

- **Not proved but claimed.** (1) The Georgi–Jarlskog relation between down-quark and lepton Yukawas: assumed.
  (2) Flavour-blind running of `m_s`, `m_d`: assumed (`hms_uv`, `hmd_uv`). (3) Every beta-function coefficient: typed in.
  (4) Which Clebsch factor, which scale, which convention: the file says these are open (lines 484-492). The title's
  "4-Arm Georgi–Jarlskog Ordering" is proved; "Lock" is a one-line consequence of the assumed relation.

- **Producer: SELECTED-INGREDIENT**, with UNEXPLAINED-LITERALS and heavy LITERATURE-IMPORTS. No measured number
  enters a model arm (checked: `ds_pdg`, `ds_flag` are read only into `_format_arm` comparison fields, lines 1423-1443;
  the Buttazzo couplings only into the separate diagnostic function, 1331-1392). Not circular in the measured-value
  sense, but two assertions are tautologies of the imposed boundary condition.

  | class | line | what | quote |
  |---|---|---|---|
  | selected ingredient | 713-727 | the weak mixing inputs `g1`, `g2` at `M_Z` are computed at one rung, `k_R = 14`; `docs/audits/2026-12-25-kr14-and-f19-fit-audit.md` records `k_R` as "a free named integer F2, status Fit" | `l_uv_14 = eng.log(lam_ewb_gev / mr[14])` |
  | arm menu, best one named | 1271-1315, 1642-1646, 1861 | 2 LR contents × 2 Yukawa conventions × 5 `k_R` + 3 SM + 6 Pati–Salam rungs, each × 4 Clebsch arms; every `M_U` arm gives `m_b > 5.6 GeV`; the conclusions then single out the Pati–Salam rung 7 | `"…M_{4C}^{(7)} = sqrt(M_Z M_R^{(14)}) brings m_b(m_b) directly into the PDG 4.183(7) GeV ballpark"` |
  | measurement-informed threshold | 1722-1725 | the "overshoot" assertion's `5.0 GeV` has meaning only relative to PDG `4.183` | `min_mu_lr_mb > mp.mpf("5.0")` |
  | unexplained literals (retired by ruling) | 645-646 | charm and bottom thresholds as bare multiples of `m_τ` (≈1.33 and 4.26 GeV). Owner ruling 2026-12-26 (`owner-rulings.md` line 90): "the seeds (3/4, 12/5) m_τ(q₀) are retired as model thresholds". They are still the thresholds for `α_s(M_Z)` here | `mc_seed_mev = eng.frac(3, 4) * mtau_typeb_mev`, `mb_seed_mev = eng.frac(12, 5) * mtau_typeb_mev` |
  | unexplained literal | 639 | unification scale formula | `lam_ewb_gev = (v_ew_gev**5) / (m_e_gev * (m_p_gev**3))` |
  | unexplained literal | 644 | QCD scale | `lam3_typeb_mev = ((qv * qv + two) / (q3 * q3)) * mp_mev` |
  | unexplained literals | 597, 608 | integers 9, 10 and 4, 6, 8 in the cubic coefficients for `α` and `v` | `t_em = qv * _qbal_g(9, qv, eng) * _qbal_g(10, qv, eng) + two / (three * pi)` |
  | unexplained literals | 580, 584 | `-12` in the proton ratio; `1 - tr/3` muon dressing | `r_pe = two * (vol_41 / (hb * hb)) * (…) - eng.frac(12)` |
  | unexplained literals | 1064-1068 | top Yukawa seed `90 y_t² = 20 g₃² + 45 g₂² + 17 g₁²`; Higgs quartic seed `1/8` | `lam_mz_seed = f(1, 8)` |
  | unexplained literal | 705 | `α_s(M_Z)` taken as the mean of a 2-loop and a 4-loop value | `as_mz_mid = (as_mz_2l + as_mz_4l) / two` |
  | assumed relation | 586-593 | tau mass from the Koide equation | `s = two * (se + smu) + eng.sqrt(three * (…))` |
  | assumed relation | 1169-1171, 1223-1225 | the boundary condition `y_b = y_τ`, `y_s = y_μ`, `y_d = y_e` is imposed at the UV scale | `st_uv_exact[4] = st_uv_exact[5]  # y_b(UV) = y_tau(UV)` |
  | tautological assertion | 1110-1115, 1690-1693 | "universal GJ determinant identity < 1e-110" tests `c²·m_s·m_e = m_d·m_μ` on masses built as `m_μ/c` and `c·m_e` times a common factor | `ms_mz = (mmu_mz_gev / cgj) * r_smu_mz`; `md_mz = (me_mz_gev * cgj) * r_de_mz` |
  | tautological assertion | 1002, 1604-1616 | `m_s/m_d` "RG invariance < 1e-100": `y_s` and `y_d` are run with the same `gamma_q` by construction | `return base + [ys * gamma_q, yd * gamma_q, …]` |
  | trivial SymPy checks | 273-287 | three of the "13 Lean identities" are arithmetic on literals or `mz**2 - mz*mz` | `d5_sweedler_half = sp.expand(m4c_7_num**2 - mz * mr_14_num)` with both set to `mz` |
  | literature imports | 482-533, 780-884, 964-1002 | 4-loop QCD beta, 3-loop quark mass anomalous dimension, 2-loop SM and 2HDM betas (Machacek–Vaughn), decoupling constants (`11/72`, `89/432`, `564731/124416`…): standard perturbative results, none fitted, none derived here | `decouple_54 = one + f(89, 432) * ((as5_mb / pi) ** 2)` |
  | convention known to be off | 896-932 | both LR Yukawa conventions that the Lean file now labels "not derived from QOU content"; the content-derived row the ruling asks for is not an arm in this producer | `"conv2_decoupled_doublet"` |
  | allowed calibration | 1479 | Cal_e read from the comparison block | `me_mev_mp = mp.mpf(ds_cod["m_e_MeV"])` |

  - "ZERO PDG/FLAG/Buttazzo inputs": **true** for the code path the assertions read.
  - `selected = "none"`: **not true as written.** The substrate fixes `k_R = 14` (a registered fit) before any arm runs,
    and the narrative picks the best-scoring rung. No arm is *asserted* as the result, and the witness shows the spread:
    Pati–Salam rung 6/7/8 give `m_b` at −5.0% / −1.2% / +2.3% (N_H = 2) and −1.8% / +2.4% / +6.3% (N_H = 1); rung 7 is
    still `−7.4σ` from PDG. `m_s/m_d` is 23.4 or 22.8 against FLAG 19.9(3), i.e. `+12σ` / `+9.5σ`, in every arm.
  - Net result of this bridge is negative for the stated goal: no arm reproduces `m_b` and `m_s/m_d` together. The
    witness says so (`honest_s3b_cond_diagnosis`).
  - Inconsistency across this batch: this producer uses the "Type-B" muon (`m_μ/m_e ≈ 206.756`, line 584) while the N5
    producer uses the bare value `206.76833`. Two different model muon masses feed two bridges of the same PR.

- **Wiring.** Not in `ACCURACY.md`, the scorecard generator, or any folio block. Cited in
  `docs/coordination/owner-rulings.md` line 90 (the 2026-12-26 ruling above), in the placement plan (stays in QOU), and
  in bean `qou-tr16`.

- **Confidence.** High on structure and on the input audit. Not determined: whether the 2-loop coefficient tables are
  transcribed correctly (dual-engine agreement cannot catch a transcription error, since both engines run the same
  code), and whether a newer heavy-quark producer supersedes this one after the 2026-12-26 ruling.

---

#### QOU.MassTheory.QTowerSDualityAndSaddleAmplitude  (PR 19314; commit 7902996611)

- **Claim.** Commit title: "q-tower S-duality, O(τ³) 4₁ saddle obstruction & F7 Lambert bridge". Docstring
  (lines 14-51): higher-order saddle corrections of the figure-eight invariant cannot close a 2.4% offset
  (`a₁ = 0`, `a₂ = -1/54`); a ladder of Casimir factors is strictly ordered; a finite geometric-sum identity links a
  Lambert series to a propagator `1/(q^m - 1)`. This bridge reports a **negative** result and says so.

- **Lean.** 6 public theorems: 5 algebra/order on free variables, 1 mixed numeric; structure
  `QTowerSDualityOpenPremises`, no instance; no sorry. Partly fits the template: there is a premise structure, but no
  theorem takes it, so nothing is concluded from it.
  - `saddle_log_parity_obstruction_a1_a3_zero` (86): (a)/(d). **Given** `c₁ = (0, s1)`, `c₂ = (r2, 0)`, `c₃ = (0, s3)`
    (written into the `let`s), the real parts of the first and third log coefficients vanish. That the saddle
    coefficients have this alternating real/imaginary shape is the content, and it is put in by the statement.
  - `dglz_three_loop_amplitude_one_over_54_lock` (109): (b). From hypotheses `31104 * r2 = -697` and
    `3 * (72 * s1) ^ 2 = 121` it derives `54 * (2 * r2 + s1 ^ 2) = -2`: arithmetic on literature constants. Second
    conjunct: `9τ ≤ 1 → 4000τ² < 54`.
  - `casimir_central_charge_ladder_strict_ordering` (170): (a). `x¹² < x⁸ < … < x < 1` for `0 < x < 1`.
  - `jacobi_quartic_difference_factorization` (210): (a). `t3⁴ = t2⁴ + t4⁴` is the hypothesis; the conclusion is its
    factorisation.
  - `f7_lambert_finite_bose_einstein_propagator` (226): (a). Finite geometric sum by induction. Genuine, elementary.
  - `mellin_barnes_three_pole_termination_cleared` (251): (d)-like. Two definitional hypotheses, conclusion is their
    linear combination.
  - Structure fields (268-279): `tau`, `htau : 0 < tau`, `envelope0`, `henv0 : 0 < envelope0`, `pPlus`,
    `hpPlus : 0 < pPlus`, `residualFactor`, `hres_pos : 0 < residualFactor`. **It contains no physical proposition**:
    four positive numbers. The docstring says it "Records the exact honest verdicts" (REFUTED / OPEN); those verdicts
    are prose only.

- **Not proved but claimed.**
  1. "formally proving that higher-order `4₁` saddle fluctuations CANNOT close the `-2.36%` smooth-envelope offset"
     (lines 31-32). Lean proves `τ ≤ 1/9 → τ²/54 < 1/4000`. That `a₂ = -1/54` is the right coefficient, that the
     expansion has the assumed parity, and that no higher term matters are not in Lean; the first two are done in SymPy
     in the producer.
  2. "modular-forced `c = 1`" and "`c = 6` unmotivated": no Lean statement and no computation; labels in a list.
  3. "S-duality" in the title: nothing in Lean; in the producer it is a numerical check of the `E₂` transformation.

- **Producer: CLEAN, with one disclosed candidate menu.** No measured value enters a model equation or an assertion.

  | class | line | what | quote |
  |---|---|---|---|
  | comparison side (correct) | 372-376, 412-418, 664-666 | CODATA `m_μ/m_e`, `m_p/m_e` used only for "post_hoc_…" fields | `gap_rel_a = (mmu_me_qou_a - mmu_me_exp_a) / mmu_me_exp_a` |
  | candidate menu, best reported, not adopted | 392-400, 632-633 | seven central charges scored against both measured targets; `c = 6` scores best (−0.12%, −0.22%) and is labelled unmotivated; `c = 1` is called "forced" and leaves ≈ +2% | `("c_6_unmotivated_q0_neg_quarter", 12, …)` |
  | unexplained literal | 386-388 | the envelope `E₀ = (2/3^{1/4})·exp(-π²/(6 ln q))`, taken from elsewhere | `E0_a = (arb(2) / r4_3) * inst1_a` |
  | hand-entered expansion terms | 149-151 | Euler–Maclaurin pieces `S1`, `S2`, `S4` typed in; the SymPy "derivation" of `-1/54` depends on them. It is cross-checked numerically against the exact series at five `τ` (453-476) | `S4 = sp.Rational(1, 360) * sp.exp(z) * (1 + sp.exp(z)) / (1 - sp.exp(z)) ** 3` |
  | weak check | 241-243 | the SymPy "Jacobi" check is the polynomial identity `(a-b)(a+b)(a²+b²) = a⁴-b⁴`, not Jacobi's identity (that one is checked numerically, 428) | — |
  | post-hoc thresholds | 567-568 | `2e-6`, `5e-9` set from the observed errors | `bool(err3_lnq0 < arb("2e-6"))` |
  | literature imports | 24-28, 101-103 | saddle constants `11/(72√3)`, `-697/31104` agree with Dimofte–Gukov–Lenells–Zagier; here re-derived, not imported | — |

  - `fitted_parameters = 0`, `selected = "none"`, "ZERO measurement-based assertions": **true** of the code path the
    assertions read. The witness verdict flags say `muon_211ppb_retired: False`, `mp_me_offset_retired: False`.
  - "non-circular": true; the predicted offsets are not among the inputs.
  - The one caution: the witness records that `q₀^{-1/4}` brings both offsets within 0.25%. It is labelled unmotivated
    and selected by nothing, but it is now on file as a candidate found by scoring against two measured values. If a
    later PR "derives" `c = 6`, this is where it came from.

- **Wiring.** Not in `ACCURACY.md`, the scorecard generator, or any folio block. Listed in the placement plan and the
  naming baseline (moved to `MathlibContrib.Algebra.Order`), and in bean `qou-tr16`.

- **Confidence.** High on the producer. Medium on Lean (git-history text, not the package). Not determined: whether the
  typed-in Euler–Maclaurin terms are complete to the stated order (the numerical agreement to 1e-6 at `ln q₀` and
  1.4e-9 at `τ = 0.02` supports it).

---

#### Summary

1. All four Lean files are sorry-free elementary algebra on free ring variables; none proves the physical statement in its title, and none of the four premise structures has an instance. Two files (N28, QTower) are now shims into a package that is not on disk, so they were reviewed from git history.
2. N5 Koide is the serious one: the Lean premise field `hequipart` is the Koide relation, and the producer builds the tau mass from the Koide equation and then asserts Koide identities on it (CIRCULAR). Its "8/8 theorems" count includes a hard-coded zero for a Theorem 5 that does not exist.
3. N28 graviton: `c_T = 1` is a premise field (and a string literal in the producer); three of six assertions are pass/fail against GW170817, and the CODATA Planck length and Planck-2018 Hubble radius sit in model equations (EMPIRICAL-INPUT), contradicting its own "strictly isolated" line.
4. Down-sector qd25: no measured input in the model arms, but `k_R = 14` (a registered fit) is baked into the substrate, the `(3/4, 12/5)·m_τ` thresholds retired by the 2026-12-26 ruling are still used, the Georgi–Jarlskog relation is assumed in both Lean and code, and the best rung is named in the conclusions (SELECTED-INGREDIENT). Its honest outcome is negative.
5. QTower is the cleanest: a negative result, no measured input, one disclosed candidate menu (`c = 6` scores best and is labelled unmotivated); its Lean overstates ("formally proving … CANNOT close") what a `τ²/54 < 1/4000` bound shows.
6. Wiring: none of the four is cited by `ACCURACY.md`, the scorecard generator or any paper block today; they appear only in the placement plan, one owner-ruling row (qd25) and the measured-literal triage bean `qou-tr16`. No new fit reaches a published number through these four.


