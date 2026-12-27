# QOU Standard Model term ledger and the gap to "exhausted" (2026-12-13)

Audit only. No claim, status word, Lean statement or number in the paper is changed by this document. No measured value enters any proof; the percentages quoted below are the empirical-comparison boundary as printed in `ACCURACY.md`, copied, not recomputed. Nothing was re-run: no producer, no Lean build.

**Basis.** `main` at `82dcdf65c` (2026-12-13), the beans mount (7,458 beans), and the project-file audits of 2026-12-05 to 2026-12-13 listed in §9. Where a source is older than `main`, the `main` text wins and the older source is recorded as stale in §7.

## 0. Literature first

External prior art for "is a Lagrangian's operator list complete": Hilbert-series operator counting (Henning, Lu, Melia, Murayama, arXiv:1512.03433; Molien 1897; Weyl integration formula) and the standard EFT operator bases (Buchmuller-Wyler 1986; Grzadkowski et al. 2010, 59 d=6 operators without flavour). Completeness of an operator basis is therefore known external mathematics; the QOU-specific content would be the comparison of that count with the 35-class catalogue. The Mathlib-side infrastructure for it is catalogued in `sm-completeness-infra/gap-table.md` (project files), summarised in §8.

## 1. Vocabulary

Status words are the paper's: **Derived** (follows from the axioms, rank-two fibre and the Markov parameter, no named choice), **Conditional** (proved or computed once a named conjecture or Lean class is granted; the class has no instance), **Selected** (rests on a named choice N-id, or was picked against a value), **Fit** (a constant chosen by match, listed as Selected on the scorecard), **Open** (not derived), **Calibration** (CAL-1/2/3). Each ledger row carries two readings:

- **On main**: the status word printed in `intro-sm-26-parameters.md`, `intro-sm-completeness-synopsis.md`, `intro-named-choices.md` or `ACCURACY.md`.
- **Unconditional**: whether the term is derived with no conjecture class left uninstantiated and no N-choice beyond the calibrations. A Conditional row is, by the paper's own definition, not unconditionally derived, so its unconditional reading is Open. This second column is what "exhausted" needs (§8).

"Given N-x" in a Derived row means the derivation goes through once that named choice is granted; the choice is not itself derived.

## 2. Headline

| Quantity | Count | Source |
|---|---|---|
| SM parameters (Dirac-neutrino count) | 26 | `intro-sm-26-parameters.md` |
| of which calibration input (CAL-1 m_e) | 1 | same |
| Derived on main | 2 (m_tau/m_e given N5/N46; m_nu1 = 0 at leading order given N5) | §3 |
| Conditional on main | 23 (every other parameter, each with a scored `ACCURACY.md` row or a stated conjecture) | §3 |
| Unconditionally Open (Conditional on main counts as Open here) | 23 of 26 | §3 |
| Unconditionally derived with no N-choice beyond CAL-1/2/3 | 0 of 26 (strict); 2 given N-choices, plus the tree value 3/8 inside row 22 | §3, §8 |
| Operator rows | 36 (35 active classes + 1 formal dichotomy) | `intro-sm-completeness-synopsis.md` |
| N-register active choices | 16 (plus conventions N37, N45; cited premises N13, N36 and the five published results) | `intro-named-choices.md` |
| Selected/Fit constants outside the register | m_K/m_pi pair (3,4) (ex-N40), proton constant 12, ex-N52/N53/N54 | `intro-named-choices.md`, `ACCURACY.md` |
| Gap items (S1-S13 SM, E1-E10 eightfold), after merging duplicates | 20 distinct (§6) | project-file censuses |

Plain reading: the paper has a complete *catalogue* of operator labels and a scored comparison for nearly every SM parameter, but almost every scored number rests on a named conjecture class with no instance or on a named choice. Nothing in the project currently proves that the catalogue is complete against the Physics Standard Model, and row 36 states that question as open.

## 3. The 26 parameters

"Row" = row of the 27-term table in `intro-sm-26-parameters.md`. Owner threads are the project threads named in §10. Errors are as printed by `ACCURACY.md` and are comparison boundary only.

| # | Parameter | On main | Unconditional | Depends on | Bean / PR | Exact missing step |
|---|---|---|---|---|---|---|
| 1 | m_e | Calibration (CAL-1) | Calibration | none | - | none (input) |
| 2 | m_mu (via m_mu/m_e) | Conditional on `conj:muon-lepton-relation`; row 24/29 text says "derived" for the equipartition discharge, `ACCURACY.md` scores it Conditional, +211 ppb (+9.70 sigma) | Open | N5, proton pin | P6 in `ACCURACY.md` 5.1; qou-ku91 (in-progress) | derive the muon relation without the Type-B counterterm; resolve the mu-p tension (source conflict C3, §7) |
| 3 | m_tau (via m_tau/m_e) | Derived (quadratic Koide trace, 2/3 from dim tau(V) = 2) | Derived given N5, N46 | N5, N46 | measurement-limited (P8) | none for the ratio; the 61 ppm figure is limited by the measured input, not model-closable |
| 4 | m_u | Conditional (row 25; Kaplan-Manohar ellipse, `ACCURACY.md`) | Open | EM coupling E_EM | qou-ha6c, qou-37y0 (todo) | derived E_EM so that m_d - m_u is extractable; then the individual masses |
| 5 | m_d | Conditional (row 26) | Open | same | same | same |
| 6 | m_s | Conditional (row 26) | Open | spurion t_s - t | qou-qneo, qou-8pl2; E3 | breaking spurion carrying its own label (flavour object E2) |
| 7 | m_c | Conditional (row 25, Georgi-Jarlskog) | Open | content-to-hyperbolic-braid map | qou-qneo | the map |
| 8 | m_b | Conditional (row 26) | Open | none known | qou-b1k4 | carrier word (b = T(2,7) has Vol 0) |
| 9 | m_t | Conditional (row 25, Pendleton-Ross, -0.19 sigma) | Open | y_t(M_R) = g_U | qou-b1k4 | carrier for t; derive the UV boundary value |
| 10-13 | CKM theta12, theta23, theta13, delta | Conditional (row 26; skew-Cayley CKM scored) | Open | three-generation basis | qou-pj82, qou-gen3, qou-x4qm | categorical flavour basis (E2) and the generation bridge (S3) |
| 14 | m_nu1 | Derived = 0 at leading order (unknot carrier, N5) | Derived given N5 | N5 | - | none for the zero value |
| 15-16 | m_nu2, m_nu3 | Conditional (Weinberg-locked Type-I seesaw, +0.80 %, +1.92 sigma) | Open | M_R threshold | qou-qydm; qou-mr0u | mechanism for non-zero splitting; select the threshold without choosing against the value (S1/S2) |
| 17-20 | PMNS theta12, theta23, theta13, delta | Conditional (`conj:bring-a4-seesaw-pmns-weinberg-lock`) | Open | S3, S7, E2 | qou-y0mq | flavour basis plus neutrino mass operator |
| 21 | alpha_EM | Conditional (`ChernSimonsCorrectionConjecture` / `conj:alpha-em-two-loop-bloch-schwinger`, no instance); Form B -2.38 sigma | Open | none | qou-aemx (todo) | instance of the class; numerically irrelevant to the m_K/m_pi verdict (PR 13705) |
| 22 | sin^2 theta_W | Derived at the unification boundary 3/8 given N12, N34; running to M_Z Conditional (two-stage RG), -3.36e-2 %, -1.94 sigma | Open at M_Z | N12, N34; four candidate log-periods | qou-mr0u, qou-d69e (todo); S1 | select the running period from the structure, not the measured value; instance of the two-stage class |
| 23 | alpha_s | Conditional (upward two-loop RG, row 11) | Open | N34; SU(3) action on the 3-strand space | qou-5iaz, qou-ni4b (todo); E1, E7 | derive the SU(3) action (E1) then a coupling extraction |
| 24 | theta_QCD | Conditional (tree theta-bar = 0 for the skew-Cayley form; loop bound unproved) | Open | N34 | PR 11305 note on singlet framing phase | bound on the loop term |
| 25 | v_weak | Conditional (`conj:electroweak-vev-fixed-point`, 29 ppb) | Open | N12; CAL-2 | qou-7kxf | fixed-point instance; N_v |
| 26 | m_H | Conditional (spin-1 Plancherel ratio plus two-loop RG), prefactor Open per the 12-05 report | Open | N12 | S11 | derive the prefactor and the starting quartic lambda(M_R) |

Counts: Calibration 1; Derived given N-choices 2 (m_tau, m_nu1); Open unconditionally 23. Row 22's tree value 3/8 is a derived constant given N12, N34, but the parameter at M_Z is Conditional, so it is counted in the 23.

Not among the 26 but carried as Selected/Fit: m_K/m_pi, pair (3,4) selected against the measured value (51 ppb, 0.002 sigma; ex-N40, bean qou-mk34, S9, no live owner); proton constant 12 (a fit, mass thread).

## 3b. Exact conditionality of each Conditional term (added 2026-12-13, answering the owner's "Exactly what is the conditionality for each?")

Read from main (`ACCURACY.md` §2b, the intro tables, and the Lean tree under `folio/quantum-observable-universe/lean/QOU/`). **Instance check:** `grep -rn "^instance"` over every class below returns nothing, so the answer to "does an instance exist" is **no** for every row. Each class is a zero-instance `class ... : Prop` carrier; granting it is the whole conditionality. "Errors" are as printed in `ACCURACY.md` (comparison boundary only). Path prefix for Lean: `folio/quantum-observable-universe/lean/QOU/`.

### 3b.1 The SM parameters

| Term | Class / conjecture (file : name) | What it assumes, in one sentence | Named choices / conventions | Instance? | Error vs comparison |
|---|---|---|---|---|---|
| m_mu | `conj:muon-lepton-relation`; `MassTheory/MuonLeptonRelation.lean : MuonLeptonRelation` | The muon-to-electron ratio equals Vol(4_1)/hbar_q^2 with the (2,1)-hook counterterm taken as the equipartition value. | N5; proton pin (C: D, CODATA 2022 muon) | no | +2.11e-5 % (+9.70 sigma). **Label disagrees:** intro row 24 says "derived"; scorecard says Conditional |
| m_mu, Type-B variant | `conj:type-b-higgs-pole-split`; `Nuclear/TypeBHiggsPoleSplit.lean : TypeBHiggsPoleSplitClass` | The Type-B Hecke boundary pole supplies the proton-muon pin counterterm. | N5; Type-B pin | no | -1.0e-7 % (-0.05 sigma), a discharge variant, not independent |
| m_tau/m_e | none (Derived) | Quadratic Koide trace from dim tau(V) = 2. | N5, N46 | n/a | 61 ppm, measurement-limited. Row 24 says "2 derived", but the ratio is welded to the Conditional model muon |
| m_u, m_d (m_d - m_u) | row 25/26: `thm:weinberg-dim5-rg-and-chiral-ckm-alpha`; no class named in `ACCURACY.md` §2b | The Kaplan-Manohar ellipse with an EM coupling E_EM that is not derived. | N40 is cited on row 26; N34 | **not stated as a conjecture** | scored only through Delta m_np (-1.33 %) |
| m_s, m_b, m_d | row 26: `thm:weinberg-rg-and-strange-meson-channel`; `StandardModel/HeavyQuarkGeorgiJarlskogClebsch.lean : HeavyQuarkGeorgiJarlskogBridgeClass` | Pati-Salam 5-bar relations y_b = y_tau and the Georgi-Jarlskog Clebsch hold across the Sweedler thresholds. | N40 (m_K/m_pi pair, relabelled fit) | no | not scored as a row; **no named conjecture**, label "Conditional" rests on a theorem in the intro |
| m_c, m_t | row 25: `HeavyQuarkGeorgiJarlskogBridgeClass`, `thm:weinberg-dim5-rg-and-chiral-ckm-alpha` | Quasi-infrared focusing from y_t(M_R) = g_U, plus the quadratic Clebsch step 9 y_tau^2 y_c = [3]^2 y_mu^2 y_t. | N12 (M_R threshold) | no | m_t -0.19 sigma (Pendleton-Ross). Not a §2b row |
| CKM x4 | `conj:common-scale-skew-cayley-ckm-texture`; `StandardModel/ComplexSkewCayleyJarlskog.lean : ComplexSkewCayleyJarlskogClass` | The CKM matrix is a nearest-neighbour complex skew-Cayley rotation with one common scale. | N34; N40 cited | no | scored; V_ud via `WeakAxialAndCabibboCayleyClass` below |
| m_nu1 | none (Derived) | Unknot carrier gives 0. | N5, N8 (merged into N5/N12 per census; check) | n/a | 0 at leading order |
| m_nu2, m_nu3 | `conj:bring-a4-seesaw-pmns-weinberg-lock`; `StandardModel/BringA4SeesawPMNS.lean : BringA4SeesawPMNSClass` | A Type-I seesaw with M_R pinned to the B-L Weinberg threshold reproduces the splittings. | N8, N12 | no | +0.80 %, +1.92 sigma |
| PMNS x4 | same class | The Bring-A4 flavour basis fixes the PMNS angles and phase. | N8 | no | scored via the same class |
| alpha_EM | `conj:alpha-em-two-loop-bloch-schwinger`; `Transcendental/MassTheory/AlphaEmFormCConditionalContent.lean : FormCPinned` (a `def : Prop` over `AlphaEmTwoLoopBlochSchwingerClass`) | The two-loop Bloch-Schwinger term closes the Bring-Schwinger fixed point for 1/alpha. | proton pin; none of N | no | Form C -2.4e-9 % (-0.16 sigma); Form B -2.38 sigma |
| sin^2 theta_W (M_Z) | `conj:two-stage-weinberg-chiral-threshold-rg`; `StandardModel/TwoStageWeinbergThresholdRG.lean : TwoStageWeinbergThresholdRGClass` | Two chiral-threshold stages (M_R and Lambda_EWB) run 3/8 down to M_Z. | N12, N34, N42 | no | -3.36e-2 % (-1.94 sigma). 3/8 at the boundary is Derived |
| alpha_s | `conj:sm-colour-stabilizer-action`; `StandardModel/ColourBridge.lean : ColourBridge`; `prop:exact-two-loop-qcd-upward-compression` | The stabiliser of the 3-strand colour submodule acts as SU(3) with N_c = 3, and the upward two-loop flow from Lambda^(3)(q0) is the physical one. | N34 | no | alpha_s(M_Z) 0.11795 midpoint; no sigma recorded in §2b |
| theta_QCD | `conj:strong-cp-nearest-neighbor-su3-coupling`; `StandardModel/StrongCPNearestNeighborSU3.lean : StrongCPNearestNeighborSU3Class` | The skew-Cayley SU(3) rotations force theta-bar_tree = 0 and loop corrections stay below 1e-10. | N34 | no | tree 0 (< 1e-10 bound); loop term unproved |
| v_weak | `conj:electroweak-vev-fixed-point`; `StandardModel/ElectroweakBringSchwingerBridge.lean : ElectroweakVevFixedPointClassP` | v_weak = N_v m_p is the Bring-Schwinger fixed point of the Higgs torus-link triplet. | N12, N15; CAL-2 | no | 29 ppb |
| m_H | `thm:higgs-plancherel-and-spectral-quartic`; `StandardModel/HiggsPlancherelAndSpectralTrace.lean : HiggsPlancherelAndCriticalityClass` | The spin-1 Plancherel ratio gives 6 m_H^(0) = [3]_q v, and lambda(M_R) = h_A^2/24 at the chiral boundary. | N12 | no | -0.237 % (Plancherel), +0.43 sigma (1-loop midpoint). The prefactor is Open per the 12-05 report |
| electroweak triplet (rows 2, 21) | `conj:electroweak-higgs-torus-link-triplet`; `knots-particles-confinement/electroweak-higgs-torus-link-triplet.lean : EWHiggsTorusLinkTriplet` | The weak and Higgs carriers are T(2,4), T(2,6), T(2,8). | N12, N15 | no | M_W -0.16 %, M_Z -0.14 % |
| gauge truncation (row 1) | `conj:sm-gauge-truncation`; ref `StandardModel.StandardModelTruncation` (**does not resolve in grep of `lean/`**) | The gauge content is exactly U(1) x SU(2) x SU(3) from the genus-4 carriers. | N34 | no | n/a |

### 3b.2 Conditional operator and nuclear rows that carry their own classes

| Term (scorecard key) | Class / conjecture | What it assumes | Choices / conventions | Instance? | Error |
|---|---|---|---|---|---|
| m_n, Delta m_np, Q_beta (`m_n`, `delta_m_np`, `q_beta_free_neutron`) | `conj:decay-energy-scale`; `Nuclear/NucleonSplitScale.lean : NucleonSplitScale` (reading R2, owner 2026-12-07) | The nucleon mass split is the absolute decay-functional amplitude; ACCURACY also lists the unstated reading that the weak amplitude is the weight-trace functional on V^3. | D1 C3; D2 neutron offset; D5 n above p; D7 proton identity; N12, N32 | no | m_n -1.835e-3 %; Delta m_np -1.33 %; Q_beta -2.20 % |
| m_n_em_insertion | adds `conj:em-insertion-adds-to-qbeta` (`EMInsertionNeutronMass`) | The raw all-pairs charge insertion adds to Q_beta. | D4 | no | Conditional comparison column |
| Borromean quadrupole split (3 rows) | `conj:borromean-diquark-quadrupole-split`; `Nuclear/BorromeanDiquarkQuadrupoleSplit.lean : ...SplitClass` | A pre-fibre diquark polarisation with a q^{-1/2} quadrupole framing scale gives the n-p split. | D7 | no | alternative to the row above |
| alpha_form_b/c, rydberg_form_b/c | same as alpha_EM | Form B is the one-loop truncation of Form C; the Rydberg rows reuse alpha. | proton pin | no | see alpha_EM |
| g_a_zero, v_ud_cayley | `conj:weak-axial-cabibbo-cayley`; `StandardModel/WeakDecayKMSPassivityAndCouplings.lean : WeakAxialAndCabibboCayleyClass` | The axial coupling is reflection-depleted and V_ud is a Cayley weight at the base point. | N12 | no | in tau_n rows |
| g_a_shared_g / mu_p_mu_n | `conj:shared-g-within-large-nc-band`, `conj:shared-spin-isospin-element`; `StandardModel/NucleonMagneticMoment.lean` | The axial and magnetic channels use one spin-isospin element within the large-N_c band. | shared G | no | see ACCURACY §3 |
| tau_n_* (6 rows), ft_00, t_half_* | `conj:electroweak-vev-fixed-point` + `conj:weak-axial-cabibbo-cayley` + `conj:neutron-lifetime-weak-bridge` (outer rows add `conj:neutron-outer-radiative-dressing`; nuclear rows add `conj:fcc-gamow-teller-halflife-selection`) | The Fermi golden rule with the three conditional inputs above gives the lifetime. | inherits N12, N15 | no | scored in ACCURACY §3 |
| binding rows (~20) | A1 `ThreeStrandPortCap`, A2 `LinearSpectralMeasure`, A3 `BondShareIsContactCount`, A4 `ShellTerm` (with `CrossingStrandBondRangeHypothesis`, `RadialSpinOrbitReductionHypothesis`), A11 Fermi spacing | The production binding reads the port cap, the linear spectral weight, and the contact-count bulk share. | N26, N28, N43, N44, N47 | no | binding median 0.556 %; 5.43 % production arm in 1c |
| kashaev_hbar_readout | `conj:hbar-derivative-reading`; `Transcendental/MassTheory/HbarCarrier.lean : HbarDerivativeCarrier` | The hbar-derivative of the stripped log mass reads as Vol/hbar^2. | D8 | no | comparison column |
| q_beta_nine_strand | `conj:nine-strand-saddle-factorises`, `-hopf-quantum`, `-electron-anchor` | The nine-strand saddle factorises and the electron anchors the release temperature. | N-weak carrier (T(2,4) vs T(3,5) disagree, §7 C6) | no | see ACCURACY §3 |
| Coulomb rows (watson FCC, FCC Poisson, cell fibre steps, site sum, one-density) | `conj:watson-fcc-thomson-blob-coulomb`, `conj:fcc-discrete-poisson-coulomb`, `conj:coulomb-cell-fibre-steps`, `conj:site-packed-charge`, `conj:one-nuclear-density` | Nuclear charge sits on packed FCC sites one bond apart, uniformly. | N24 | no | 3He-3H 0.7578 vs 0.7638 MeV (-0.78 %) |
| operator row 36 (`Z[ker G_SM]`) | `PhysicsSmCompletenessAgainstQouQuestion` (`StandardModel/StandardModelCompletenessAndObstructions.lean`) | Physics SM completeness against the QOU question is open dichotomy. | none | no | n/a |

### 3b.3 Grouping: how many distinct hypotheses stand behind the 23

Counting classes, not rows, the SM parameters rest on **ten** zero-instance classes. This is the consolidation target.

| Group | Class | Rows it carries |
|---|---|---|
| G-flavour | `HeavyQuarkGeorgiJarlskogBridgeClass` + `ComplexSkewCayleyJarlskogClass` + `BringA4SeesawPMNSClass` | m_c, m_t, m_b, m_s, m_d, CKM x4, m_nu2,3, PMNS x4 |
| G-running | `TwoStageWeinbergThresholdRGClass` (shares M_R with the seesaw class) | sin^2 theta_W, m_nu, m_t focusing, m_H starting point |
| G-Higgs | `HiggsPlancherelAndCriticalityClass`, `ElectroweakVevFixedPointClassP`, `EWHiggsTorusLinkTriplet` | v_weak, m_H, M_W, M_Z |
| G-strong | `ColourBridge`, `StrongCPNearestNeighborSU3Class` | alpha_s, theta_QCD |
| G-EM | `FormCPinned` | alpha_EM (and Rydberg) |
| G-muon | `MuonLeptonRelation` (+ Type-B variant) | m_mu |
| G-nucleon | `NucleonSplitScale`, `WeakAxialAndCabibboCayleyClass` | m_n, Delta m_np, Q_beta, g_A, V_ud, tau_n |

M_R^(k=14) is the common input of G-flavour, G-running and G-Higgs, so deriving it once (selected from structure, not from the measured value) would discharge the shared threshold in three groups at the same time.

### 3b.4 Rows where the prose label disagrees

1. **m_mu:** intro row 24 and the 29-row text say "derived"; scorecard and Lean say Conditional. (C3)
2. **m_u, m_d, m_s, m_b, m_c:** intro labels them Conditional but `ACCURACY.md` §2b names no conjecture for them; "Not yet stated as a conjecture" is the honest label. (C4)
3. **alpha_EM:** correction to the earlier draft. `FormCPinned` is in `Transcendental/MassTheory/AlphaEmFormCConditionalContent.lean`, namespace `QOU.Archimedean...`, so the `ACCURACY.md` name is right. It is a `def : Prop`, not a `class`: `FormCPinned q a := AlphaEmTwoLoopBlochSchwingerClass q (deltaB3 q) a`. The zero-instance class is `AlphaEmTwoLoopBlochSchwingerClass` in `AlphaEmTwoLoopBlochSchwinger.lean`.
4. **electroweak triplet:** correction. `EWHiggsTorusLinkTriplet` resolves to `knots-particles-confinement/electroweak-higgs-torus-link-triplet.lean`, a dependent class on `EWSelectionPrinciple` and `EWSectorAssignment`. The gauge-truncation ref `StandardModelTruncation` is still unchecked.
5. **m_tau/m_e:** labelled Derived but welded to the Conditional model muon in `ACCURACY.md` §2c.
6. **m_nu1:** Derived = 0 relies on N8, which the census merged into other choices.

Limits: I did not build Lean; instance absence is a grep result. Error figures are copied from `ACCURACY.md` and the intro tables, not recomputed.

## 4. The 36 operator rows

Rows 1-27 are the flat massive-neutrino SM Lagrangian (27 terms: 25 minimal + 2 nu_R/seesaw); rows 28-35 are the beyond-SM active classes of the full tower; row 36 is the formal open dichotomy. "Lean" and "Compute" are from the 2026-12-12 SM-36 inventories (`sm36-audit/`), checked only for recency against `main`: the one commit touching `StandardModelCompletenessAndObstructions.lean` since 2026-12-12 is `558bf07e9` (a float64-padding commit by its message); I did not diff it, so treat the inventory as current to 2026-12-12.

**Structural finding (from the Lean inventory).** `QOU/StandardModel/StandardModelCompletenessAndObstructions.lean` (1,535 lines, imports only Mathlib) contains, for rows 1-27, an inductive label, a multi-index map proved injective, and counting identities; it contains no Lagrangian or operator definition for those rows. Rows 28-35 add integer-cleared ring identities (not operators acting on anything). The one real operator, `euler` (row 34), lives in `TransferChannelAndQuantumPressureCalculus.lean`, which the completeness file does not import. So "27 operators" and "35 active classes" are exact statements about a label set and its multi-indices, not about operator content. Code `sorry`/`axiom` count in the paper tree is 0; open content is carried by zero-instance `class ... : Prop` carriers.

| Row | Operator | On main | Unconditional | Owner / bean | Exact missing step |
|---|---|---|---|---|---|
| 1 | YM[1] U(1)_Y kinetic | Conditional (abelian fibre channel) | Open | gauge truncation `conj:sm-gauge-truncation` | instance of the gauge-truncation class |
| 2 | YM[2] SU(2)_L kinetic | fibre rank 2 Derived; continuum action Conditional | Open (continuum) | N12, N15 weak carriers | continuum action; the two weak-carrier readings (T(2,4) boson vs T(3,5) force, conflict C6) |
| 3 | YM[3] SU(3) kinetic | Conditional; 4D limit Open | Open | N34; qou-ni4b | SU(3) action (E1/E7); 4D continuum limit |
| 4 | YM[3,theta] | Conditional (theta-bar_tree = 0) | Open | N34 | loop bound |
| 5-10 | psi kinetic (QL, uR, dR, LL, eR, nuR) | multiplet and N_g = 3 Derived (given N34, N37); 4D limit Open | multiplets Derived given N34/N37/N5; operator itself undefined in Lean | N34, N37, N5; qou-x4qm for N_g | Dirac/Weyl kinetic operator on Lambda^even K^5; N_g = 3 is Conditional (S3, below) |
| 11-13 | J[3;...] colour currents | Conditional; singlet cone Derived | Open | N34; qou-5iaz | alpha_s (see #23); gauge-current operator definition |
| 14-15 | J[2;...] weak currents | sin^2 theta_W(0) = 3/8 Derived given N12/N34; chiral V-A doublet action and universality Derived | tree value and chirality count Derived given N-choices; V-A coupling mechanism Open | qou-hlx7, qou-h0zz | chirality bit value (basepoint orbit); braid words per chiral fermion (S6) |
| 16-20 | J[1;...] hypercharge currents | Y values Derived given N12, N34, N37 (cleared 6Y); anomaly sums 0 | Derived given N-choices | N12, N34, N37 | vector-like 5 + 5bar and mirror generations are not excluded (E6, S10) |
| 21 | H[(3);0] Higgs kinetic | Conditional (torus-link triplet) | Open | N12 | instance of `conj:electroweak-higgs-torus-link-triplet` |
| 22 | H[(3);2] mass term (v) | Conditional | Open | N12 | see #25 |
| 23 | H[(3);4] quartic (m_H) | Conditional | Open | N12 | see #26 |
| 24 | Y[0,2] charged-lepton Yukawa | m_e calibration; m_tau Derived; m_mu see #2 | see #1-3 | N5 | see #2 |
| 25 | Y[2,0] up Yukawa | Conditional (m_t, m_c, m_u) | Open | qou-b1k4, qou-qneo | see #4, #7, #9 |
| 26 | Y[2,2] down Yukawa and CKM | Conditional; m_K/m_pi Selected | Open | S4, E2 | see #5, #6, #8, #10-13 |
| 27 | Y[0,0] neutrino Yukawa and seesaw | m_nu1 = 0 Derived; rest Conditional | Open | qou-qydm, qou-y0mq | see #14-20 |
| 28 | H[(2,1);0] second doublet kinetic | slope shift proved; threshold Conditional | threshold Open | S2 | instance of `conj:two-stage-weinberg-chiral-threshold-rg`; M_H2 ~ 1.69 TeV is a comparison number |
| 29 | H[(2,1);mix] portal | Derived (equipartition and double-pole) | Derived for the identity; the numerical delta k feeds the muon, which is Conditional | qou-ku91 | see #2 |
| 30 | K[2;(0,0)] Weinberg d=5 | uniqueness proved; scale Conditional | scale Open | qou-mr0u | M_R threshold |
| 31 | K[2;(3,2)] Pati-Salam d=6 | Sweedler mean and Delta(3B) = 0 proved | scale Open; no decay-rate comparison | none | scale origin; no compute beyond the Super-K bound |
| 32 | K[3;A3] Mobius cumulant, 3N force | cumulant and G-parity proved; scale Conditional | scale Open | binding threads | scale |
| 33 | D[2,+;A3] Regge | positivity and d_H > 1 proved; continuum Open | Open | none | continuum limit; no consumer, no comparison |
| 34 | D[1,+;h_q] quantum-pressure gradient | dispersion bounds proved; profile Conditional | profile Open; binding use is a recorded negative (mass-chart B(2H) 368x short) | PR remark f2fb88073 | profile instance; connect `euler` to the row statement (import gap) |
| 35 | D[1,-;hbar_q] chiral pressure | root and 0 < eta_q < 1 proved | Derived identities; no dissipation observable | none | physical observable; four closed-form numbers, none in `ACCURACY.md` |
| 36 | Z[ker G_SM] | Open (dichotomy N_ker + N_centre = 0 vs > 0) | Open | zero-instance `PhysicsSmCompletenessAgainstQouQuestion` | the dichotomy itself |

## 5. The N-register (16 active choices)

All N-choices are adopted, not derived. "Reduction known" means a note or probe exists that reduces it; none of these has been retired by derivation.

| N | Choice (short) | Status | Reduction / lead | Owner thread |
|---|---|---|---|---|
| N1 | four-term photon | Selected | none (neutrality fixes weights) | SM closure |
| N46 | polynomial fibre growth (GK dimension finite) | Selected, axiom-like | none | eightfold |
| N26 | pure-braid constituent rule | Selected | N5 genus-shift pairing m = g+1 is arithmetic, needs a pairing rule | SM closure / eightfold |
| N5 | lepton ladder T(2,2g) (absorbs ex-N6, N7, N8) | Selected | pairing premise open | SM closure |
| N34 | colour W, volume form in degree 3 | Selected (axiom datum) | E1 routes (multi-fibre groupoid, Bruhat GL3(F_q), G2 stabiliser) | eightfold; no live route owner |
| N12 | electroweak triplet carriers (absorbs ex-N15 reading) | Selected | reduces to two components (restatement, PR 13731); T(3,5) tension (C6) | SM closure |
| N32 | antiparticles at q^-1 | Selected | none | SM closure |
| N18 | extensivity (absorbs ex-N15, N17) | Selected | none | mass-tower |
| N20 | totality across the Borromean Markov zero | Selected | none | mass-tower |
| N24 | attractive tower term (one sign bit) | Selected | none | mass-tower |
| N28 | coframe soldering of gravity | Selected | no vertex operator exists | gravity |
| N47 | nuclear length = pion Compton length | Selected; rests on CAL-3 | feeds N43, N44, N50-N54 | nuclear arms; E0 thread |
| N43 | spin-orbit radial normalisation class | Selected | N50 d_N reads N43 (b)(d) | nuclear arms |
| N44 | few-cell bond edge-share crossover | Selected | chart cut does not force alpha (negative, PR 13715) | colour-k thread |
| N50 | Nilsson D_N = 11/500 | rounded literature fit; agrees to 3 decimals with the u_q(3) deformation | candidate link only | nuclear arms |
| N51 | pairing gaps 27/26, 33/26 E_TD at a chamber point | Selected | none | nuclear arms |

Conventions (not counted): N37 (which half of Lambda(5) is matter = sign of charge), N45 (sign and normalisation). Relabelled fits no longer counted: N40, N52, N53, N54. Cited premises (published results, not choices): fibre-functor classification, Temperley-Lieb, Ocneanu-Jones ribbon trace (ex-N13), unitary duality, exclusion principle (ex-N36).

## 6. Gap items, merged and deduplicated

The gap register (S1-S13) and the eightfold census (E1-E10) overlap on S3/E5 (generations), S4/S5/E10 (CKM, PMNS), S8/E3 (strange breaking) and S10/E6 (mirror exclusion). Merged list with the exact missing step:

| Id | Gap | Unconditional status | Missing step | Bean | Live owner |
|---|---|---|---|---|---|
| G1 | rank-3 colour object W (E1, N34) | Selected | any route producing dim V = 3 from the single fibre | qou-8p1x, qou-8pl3, qou-ni4b | none for routes |
| G2 | exact flavour SU(3)_f distinct from colour W (E2) | Open | construct the object | qou-8pl3 | eightfold thread |
| G3 | breaking spurion t_s - t, m_s/m-hat (E3, S8) | Open | spurion with its own label; generation-word route negative | qou-qneo, qou-8pl2, qou-mk34 | eightfold thread |
| G4 | second-order splittings (E4) | Open | after G2, G3 | qou-8pl2 | eightfold thread |
| G5 | three generations (S3, E5) | Conditional on `EquivariantGenerationBridge` (null-homology premise on Sigma_4; linking number does not justify it); T(2,9) exclusion | prove the premise or replace it | qou-x4qm, qou-xtcl, qou-h0zz; PR 13467 | SM thread / null-homology branch |
| G6 | mirror generations and vector-like 5 + 5bar (S10, E6) | Open | dynamical exclusion | qou-8lxd (no dedicated bean) | SM thread |
| G7 | sin^2 theta_W running period, four candidates (S1) | Open; owner card 2026-12-10: keep open, list four | select a period from structure, preregistered | qou-mr0u, qou-d69e | SM thread |
| G8 | two-stage threshold pair and tau_n discriminator (S2) | Conditional | instance of `conj:two-stage-weinberg-chiral-threshold-rg` | qou-w5e5 (completed as a comparison) | SM thread |
| G9 | CKM (S4), PMNS (S5) | Open | G2, G5, neutrino mass operator | qou-pj82, qou-y0mq | SM thread |
| G10 | left-only weak coupling, V-A (S6) | Open | chirality bit value | qou-hlx7, qou-h0zz | SM thread |
| G11 | neutrino mass splitting (S7) | Open | mechanism | qou-qydm | SM thread |
| G12 | quark masses (S8) | Open | E_EM, content map, carriers for b, t | qou-ha6c, qou-37y0, qou-qneo, qou-b1k4 | SM thread |
| G13 | m_K/m_pi pair (3,4) (S9) | Selected, scan-selected | derive the pair from the definition of K and pi | qou-mk34 | none |
| G14 | gauge group from N34-N37 as derived (S10) | Derived given N34-N37 | mirror exclusion (G6) | qou-8lxd | N-table thread for wording |
| G15 | alpha_s, theta bound, m_H prefactor, running (S11, E7) | Open | G1 for alpha_s action | qou-5iaz, qou-ni4b | SM thread (alpha_s), G1 owner |
| G16 | alpha_EM class instance (S12) | Conditional | instance | qou-aemx | none |
| G17 | scorecard B-series rows (S13) | bookkeeping | apply approved B3 | qou-d69e | accuracy thread |
| G18 | GMO, Coleman-Glashow, decuplet spacing (E8) | Derived but non-discriminating (`gmo_cannot_discriminate`) | a discriminating prediction | qou-8pl2 | eightfold thread |
| G19 | stale eightfold intro row, odd windings {3,5,7} vs N5 even ladder (E9) | editorial | check chapter body, docs PR | n/a | eightfold thread |
| G20 | operator-completeness against the Physics SM (row 36) | Open | see §8 | zero-instance class | SM-36 thread |

## 7. Where sources disagree

| # | Disagreement | Reading used here | Resolution needed |
|---|---|---|---|
| C1 | Register header count: the 2026-12-12 N-table census says 17 after #13703; `main` `intro-named-choices.md` says 16 and lists exactly 16 active rows. | 16 (main) | none; census predates the merge of N8, N15 into N5, N18 |
| C2 | Eightfold generations row: the 12-05 report and the eightfold intro table still show odd windings {3,5,7}; N5 is the even ladder T(2,2g), g = 1, 2, 3. | even ladder (N5) | editorial fix of the table row (G19) |
| C3 | m_mu: row 24/29 prose says "derived" for the equipartition discharge; `ACCURACY.md` scores m_mu Conditional on `conj:muon-lepton-relation` at +211 ppb. The 12-05 report also says Conditional. | Conditional | owner: align row 24/29 wording to the scorecard; a wording change to a claim, so not done here |
| C4 | Quark masses, CKM, PMNS, m_t, alpha_s, m_H: the gap register (S4-S8) and the beans (dated 2026-11-20 to 2026-11-29: "no carrier", "no mixing object") say Open; `ACCURACY.md` and rows 11, 23, 25-27 score them Conditional with a named conjecture and a computed value. | both; Conditional on main, Open unconditionally | bean bodies for qou-pj82, qou-y0mq, qou-b1k4, qou-5iaz, qou-ha6c predate the scored rows and should be updated by their owners |
| C5 | m_H: the 12-05 report says "Open (prefactor)"; row 23 says Conditional. | Conditional on main | none beyond C4 |
| C6 | Weak carrier: the force-knot table gives T(3,5) for the weak force; N12 gives W = T(2,4). T(3,5) is one component, failing the two-component premise N12 reduces to; the two have different Hecke traces. | both recorded, N12 stays counted | owner of the force table: reading (force carrier vs boson carrier) |
| C7 | Beans qou-h1e0 and qou-brng are `completed` while the handoff and `ACCURACY.md` 5.1 (P1) treat the strong deficit and the saturated-fraction kernel as open. Rule 13a forbids closing a bean whose subject is an open conjecture. | open (per P1 and brng's own title "OPEN KERNEL") | owner thread to confirm or reopen |
| C8 | alpha_EM wording: the 12-05 report and the 2026-09-03 SM-26 audit mention a Lean `sorry`; the Lean carrier is now a zero-instance conditional class and the `sorry` is gone since 2026-09-03 (gap register S12, corrected 12-12). | conditional class | none |
| C9 | SM-36 inventories: W36 witness records `compute_dps 70 / output_dps 60` in `precisionMetadata` but `work_dps 95 / out_dps 85` in `parameters`; `ACCURACY.md` provenance hash for the W36 witness (`3189d4c85e9b`) differs from the witness `scriptHash` (`b5f22c052faf`). | unresolved | compute owner |
| C10 | Gap-register S3 and the eightfold E5 both cite PR 13467 for the generation bridge; the null-homology reduction lives on branch `claude/null-homology-premise-2026-12-11` awaiting an owner card for the math PR. | PR 13467 open | owner card |

## 8. What "exhausted" would require, and the gap to it

"Exhausted" can mean five different things; each is a separate proof obligation. None is currently met.

| Level | Statement that would have to be proved | Met? | Gap |
|---|---|---|---|
| L1 Catalogue is closed | Every symmetry-admissible operator of `O_QOU` is one of the 35 active classes (an exhaustion theorem over the full tower, including derivative operators and the equations-of-motion quotient). | Partly: the flat d <= 4 enumeration and the 35-class multi-index map are proved (a label count, injective map). | No Hilbert-series count of gauge-invariant operators by dimension exists. Mathlib has the averaging projector and the ungraded Molien core; missing: graded character of Sym^n, the Hilbert series as a power series equal to a product of 1/(1-t^d), the Weyl integration and character formulas for SU(2), SU(3), and the non-abelian invariant ring. Only the torus slice (weight-zero count) is built. Operators with derivatives are not touched. |
| L2 Catalogue = Physics SM | The symmetric difference of `O_QOU` and the Physics SM operator set is exactly the stated 8 beyond-SM classes, and the Physics SM has nothing outside `O_QOU`. | Partly: flat count symmetric difference vs `O_SM^(27)` is 0; the 8-class difference is an enumeration identity. | Row 36 dichotomy N_ker + N_centre = 0 vs > 0 is open and the formal question `PhysicsSmCompletenessAgainstQouQuestion` has no instance. Rows 5-20 have no operator definition in Lean (label only). |
| L3 Every term has a derivation | Each of the 26 parameters and each operator coefficient is Derived with no uninstantiated conjecture class. | No | 23 of 26 parameters are Open unconditionally (§3); 2 are Derived given N-choices; 1 is a calibration. Of gap items G1-G16 only G14 is Derived given N-choices. |
| L4 The choices are closed | The N-register is empty, or every remaining choice is proved necessary or cited as published mathematics. | No | 16 active choices (§5), none retired by derivation; retirements so far are restatements or relabelled fits. The N47 chain (nuclear length, resting on CAL-3) feeds N43, N44, N50-N54. |
| L5 No vacuity | Each cited Lean statement says something falsifiable and every conditional class is either instantiated or honestly the only open input. | Partly | Rows 1-27 in the completeness file are counting identities; `euler` is not imported by the row-34 theorem; the zero-instance class count in the paper tree is the true size of the open surface and is not tabulated in one place. |

A defensible claim today is the weaker one: **the catalogue of operator labels is complete under the paper's own enumeration, the parameter ledger accounts for all 26 SM parameters with a status each, and the unconditional-derivation count is 0 of 26 (strict), or 2 given the N-choices.** What the project does not have is a theorem that no operator or parameter lies outside the ledger.

Shortest path to a defensible L1/L2 statement (for the owner, not done here): build the graded Molien/Hilbert-series layer (the Mathlib gap table in `sm-completeness-infra`), compute the counts for one generation (d = 2: 1, d = 4: 7, d = 5: 2, d = 6: 45 without derivatives per arXiv:1512.03433, to be re-checked), and compare with the catalogue; completeness stays a hypothesis class (`CatalogueIsInvariantBasis`, already built) until the Weyl-group averaging exists.

## 9. Sources read

Project files: `sm-closure/2026-12-12-sm-gap-register.md`, `eightfold-gaps/2026-12-12-eightfold-gap-census.md`, `eightfold-sm-status/2026-12-05-eightfold-sm-terms-by-status.md`, `ntable-2026-12-12/census.md`, `sm36-audit/compute-inventory.md`, `sm36-audit/lean-inventory.md`, `sm-completeness-infra/gap-table.md`, `handoff/bean-sweep-2026-12-13.md`. On `main`: `intro-sm-26-parameters.md`, `intro-sm-completeness-synopsis.md`, `intro-named-choices.md`, `ACCURACY.md` (sections 2b, 3, 5.1), `StandardModelCompletenessAndObstructions.lean`. Beans: status and title of the 30 beans named above, read from the mount.

Not done: no producer or Lean build was run; the Lean inventory is the 2026-12-12 read-only audit (HEAD `6e215011a`) with one spot-check against `main`; bean bodies were read for status and title only, not the full text; the per-conjecture Lean classes behind each Conditional row were not opened one by one.

## 10. Owner threads

See the thread table in the PR description and in the thread summary: SM closure ("Close the Standard Model derivations"), eightfold ("Close the eightfold derivations"), N-table thread, SM-36 completeness thread (PR 13829), accuracy table gaps, nuclear arms, E0 energy scale, colour-k mass tower, forces catalogue (PR 13815).
