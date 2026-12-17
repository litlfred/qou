# Fit audit of the Stage-T2 wave (2026-12-08 to 12-10)

Owner card, 2026-12-17 ~18:30Z, item 2: *"Fit-audit Stage-T2 (Rec.)"*. This follows flag A3 of `docs/audits/2026-12-17-main-review-2026-12-01-to-12-17.md`.

**This document proposes; it changes no label, no witness and no content.**

## Scope and method

- In scope: the **45 witnesses** that `scripts/generate-accuracy-scorecard.py` gained between 2026-12-08 and 2026-12-10 and still reads on main. Each has one producer script (45 producers found and audited).
- Each producer was read in full by a reviewer agent (five agents, nine producers each) and every ingredient of the model value was classed:
  - **S** selected: chosen among arms, candidates, integers or thresholds by agreement with a measured value.
  - **E** empirical input: a measured number used inside a model equation, other than Cal_e, Cal_q, Cal_pi.
  - **U** unexplained literal: a constant, integer, exponent or switch with no derivation or citation in the script.
  - **L** literature import: a standard phenomenological formula whose coefficients were historically fitted.
- A producer's verdict is its most serious class.
- **Limits.** No script was run. Imported helper modules and the mass-table witness were not audited. Section 6 lists the scorecard rows that cite each producer and the arms the generator reads by name; it does not decide row by row whether the finding reaches the printed value. Nine findings were re-checked by hand against main (section 3); the rest rest on the reviewers' reading and carry line numbers so they can be checked.

## 1. Result

| verdict | producers |
|---|---|
| EMPIRICAL-INPUT (a measured value inside the model) | 15 |
| SELECTED-INGREDIENT | 23 |
| HAS-UNEXPLAINED-LITERALS | 6 |
| HAS-LITERATURE-IMPORTS | 1 |
| CLEAN | 0 |

No producer of the wave is clean. The witnesses carry `selected = "none"`; for the producers marked S or E below that statement is not true of the code path that the assertions or the scorecard read.

## 2. Patterns

1. **Arm ladders.** A producer scores 4 to 18 variants against AME2020 or PDG, and the next producer starts from the best scorer (Nilsson arm 3 → isobaric arm 0; isobaric arm 10 → shared-alpha arm 0; shared-alpha arms 4/7 → surface and atlas-weld arm 0; deuteron arms → Fujita–Miyazawa).
2. **One headline, several arms.** Binding is quoted from the single-Yukawa Coulomb arm and alpha half-lives from the double-Yukawa arm; CKM elements come from the framed and unframed arms; the PMNS assertion takes θ₁₂ at phase 2π/5 and J_CP at π/2.
3. **Measured decay energies as inputs.** Half-lives (tritium, the six beta emitters, the alpha emitters, the ⁸Be width) are computed at the measured AME endpoint. The neutron lifetime takes the phase-space factor 1.6887 from the table the scripts label comparison-only.
4. **Measured masses as inputs in the SM producers.** PDG m_c, m_b as flavour thresholds; PDG m_t in the Higgs and strong-CP arms; π⁰, K⁺, K⁰ masses in m_u/m_d and the chiral CKM arms; PDG quark masses in four of five CKM arms.
5. **One selection that propagates.** The scale exponent k = 14 in M_Z (q₀² − 1)^(−k) is fixed by matching sin²θ_W in the two-stage Weinberg producer and then feeds the top, bottom, charm, neutrino and Higgs rows. The same menu is used with eleven different k across the scripts.
6. **Recurring bare constants.** `k_skew = 4`; preformation 1/20 at N = 126; pairing (3/2) w_tet/√A (one script calls it "the empirical 1/√A form"); `kappa_ss = 9/(4 q0)`; bond length (3/2) λ_π; thresholds 0.75 and 2.4 × m_τ; `8·Catalan/3` in a muon formula; a `q0^(-1/2)` framing factor.
7. **A derived term set aside.** The derived Wigner symmetry term scores 102 to 158 % on Q_β; the non-derived D(D+2) form (9.7 %) is the one kept. Under the calibration ruling the derived route outranks the fitted one.
8. **Preregistration not shown by git.** The cited preregistration files were first committed in the same commit as their scripts.
9. **Internal disagreements.** Three docstring figures differ from their witnesses. The dim-5 producer's RG-corrected seesaw arm gives Δm²₃₁ = −41.8 % against the +1.6 % tree value asserted by the seesaw producer. m_c(m_c) is −2.0 % in one producer and +0.21 % in another for the same recipe.

## 3. Findings re-checked by hand on main

| finding | where | confirmed |
|---|---|---|
| headline assertion is `min(a9, a10, a11) < 10` | `computations/nuclear/isobaric_qbeta_wigner_tfs_probe.py:1160` | yes |
| tritium Q read from AME `beta_decay_energy_keV` | `computations/nuclear/triton_axial_mec_and_zerofit_h2o_lvap_probe.py:948-950` | yes |
| PDG m_c, m_b read from the comparison table into the flow | `computations/standard_model/strong_coupling_upward_rg_probe.py:560-561` | yes |
| neutron f = `wilkinson1982_neutron_fC` used in τ_n | `computations/standard_model/electroweak_unitarity_triangle_probe.py:541, 573` | yes |
| AME mass excesses form the model Q_α | `computations/nuclear/bcs_alpha_preformation_probe.py:250-254` | yes |
| PDG m_t pole read into the Higgs producer | `computations/standard_model/higgs_quartic_plancherel_rg_probe.py:688` | yes |
| typed `1.77686` in the strong-CP arm | `computations/standard_model/strong_cp_su3_audit.py:465` | yes |
| headline row picked by key (`…k14_7hop…`) | `computations/standard_model/weinberg_two_stage_chiral_threshold_probe.py:673-675` | yes (that it is the best of 96 was not re-checked) |
| muon Type-B scale 8G is "the only hit of 22 preregistered scales … not a derivation" | `computations/scorecard_epistemic_status.py:117-121` | yes; the row is already Conditional (owner card 2026-12-12), but `scripts/generate-accuracy-scorecard.py:124` still describes the witness as "[Derived]" |

## 4. What is proposed

For the owner to decide; labels only, as the card says.

1. **Relabel Selected** every scorecard row whose value is read from an arm of a producer marked SELECTED-INGREDIENT or EMPIRICAL-INPUT below, unless the row reads an arm that the finding does not touch. The rows are listed per producer in section 6.
2. **Half-life rows computed at the measured endpoint** should say so in the row ("at Q_exp"), or be recomputed at the model's own Q and scored as such.
3. **sin²θ_W:** the owner's card of 2026-12-10 was "keep open; list 4 candidates, none selected". The two-stage producer asserts one row by key. Check that the scorecard row still lists the candidates and scores none.
4. **Fix the stale "[Derived]"** description of the muon Type-B witness in the generator's source list.
5. Open beans for the derived-term question (pattern 7) and for k = 14 (pattern 5).

## 5. Verdict per producer

| producer | verdict | reason |
|---|---|---|
| `computations/nuclear/bcs_alpha_preformation_probe.py` | EMPIRICAL-INPUT | the half-life model takes Q_α from AME2020 mass excesses; the title "zero-fit … half-lives" does not hold. |
| `computations/nuclear/shared_alpha_octupole_and_gm_spin_qbeta_probe.py` | EMPIRICAL-INPUT | the beta half-life rows use measured excitation energies inside the model Q, measured Q values in the "at Q_exp" column, and per-nuclide matrix-element factors written by hand; the bulk rows additionally rest on a Coulomb-form and sign choice made by score. |
| `computations/nuclear/triton_axial_mec_and_zerofit_h2o_lvap_probe.py` | EMPIRICAL-INPUT | every tritium half-life in the witness is computed at the measured AME2020 endpoint energy; with the model's own Q the half-life is wrong by about a factor of ten, which the script's own audit block shows. |
| `computations/probes/alpha_cluster_dumbbell_be8_and_halo_probe.py` | EMPIRICAL-INPUT | the 8Be width takes the measured AME Q-value and the measured alpha mass as inputs; in addition three headline numbers (8Be width, 6Li binding, 4He/d ratio) are the closest member of a candidate list. |
| `computations/probes/annular_blob_coulomb_and_sylvester_qvalue_probe.py` | EMPIRICAL-INPUT | the two headline Q_beta arms (17.35 % and 21.69 % median) start from the measured AME neutron decay energy; the witness still records `free_parameters: 0`. |
| `computations/probes/color_tube_extensive_channel_binding_mass_probe.py` | EMPIRICAL-INPUT | the headline deuteron number (+0.78 %) is built on the measured neutron mass; the pair weight used by every arm is the one of two candidates that lands nearer the deuteron, and the octahedral channel comes in two alternative weights. |
| `computations/probes/composite_beta_halflives_and_benchmark_qbeta_probe.py` | EMPIRICAL-INPUT | every half-life is computed from the measured decay endpoint, and the "branch" Q values subtract measured excitation energies; `free_parameters` is written as 0. |
| `computations/probes/fcc_gamow_teller_halflife_selection_probe.py` | EMPIRICAL-INPUT | the six half-lives use measured AME/ENSDF endpoints. The Ft(0+→0+) value alone uses no measured input. |
| `computations/probes/radial_star_qalpha_and_prolate_wkb_probe.py` | EMPIRICAL-INPUT | the half-life model takes the measured AME2020 Q_alpha and measured nuclear masses as inputs, and the headline numbers are each taken from a different one of nine scored arms. |
| `computations/standard_model/ckm_full_3gen_jarlskog_probe.py` | EMPIRICAL-INPUT | four of the five arms, including both arms the scorecard quotes, take the six PDG quark masses, alpha_s(M_Z) and M_Z as inputs to the model matrix; the script's `selected = "none"` is not true of how the scorecard uses it. |
| `computations/standard_model/electroweak_unitarity_triangle_probe.py` | EMPIRICAL-INPUT | the neutron lifetime uses a literature phase-space factor f = 1.6887 (built from the measured neutron–proton mass difference) taken from the table the script labels "NEVER used upstream"; in addition the reported tau_n, Ft and sin^2 rows are each the best of several computed arms. |
| `computations/standard_model/higgs_quartic_plancherel_rg_probe.py` | EMPIRICAL-INPUT | every dressed or RG-run m_H uses the PDG top pole mass 172.57 GeV inside the model; only the tree value is free of it, and that tree value is one of several reported variants. |
| `computations/standard_model/strong_coupling_upward_rg_probe.py` | EMPIRICAL-INPUT | the asserted alpha_s(M_Z) uses the PDG charm and bottom masses as flavour thresholds, and replacing them with the script's own q_0 thresholds moves the result from -0.78 sigma to about -3.1 sigma. |
| `computations/standard_model/strong_cp_su3_audit.py` | EMPIRICAL-INPUT | the arm labelled "QOU zero-fit" contains the measured muon/electron mass ratio, a typed tau mass, a PDG top mass and two typed Lambda ratios; the theta_bar = 0 statements are algebraic identities and are unaffected. |
| `computations/standard_model/weinberg_dim5_rg_and_chiral_ckm_alpha_probe.py` | EMPIRICAL-INPUT | the measured pi0, K+ and K0 masses are inside the m_u/m_d model equation that feeds every "chiral" CKM arm, and the closing assertion takes /V_ub/ from one arm and alpha from two others. |
| `computations/chemistry/organic_toolbox_95dps.py` | SELECTED-INGREDIENT | two arms for the σ-bond scale are declared "selected = none", but every downstream number uses arm A1 (378.07 vs NIST 377 kJ/mol) while arm A2 gives 1297 kJ/mol and is never scored; several per-molecule formulas carry fossils of candidate scanning. |
| `computations/chemistry/row2_coulson_bent_probe.py` | SELECTED-INGREDIENT | the correction amplitude and the per-molecule weights each have a computed alternative, and the reported "closing" arm is the one within 0.05° of experiment in all three cases; the alternative is labelled "control". |
| `computations/eightfold_way/cottingham_inelastic_polarizability_probe.py` | SELECTED-INGREDIENT | five recoil pathways and five Cottingham variants are computed; the "< 2.5 keV" claim is asserted only on the three pathways that pass, and the headline pathway (A1, +0.035 keV) is the minimum-error combination. `selected = "none"` (line 594) is not true of the claim. |
| `computations/eightfold_way/kaon_pion_selection_and_completeness_probe.py` | SELECTED-INGREDIENT | the script says so itself (`"epistemic_status_mk_mpi": "Selected"`, line 396), but the witness also carries `selected = "none"` (lines 395, 427, 589), which contradicts it. |
| `computations/nuclear/davies_nix_droplet_qalpha_slope_probe.py` | SELECTED-INGREDIENT | the arm declared "Primary" (arm 3) is worse on binding than arm 1 and is primary because it is best on Q_α; the Coulomb radius is switched between observables. |
| `computations/nuclear/fujita_miyazawa_3n_and_bbn_qvalues_probe.py` | SELECTED-INGREDIENT | it imports by name the two deuteron arms with the smallest B(²H) error out of seven, and the minimum-error Δm_np pathway out of five; `selected = "none"` (lines 968, 970) is false of the code path. |
| `computations/nuclear/isobaric_qbeta_wigner_tfs_probe.py` | SELECTED-INGREDIENT | the headline "Q_beta below 10 %" is literally a minimum over three arms, and only one of twelve arms (arm_10, 9.986 %) clears it; that arm is then the baseline of the next producer. |
| `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py` | SELECTED-INGREDIENT | the scorecard arm (arm_4, per the owner-card comments at l.249 and l.1179) is a combination whose parts are kept or dropped by score, and binding and WKB claims are taken from different arms. |
| `computations/nuclear/nilsson_oddodd_qbeta_and_translead_qalpha_probe.py` | SELECTED-INGREDIENT | this is where `k_skew = 4` is introduced, with no derivation and no preregistration cited, and its only visible justification is that it "closes" the 210Po Q_alpha cliff; the headline also quotes each metric from a different arm. |
| `computations/nuclear/simplicial_regime_topological_splice_probe.py` | SELECTED-INGREDIENT | the regime boundary itself is derived (integer identities), but inside the light regime 2H, 6Li, 12C and 16O are routed to bespoke constructions, and the headline arm is the one with those special cases; it beats the uniform arm exactly on those nuclei. |
| `computations/nuclear/surface_symmetry_skin_and_alpha_quartet_probe.py` | SELECTED-INGREDIENT | the three arms that use the *derived* Wigner coefficient score 102-158 % on Q_beta and are not adopted, while the adopted symmetry term is the labelled "Reading"; and the arm promoted by the assertion (arm_4) is the best Q_alpha scorer. |
| `computations/nuclear/unified_2548_nuclide_topological_atlas_weld_probe.py` | SELECTED-INGREDIENT | it adds little of its own (it welds producer 6's light regime onto producer 5's bulk arm) but inherits every selected ingredient of both, and its assertion again takes binding from the y1 arm and WKB from the dn arm. |
| `computations/probes/level_3a_isobaric_symmetry_parabola_probe.py` | SELECTED-INGREDIENT | 18 arms are scored against AME2020 and the docstring headline quotes the best Q_beta arms (59.6 % → 49.5 %, and 41.2 % for a different arm); no measured value enters any arm. |
| `computations/probes/molecular_lvap_h2s_and_bloch_b3_probe.py` | SELECTED-INGREDIENT | the two-loop 1/α term is chosen between a k = 2 and a k = 1 candidate by their pull against CODATA (the description uses the word "selection" and an assertion enforces it); the O–H energy chain reproduces the purged empirical 458.9 to −0.31 % with a factor applied to H2O only. |
| `computations/probes/muon_type_b_discharge_verify.py` | SELECTED-INGREDIENT | the counterterm scale 8G (Borromean volume) with unit coefficient was picked as the one hit out of 22 candidate scales against the measured muon mass, and it is applied to a proton constant "12" that the repo itself records as fitted. |
| `computations/probes/simplicial_hodge_binding_and_composite_qbeta_probe.py` | SELECTED-INGREDIENT | six arms (shell term on/off, origin vs hole star, two kinetic scales, discrete vs star) are scored against AME2020 and the code names one `best_arm`. |
| `computations/probes/spin_orbit_magic_shell_and_yukawa_mirror_coulomb_probe.py` | SELECTED-INGREDIENT | the single-Yukawa form factor is chosen over the double-Yukawa and bare forms by error and a Spearman gate against AME, with a special spacing switched in for A = 3; the "derived" magic numbers come from a hard-coded shell-model level order. |
| `computations/probes/tf_cg_half_twist_k2_ladder_unification_probe.py` | SELECTED-INGREDIENT | ten arms are scored against AME2020, different arms supply different headline numbers, and the pion-sphere kinetic scale is preferred over the lattice scale by an assertion on the scores. |
| `computations/probes/type_b_higgs_pole_split_probe.py` | SELECTED-INGREDIENT | same selected 8G scale and fitted "12" as producer 1 for the muon row; the n–p row takes one of several computed characters ("Primary") and is compared with a lattice number, not a measurement. |
| `computations/standard_model/coupled_qou_beyond_sm_predictive_probe.py` | SELECTED-INGREDIENT | the script reports everything side by side with `selected = "none"`, but the scorecard reads the one rung (k_H = 2) where m_b lands within about 1σ, the one seesaw arm of three that matches, and the best of five atomic profiles on the better of two nuclear cores; the alpha half-lives also take measured masses as inputs. |
| `computations/standard_model/heavy_quark_unification_rg_probe.py` | SELECTED-INGREDIENT | the asserted m_t, m_b, m_c, m_s come from one arm each out of 6 x 2 (top) and 5 x 4 (bottom/charm) alternatives, and the asserted arm is the closest to PDG in every case; `selected = "none"` is not true of the code path. |
| `computations/standard_model/seesaw_pmns_weinberg_lock_probe.py` | SELECTED-INGREDIENT | the asserted neutrino spectrum and mixing angles are the best arms of two candidate lists, and the solar angle is taken at a different phase from the Jarlskog invariant in the same assertion. |
| `computations/standard_model/weinberg_two_stage_chiral_threshold_probe.py` | SELECTED-INGREDIENT | the headline sin^2 theta_W row is the best of 96 (model x N_H x M_R x M_U) combinations, and tau_n additionally takes the measured phase-space factor f = 1.6887 as a model input. |
| `computations/cosmology/jwst_lrd_q_throat_95dps.py` | HAS-UNEXPLAINED-LITERALS | `selected = "none"` is true of the code path (all three α arms carried through), but the grid, the rim ceiling and the α-polynomial coefficients are bare literals. |
| `computations/nuclear/deuteron_triton_coupled_tensor_probe.py` | HAS-UNEXPLAINED-LITERALS | in itself (no arm is declared best and no accuracy is asserted on B(²H)); but see the next producer, which selects from these arms. One selected ingredient inside: the continuum form of the Coulomb split. |
| `computations/nuclear/otsuka_monopole_tensor_pf_probe.py` | HAS-UNEXPLAINED-LITERALS | three positive binding terms with hand-written normalisations are added to a baseline that underbinds by 3.6 %; all four arms are reported and none is singled out by score, so I do not call it Selected. |
| `computations/probes/borromean_diquark_quadrupole_split_probe.py` | HAS-UNEXPLAINED-LITERALS | no measured input and no in-script candidate list, but the result is `q0^(-1/2) × R_Bor × m_p` where the exponent −1/2, the scale m_p and the [2]³ normalisation are assumptions (packaged in a Lean hypothesis class), and the "quadrupole" label is not what the code computes. |
| `computations/standard_model/miyazawa_mu_twostage_mb_and_cat6_scales_probe.py` | HAS-UNEXPLAINED-LITERALS | the script itself asserts only identities and reports every arm, so `selected = "none"` holds inside it, but it is a menu (any scorecard row taken from it is a pick) and it inherits the selected ingredients of heavy_quark_unification_rg_probe.py. |
| `computations/standard_model/sm_completeness_and_obstructions_probe.py` | HAS-UNEXPLAINED-LITERALS | the counting and identity content is clean, but the one data-facing assertion (muon mass to under 2 ppb) rests on an uncited coefficient 8·Catalan/3, and the neutrino row reuses the selected seesaw arm. |
| `computations/nuclear/unified_bstarstar_joint_probe.py` | HAS-LITERATURE-IMPORTS | no measured number enters B**(Z,N), but the shell term hard-codes the Mayer–Jensen subshell ordering and the empirical magic numbers, and the functional is a semi-empirical-mass-formula template (Fermi-gas kinetic symmetry, A^-1/2 pairing) whose coefficients are unexplained in the script; six arms mix three Coulomb radii with no rule for which is the model. |

## 6. Scorecard rows that cite each producer

How this map was made: for each witness, the content blocks that reference it were found, and every `ACCURACY.md` table row that links one of those blocks was listed with the label it carries on main today. The arm names are the string keys that `scripts/generate-accuracy-scorecard.py` reads from that witness. A row can cite several producers and then appears under each.

**51 distinct rows** are labelled Conditional today and cite a producer whose verdict is SELECTED-INGREDIENT or EMPIRICAL-INPUT. These are the candidates for relabelling. "Review for Selected" means exactly that: the row inherits the finding only if the value it prints comes from the arm or input the finding names, which the reviewer findings in section 7 give by line number. Where the generator reads an arm by name, compare that name with the finding first.

One case is already settled by the owner and is not a candidate: the headline nuclear rows read `arm_4_combined_ln_shared_hf_pauli_y1` of the Lipkin–Nogami producer, which the owner declared the production arm on 2026-12-10 as "not a selection by score". The reviewer's findings on that producer concern ingredients inside the arm (the Pauli-blocking and deformation terms), not the choice of arm.

**`computations/chemistry/organic-toolbox-95dps.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `arm_A1_tl4_jones_wenzl`.

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 680 | $D_0(\mathrm{C{-}C})$ & $\mathrm{TL}_4$ $\mathrm{C{=}C}/\mathrm{C{\equiv}C}$ multiplicity (`B1`, `0` fit) [14] | Conditional | **review for Selected** |
| 681 | Homologous $\Delta_f H^\circ(\mathrm{CH_2})$, alkane branching & CRT folding (`B2–B3`, `B8`) | Conditional | **review for Selected** |
| 682 | Cycloalkane ring strain $\mathrm{C_3}/\mathrm{C_4}/\mathrm{C_6}$ & benzene $6\pi$ ASE (`B4–B5`) [15] | Conditional | **review for Selected** |
| 683 | Carbonyl $D(\mathrm{C{=}O})$, amide planarity barrier & $[4+2]$ parity (`B6–B7`) [16] | Conditional | **review for Selected** |

**`computations/chemistry/row2-coulson-bent.witness.json`** — producer verdict: SELECTED-INGREDIENT

The generator reads no arm by name (it reads top-level fields).

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 673 | $\theta(\mathrm{NH_3})$ (Coulson–Bent $\tfrac{1}{2}h_A^3$) [8] | Conditional | **review for Selected** |
| 674 | $\theta(\mathrm{H_2O})$ (Coulson–Bent $\tfrac{1}{2}h_A^3$) [9] | Conditional | **review for Selected** |
| 849 | **Heavy cohort ($N=6$) + Fröman Prolate $\Lambda_{\mathrm{FCC}}$ + BCS Kramers Preformation** | Conditional | **review for Selected** |

**`computations/cosmology/jwst-lrd-q-throat.witness.json`** — producer verdict: HAS-UNEXPLAINED-LITERALS

Arms or branches the generator reads by name: `Form_B`, `alpha_em_arms`, `differential_lever_arm_hecke_minus_rydberg`.

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/eightfold_way/cottingham-inelastic-polarizability.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `pathway_A1_typeB_wl_su6_foldy_darwin_reeb`, `pathway_B_borromean_foldy_darwin_4compton`.

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/eightfold_way/kaon-pion-selection-and-completeness.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `arm_0_bare_strong_3x4`, `arm_1_exact_dashen_oneloop_equal_shift`, `arm_3_short_distance_log_resummation`, `arm_4_short_distance_sqrt_resummation`, `arm_5_short_distance_pade11_resummation`, `dashen_and_short_distance_em_arms`.

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/nuclear/bcs-alpha-preformation.witness.json`** — producer verdict: EMPIRICAL-INPUT

The generator reads no arm by name (it reads top-level fields).

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 673 | $\theta(\mathrm{NH_3})$ (Coulson–Bent $\tfrac{1}{2}h_A^3$) [8] | Conditional | **review for Selected** |
| 674 | $\theta(\mathrm{H_2O})$ (Coulson–Bent $\tfrac{1}{2}h_A^3$) [9] | Conditional | **review for Selected** |
| 849 | **Heavy cohort ($N=6$) + Fröman Prolate $\Lambda_{\mathrm{FCC}}$ + BCS Kramers Preformation** | Conditional | **review for Selected** |

**`computations/nuclear/davies-nix-droplet-qalpha-slope.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `arm_1_spherical_davies_nix_droplet`, `arm_3_full_w5n1_davies_nix_droplet_ms_prolate`, `zero_fit_hamiltonian_arms`.

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 584 | Davies–Nix unscreened $1/r$ Yukawa-diffuse Coulomb ($a = \bar\lambda_\pi/2$) + droplet neutron-skin stiffening ($9 J/(4  | Conditional | **review for Selected** |
| 818 | **3D Radial-Star + Davies–Nix $1/r$ Diffuse Coulomb + Droplet Neutron Skin ($A \ge 2$, self-consistent)** | Conditional | **review for Selected** |
| 870 | **3D Davies–Nix $1/r$ Coulomb + Droplet Skin + Myers–Swiatecki Prolate (self-consistent, $A \ge 6$ & heavy $A \ge 150$)* | Conditional | **review for Selected** |

**`computations/nuclear/deuteron-triton-coupled-tensor.witness.json`** — producer verdict: HAS-UNEXPLAINED-LITERALS

Arms or branches the generator reads by name: `zero_fit_dipole_deuteron_and_hall_post_arms`.

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `zero_fit_fujita_miyazawa_and_bbn_arms`.

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/nuclear/isobaric-qbeta-wigner-tfs.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `arm_10_single_yukawa_shared_a_hf_sym_virial_su4_ln_tfs_y20_bw`, `arm_11_single_yukawa_jm4_spliced_shared_a_hf_sym_ln_tfs_y20_bw`, `arm_3_shared_a_hf_nilsson_ln_parabola_no_wigner`, `arm_7_shared_a_hf_2harm_strutinsky_vol_wigner_ln_tfs`.

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 820 | **Shared-$A$ Hellmann–Feynman Nilsson + Inelastic Cottingham $Q_n(q_0)$ + Virial $I^2$ / $4T(T+2)$ (Reading) + Lipkin–No | Conditional | **review for Selected** |
| 823 | **Zero-Fit Hartree–Thomas–Fermi–Scott Neutral-Atomic Comparison Boundary Composite $Q_{\beta^-}$ ($E_h(q_0) = 27.2114\;\ | Conditional | **review for Selected** |
| 871 | **3D Cubic Strutinsky Trans-Lead Cliff Skewness ($k_{\mathrm{skew}}=4$) + Nilsson + Two-Harmonic Damping (self-consisten | Conditional | **review for Selected** |
| 873 | **Zero-Fit Hartree–Thomas–Fermi–Scott Neutral-Atomic $Q_\alpha$ Superadditivity & `6`-Emitter Fröman+BCS WKB ($B_e(Z-2)+ | Conditional | **review for Selected** |

**`computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `arm_0_w8a5_w8a6_tfsd_baseline_y1`, `arm_1_lipkin_nogami_number_projection_y1`, `arm_2_shared_core_hf_shape_relaxation_y1`, `arm_3_pauli_4n_core_blocking_seniority_y1`, `arm_4_combined_ln_shared_hf_pauli_y1`, `arm_5_combined_ln_shared_hf_pauli_dn`.

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 29 | Nuclear rest masses, 2548 nuclei (median; production arm, [witness](computations/nuclear/lipkin-nogami-shared-core-qbeta | Conditional | **review for Selected** |
| 30 | Nuclear binding energy, 2548 nuclei (median; production arm, [witness](computations/nuclear/lipkin-nogami-shared-core-qb | Conditional | **review for Selected** |
| 31 | β⁻-decay energy, 1009 nuclei (median; production arm, [witness](computations/nuclear/lipkin-nogami-shared-core-qbeta-qal | Conditional | **review for Selected** |
| 32 | α-decay energy, 1051 nuclei (median; production arm, [witness](computations/nuclear/lipkin-nogami-shared-core-qbeta-qalp | Conditional | **review for Selected** |
| 160 | Binding energy $B$, nuclei $A \ge 2$ (`2548` measured), median | ? | check by hand (label not parsed) |
| 161 | Nuclear rest mass, nuclei (`2548` measured), median | ? | check by hand (label not parsed) |
| 459 | **Production arm** (active combined configuration: Lipkin–Nogami + shared-$A$-core shape relaxation + Pauli $4N$ blockin | Conditional | **review for Selected** |
| 555 | **Production arm** (active combined configuration: Lipkin–Nogami + shared-$A$-core shape relaxation + Pauli $4N$ blockin | Conditional | **review for Selected** |
| 589 | **Pauli $4N$-core pair blocking + Strutinsky–Lipkin–Nogami number projection across `2,548` nuclides** ($A = 2\dots 270$ | Conditional | **review for Selected** |
| 824 | **Production arm** (active combined configuration: Lipkin–Nogami + shared-$A$-core shape relaxation + Pauli $4N$ blockin | Conditional | **review for Selected** |
| 825 | **Lipkin–Nogami Number-Projected Pairing ($\Delta_{\mathrm{LN}} + \lambda_2 > 0$ at Magic Closures) + Shared-$A$-Core Qu | Conditional | **review for Selected** |
| 874 | **Pauli $4N$-Core Pair Blocking + Lipkin–Nogami Number Projection + Hartree–TFSD `6`-Emitter Derived-$Q_\alpha$ Fröman+B | Conditional | **review for Selected** |
| 876 | **Production arm** (active combined configuration: Lipkin–Nogami + shared-$A$-core shape relaxation + Pauli $4N$ blockin | Conditional | **review for Selected** |

**`computations/nuclear/nilsson-oddodd-qbeta-and-translead-qalpha.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `arm_2_gallagher_moszkowski_sym_shell`, `arm_3_nilsson_gm_strutinsky_skew4`, `arm_4_nilsson_gm_strutinsky_skew4_y20_bw`.

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 586 | Level-crossing-saturated Nilsson quadrupole shell attenuation ($\theta_{\mathrm{eff}}^2 = \theta^2/(1+\theta^2)$) + Gall | Conditional | **review for Selected** |
| 819 | **3D Nilsson Quadrupole Shell Attenuation + Gallagher–Moszkowski Odd-Odd Residual Pairing ($\delta_{np} = 6 w_{\mathrm{t | Conditional | **review for Selected** |
| 871 | **3D Cubic Strutinsky Trans-Lead Cliff Skewness ($k_{\mathrm{skew}}=4$) + Nilsson + Two-Harmonic Damping (self-consisten | Conditional | **review for Selected** |

**`computations/nuclear/otsuka-monopole-tensor-pf.witness.json`** — producer verdict: HAS-UNEXPLAINED-LITERALS

Arms or branches the generator reads by name: `zero_fit_A17_to_56_arms`.

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 583 | Otsuka spin–isospin $(\vec\sigma_1\cdot\vec\sigma_2)(\vec\tau_1\cdot\vec\tau_2)$ monopole tensor shell evolution ($A = 1 | Conditional | keep; name the unexplained constants |

**`computations/nuclear/shared-alpha-octupole-and-gm-spin-qbeta.witness.json`** — producer verdict: EMPIRICAL-INPUT

Arms or branches the generator reads by name: `arm_3_shared_a4_octupole_y30_hexadecapole_y40`, `arm_4_shared_a4_y1_coulomb_octupole_hexadecapole`, `arm_6_gm_subcentroid_spin_attenuation_control`, `arm_7_gm_signed_lande_nordheim_spin_projected`, `derived_3D_arm7_vs_gs_median_pct`.

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 587 | Shared-$(A-4)$ discrete $4Z-6$ single-Yukawa $F_{\mathrm{Y1}}(\xi)$ Coulomb peel + equilibrium virial $+Y_{20}$ + $2\tim | Conditional | **review for Selected** |
| 750 | 3D shared-$A$ Landé–Nordheim GM 6-emitter $Q_{\beta^-}$ & Behrens–Bühring $1\mathrm{u}$/RaE half-lives (`3H..210Bi`) | Conditional | **review for Selected** |
| 821 | **Signed Landé–Nordheim Gallagher–Moszkowski Spin-Projected Composite $Q_{\beta^-}$ + Polar-$\Lambda_{\mathrm{FCC}}$ $Y_ | Conditional | **review for Selected** |
| 823 | **Zero-Fit Hartree–Thomas–Fermi–Scott Neutral-Atomic Comparison Boundary Composite $Q_{\beta^-}$ ($E_h(q_0) = 27.2114\;\ | Conditional | **review for Selected** |
| 872 | **Shared-$(A-4)$ Discrete $4Z-6$ Peel + Virial $+Y_{20}$ + $2\times 2$ Parity-Projected $Y_{30}$ Octupole + Polar-$\Lamb | Conditional | **review for Selected** |
| 873 | **Zero-Fit Hartree–Thomas–Fermi–Scott Neutral-Atomic $Q_\alpha$ Superadditivity & `6`-Emitter Fröman+BCS WKB ($B_e(Z-2)+ | Conditional | **review for Selected** |

**`computations/nuclear/simplicial-regime-topological-splice.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `scored_2542_nuclide_arms`.

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 582 | Unified `B★★` + simplicial/$JM_4$ topological regime splice (`0` fitted thresholds: $\chi(K_A)\ge 1$ for $A\le 4$, $\tau | Conditional | **review for Selected** |

**`computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `arm_2_fock_slater_and_neutron_skin_coulomb`, `arm_4_strutinsky_2h_table_and_k4_quartet`.

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 825 | **Lipkin–Nogami Number-Projected Pairing ($\Delta_{\mathrm{LN}} + \lambda_2 > 0$ at Magic Closures) + Shared-$A$-Core Qu | Conditional | **review for Selected** |
| 875 | **Strutinsky $k^2 = 4$ Periodic-Orbit Second-Harmonic Table Damping + Zero-Fit $3 w_{\mathrm{tet}}(q_0) A^{-1/3} u_p u_n | Conditional | **review for Selected** |

**`computations/nuclear/triton-axial-mec-and-zerofit-h2o-lvap.witness.json`** — producer verdict: EMPIRICAL-INPUT

Arms or branches the generator reads by name: `zero_fit_few_body_and_axial_mec_arms`, `zero_fit_oh_bond_and_lvap_arms`.

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 677 | $L_{\mathrm{vap}}(\mathrm{H_2O})$ (ab initio $Z=8$ Clementi–Raimondi / Slater–Coulson `0` fit) [12] | Conditional | **review for Selected** |
| 748 | Triton ${}^3\mathrm{H} \to {}^3\mathrm{He}$ half-life $t_{1/2}({}^3\mathrm{H})$ ($D$-state + $\Delta(1232)$ axial MEC) | Conditional | **review for Selected** |

**`computations/nuclear/unified-2548-nuclide-topological-atlas-weld.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `arm_0_unspliced_w8a1_bulk_2548`, `arm_1_unified_topological_weld_y1`.

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 588 | **Unified `2,548`-nuclide ($A = 2\dots 270$) 3-regime simplicial topological atlas weld** ($A\in\{2,3\}$ open $K_2/K_3$  | Conditional | **review for Selected** |
| 822 | **Unified `1,013`-Transition ($A = 2\dots 270$) 3-Regime Simplicial Atlas Weld Composite $Q_{\beta^-}$ ($A \ge 2$, `0` f | Conditional | **review for Selected** |

**`computations/nuclear/unified-bstarstar-joint.witness.json`** — producer verdict: HAS-LITERATURE-IMPORTS

Arms or branches the generator reads by name: `joint_zero_fit_arms`.

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/probes/alpha-cluster-dumbbell-be8-and-halo-probe.witness.json`** — producer verdict: EMPIRICAL-INPUT

The generator reads no arm by name (it reads top-level fields).

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/probes/annular-blob-coulomb-and-sylvester-qvalue-probe.witness.json`** — producer verdict: EMPIRICAL-INPUT

The generator reads no arm by name (it reads top-level fields).

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 209 | `rank_two_fermi_hop_qbeta` | ? | check by hand (label not parsed) |
| 210 | `sylvester_blob_qbeta_qalpha` | ? | check by hand (label not parsed) |
| 812 | **3D Sylvester–Blob Wigner Sublattice ($A \ge 2$, $B(1,0)=0$)** | Conditional | **review for Selected** |
| 813 | **Rank-2 Fermi-Hop Sylvester + Discrete FCC Poisson $V_C$ ($A \ge 2$)** | Conditional | **review for Selected** |
| 867 | **3D Sylvester–Blob Wigner Sublattice (self-consistent, $A \ge 6$)** | Conditional | **review for Selected** |

**`computations/probes/borromean-diquark-quadrupole-split-probe.witness.json`** — producer verdict: HAS-UNEXPLAINED-LITERALS

The generator reads no arm by name (it reads top-level fields).

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 197 | `m_n_borromean_quadrupole` | ? | check by hand (label not parsed) |
| 198 | `delta_m_np_borromean_quadrupole` | ? | check by hand (label not parsed) |
| 231 | `q_beta_borromean_quadrupole` | ? | check by hand (label not parsed) |
| 318 | `m_n_borromean_quadrupole` | ? | check by hand (label not parsed) |
| 319 | `delta_m_np_borromean_quadrupole` | ? | check by hand (label not parsed) |
| 320 | `q_beta_borromean_quadrupole` | ? | check by hand (label not parsed) |

**`computations/probes/color-tube-extensive-channel-binding-mass.witness.json`** — producer verdict: EMPIRICAL-INPUT

The generator reads no arm by name (it reads top-level fields).

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 460 | Colour-tube arm: inter-nucleon colour tube (four-hinge octahedral channel) on $T_d$ radial stars, rest mass, all measure | Selected | keep |
| 582 | Unified `B★★` + simplicial/$JM_4$ topological regime splice (`0` fitted thresholds: $\chi(K_A)\ge 1$ for $A\le 4$, $\tau | Conditional | **review for Selected** |
| 583 | Otsuka spin–isospin $(\vec\sigma_1\cdot\vec\sigma_2)(\vec\tau_1\cdot\vec\tau_2)$ monopole tensor shell evolution ($A = 1 | Conditional | **review for Selected** |

**`computations/probes/composite-beta-halflives-and-benchmark-qbeta-probe.witness.json`** — producer verdict: EMPIRICAL-INPUT

The generator reads no arm by name (it reads top-level fields).

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 747 | 3D Sylvester–Watson 6-emitter benchmark $Q_{\beta^-}$ (`3H..210Bi`) | Conditional | **review for Selected** |

**`computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json`** — producer verdict: EMPIRICAL-INPUT

The generator reads no arm by name (it reads top-level fields).

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 245 | `ft_00_superallowed` | ? | check by hand (label not parsed) |
| 246 | `t_half_3h_mirror` | ? | check by hand (label not parsed) |
| 247 | `t_half_137cs_1u` | ? | check by hand (label not parsed) |
| 739 | Superallowed $0^+ \to 0^+$ comparative half-life $\mathcal{F}t$ | Conditional | **review for Selected** |
| 740 | Triton $K_3$ mirror half-life $t_{1/2}({}^3\mathrm{H} \to {}^3\mathrm{He})$ | Conditional | **review for Selected** |
| 741 | First-forbidden unique $t_{1/2}({}^{137}\mathrm{Cs} \to {}^{137}\mathrm{Ba}^*)$ | Conditional | **review for Selected** |

**`computations/probes/level-3a-isobaric-symmetry-parabola.witness.json`** — producer verdict: SELECTED-INGREDIENT

The generator reads no arm by name (it reads top-level fields).

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/probes/molecular-lvap-h2s-and-bloch-b3-probe.witness.json`** — producer verdict: SELECTED-INGREDIENT

The generator reads no arm by name (it reads top-level fields).

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 675 | $\theta(\mathrm{H_2S})$ (Kutzelnigg row-3 switch) [10] | Conditional | **review for Selected** |
| 676 | $L_{\mathrm{vap}}(\mathrm{H_2O})$ (zero-fit Wedderburn $E_{\mathrm{OH}}$) [11] | Conditional | **review for Selected** |

**`computations/probes/muon-type-b-discharge-verify.witness.json`** — producer verdict: SELECTED-INGREDIENT

The generator reads no arm by name (it reads top-level fields).

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/probes/radial-star-qalpha-and-prolate-wkb.witness.json`** — producer verdict: EMPIRICAL-INPUT

Arms or branches the generator reads by name: `radial_star_self_consistent_qalpha_1051_arms`.

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 847 | **`238U` + Fröman Prolate $\beta_2^{\mathrm{FCC}}=0.289$ + $S_{\mathrm{mid}}=25/54$** | Conditional | **review for Selected** |
| 848 | **Heavy cohort ($N=6$) + Fröman Prolate $\Lambda_{\mathrm{FCC}}$ + Seniority** | Conditional | **review for Selected** |
| 849 | **Heavy cohort ($N=6$) + Fröman Prolate $\Lambda_{\mathrm{FCC}}$ + BCS Kramers Preformation** | Conditional | **review for Selected** |
| 850 | **Extended 24-decade cohort ($N=12$) + Fröman Prolate + BCS Kramers** | Conditional | **review for Selected** |
| 870 | **3D Davies–Nix $1/r$ Coulomb + Droplet Skin + Myers–Swiatecki Prolate (self-consistent, $A \ge 6$ & heavy $A \ge 150$)* | Conditional | **review for Selected** |

**`computations/probes/simplicial-hodge-binding-and-composite-qbeta.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `self_consistent_arms`.

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/probes/spin-orbit-magic-shell-and-yukawa-mirror-coulomb-probe.witness.json`** — producer verdict: SELECTED-INGREDIENT

The generator reads no arm by name (it reads top-level fields).

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 585 | Framing Thomas–Dirac spin–orbit magic closures ($E_{\mathrm{TD}} = 0.4537\;\mathrm{MeV}$, exact cumulative magic peaks ` | Conditional | **review for Selected** |

**`computations/probes/tf-cg-half-twist-k2-ladder-unification.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `self_consistent_arms`.

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/probes/type-b-higgs-pole-split-probe.witness.json`** — producer verdict: SELECTED-INGREDIENT

The generator reads no arm by name (it reads top-level fields).

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 193 | `m_mu_type_b` | ? | check by hand (label not parsed) |
| 196 | `delta_m_np_strong_type_b` | ? | check by hand (label not parsed) |
| 314 | `m_mu_type_b` | ? | check by hand (label not parsed) |
| 317 | `delta_m_np_strong_type_b` | ? | check by hand (label not parsed) |

**`computations/standard_model/ckm-full-3gen-jarlskog.witness.json`** — producer verdict: EMPIRICAL-INPUT

Arms or branches the generator reads by name: `candidate_arms`.

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/standard_model/coupled-qou-beyond-sm-predictive.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `sqrt_dm31_seesaw_arms_meV`, `w8a1_arm3_davies_nix_octupole_hexadecapole`.

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 823 | **Zero-Fit Hartree–Thomas–Fermi–Scott Neutral-Atomic Comparison Boundary Composite $Q_{\beta^-}$ ($E_h(q_0) = 27.2114\;\ | Conditional | **review for Selected** |
| 873 | **Zero-Fit Hartree–Thomas–Fermi–Scott Neutral-Atomic $Q_\alpha$ Superadditivity & `6`-Emitter Fröman+BCS WKB ($B_e(Z-2)+ | Conditional | **review for Selected** |

**`computations/standard_model/electroweak-unitarity-triangle.witness.json`** — producer verdict: EMPIRICAL-INPUT

The generator reads no arm by name (it reads top-level fields).

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/standard_model/heavy-quark-unification-rg.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `bottom_charm_georgi_jarlskog_arms`, `charm_arms`, `top_sector_arms`.

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/standard_model/higgs-quartic-plancherel-rg.witness.json`** — producer verdict: EMPIRICAL-INPUT

Arms or branches the generator reads by name: `arm_a_uq_su2_plancherel_higgs_predictions`.

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json`** — producer verdict: HAS-UNEXPLAINED-LITERALS

Arms or branches the generator reads by name: `singlet_1s0_crossover_Elab_arms`, `singlet_a_s_arms`, `triplet_a_t_arms`.

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 415 | Bottom-quark mass $\overline{m}_b(\overline{m}_b)$ (two-stage Sweedler $M_{H_2}^{(k_H)}$ running) | Conditional | keep; name the unexplained constants |
| 633 | Coupled 3-stage $M_{H_2}^{(k_H=2)} + M_{4C}^{(k_U=7)} + M_R^{(k_R=14)}$ $\sin^2\theta_W(M_Z)_{\overline{\mathrm{MS}}}$ | Conditional | keep; name the unexplained constants |
| 749 | Nucleon magnetic-moment ratio $\mu_p/\mu_n$ (two-pion $G$-parity Miyazawa magnetic MEC) | Conditional | keep; name the unexplained constants |
| 951 | Pion-Compton $NN$ scattering lengths $(a_t, a_s)$ & ${}^1S_0$ crossover $E_{\mathrm{lab}}$ ($\bar\lambda_\pi = \hbar c/m | Conditional | keep; name the unexplained constants |
| 952 | Pion-Compton Goldberger–Treiman proton static polarizabilities $(\alpha_E^{(p)}, \beta_M^{(p)})$ ($4\pi f_\pi = m_p g_A$ | Conditional | keep; name the unexplained constants |
| 973 | Pion-Compton hadron deconfinement crossover temperature $T_c$ at $(q_D, q_N)$ | Conditional | keep; name the unexplained constants |

**`computations/standard_model/seesaw-pmns-weinberg-lock.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `Arm_S1_MR_k14_q0_framed_tau_Hecke4h2`.

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/standard_model/sm-completeness-and-obstructions.witness.json`** — producer verdict: HAS-UNEXPLAINED-LITERALS

The generator reads no arm by name (it reads top-level fields).

| ACCURACY.md line | row | label now | proposed |
|---|---|---|---|
| 974 | Exhausted $\Lambda^{\mathrm{even}} K^5$ operator catalog $\mathcal{O}_{\mathrm{QOU}}$ vs `25`/`27`-term Physics Standard | Conditional | keep; name the unexplained constants |
| 975 | 1-generation SMEFT Molien–Weyl Hilbert series ($d\le 6$), $(q-1)$-order filtration, & Row-36 $\ker\rho_{G_{\mathrm{SM}}} | Conditional | keep; name the unexplained constants |

**`computations/standard_model/strong-coupling-upward-rg-audit.witness.json`** — producer verdict: EMPIRICAL-INPUT

Arms or branches the generator reads by name: `arm_type_b_gluon_reflection_dressed`, `side_by_side_ir_anchor_arms`.

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/standard_model/strong-cp-su3-audit.witness.json`** — producer verdict: EMPIRICAL-INPUT

The generator reads no arm by name (it reads top-level fields).

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/standard_model/weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json`** — producer verdict: EMPIRICAL-INPUT

The generator reads no arm by name (it reads top-level fields).

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


**`computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json`** — producer verdict: SELECTED-INGREDIENT

Arms or branches the generator reads by name: `route_b_qou_ir_aem`.

No scorecard table row cites this producer's blocks by label; its values, if used, enter through another row or a footnote.


## 7. Reviewers' full findings

The five reviewer reports follow unedited, with their line-numbered findings tables.

### Batch 1

### Audit batch 0 — nine "zero-fit" producers (read-only)

Method: each producer read in full; witness JSON read for the numbers quoted. Nothing was run, edited or committed.
Classes: S selected, E empirical input, U unexplained literal, L literature import, OK.
Convention used: `m_e` (Cal_e), `q_0` / `m_p = m_e * r_pe` (Cal_q) and the charged pion mass (Cal_pi; `codata_constants.py` line 24 names `M_PI_PM_MEV_VALIDATION` as CAL-3) are allowed inputs. CODATA `h`, `c`, `e`, `N_A` are unit conversions and are not counted.

---

#### computations/chemistry/organic_toolbox_95dps.py
- Witness: computations/chemistry/organic-toolbox-95dps.witness.json; quantities: C-C / C=C / C≡C bond energies and lengths (B1), CH2 increment (B2), three alkane isomerisation enthalpies (B3), ring strain C3/C4/C6 (B4), benzene ASE, polyene UV maxima (B5), D(C=O), n→π* wavelength, amide barrier (B6), Diels–Alder ΔH (B7).
- Verdict: **SELECTED-INGREDIENT** — two arms for the σ-bond scale are declared "selected = none", but every downstream number uses arm A1 (378.07 vs NIST 377 kJ/mol) while arm A2 gives 1297 kJ/mol and is never scored; several per-molecule formulas carry fossils of candidate scanning.

| class | line | what | quote |
|---|---|---|---|
| S | 866, 895, 917–1257 | σ scale: A1 vs A2 "selected none", but A1 feeds all of B2–B7 | `e_sigma_cc = hartree_kjmol / (q_int3 + four - hbar_q)`; A2 `e_sigma_cusachs` only written to the witness (1297.1 kJ/mol, no error column) |
| S | 884–888 | dead `if False` branches = two discarded candidates for the carbon 2p ionisation scale, one of them a bare ratio | `((z_eff_c / two) ** 2) * rydberg_kjmol / q_int3 if False else ((mp.mpf(1126) / mp.mpf(1360)) * rydberg_kjmol if False else ((z_eff_c ** 2) / (four * d_loop * q0)) * rydberg_kjmol)` |
| S | 924–925 | comment states one formula, code uses another; the coded one is closer to NIST (−20.50 vs −20.6; the commented form gives ≈ −21.2) | comment: ``-(q_int3 * w_gem_kjmol - d_loop * w_gauche_kjmol)``; code: `-(q_int3 * w_gem_kjmol - three * w_gauche_kjmol)` |
| S | 1095–1102, 1451–1452 | cyclopropane strain: "Coulson–Dewar" arm 115.07 vs NIST 115; "unrelaxed" arm 133.2; first is the one printed (line 1686) | `three * ((e_sigma_cc / d_loop) * (one - mp.cos(dtheta_c3)) + v3_ethane_kjmol) / d_loop` |
| U | 866 | denominator `[3]_q + 4 − ħ_q` | as above |
| U | 867–868 | π increments `σ·q⁻¹`, `σ·[2]/[3]` | `e_pi1_cc = e_sigma_cc * qi`; `e_pi2_cc = e_sigma_cc * (d_loop / q_int3)` |
| U | 878–880 | bond lengths: factors `q^{3/2}`, `[2]/([2]+h)`, `q⁻²` | `re_cc_1_a = two * r_slater_c_bohr * bohr_angstrom * (q0 * mp.sqrt(q0))` |
| U | 894, 897 | sp3 overlap drops the 2s–2pσ cross term the comment itself lists; extra `/(1+h)` on the triple-bond π | `s_hyb_sp3 = (one / four) * s2s_1 + (three / four) * s2ps_1`; `... / (one + step_h)` |
| U | 917–920 | geminal / gauche weights, C–H scale `E_h/([3]+3)` | `w_gem_kjmol = d_loop * (hbar_q ** 2) * e_sigma_cc` |
| U | 1090, 1105–1108 | torsion barrier `[3]ħ²Eσ`; C4 strain uses a different functional form from C3 (Eσ sin² vs Eσ/2 sin² vs (Eσ/[2])(1−cos)) plus `2*w_gem` | `four * (e_sigma_cc * (mp.sin(dtheta_c4 / two) ** 2) + v3_ethane_kjmol) + two * w_gem_kjmol` |
| U | 1125–1126 | resonance integral `β = Eπ1·h`; ASE = 2β = 142.4, asserted inside the NIST window 140–150 (line 1616) | `benzene_ase_kjmol = two * beta_therm_kjmol` |
| U | 1176–1177, 1185–1199, 1205 | optical hopping `t2 = t1(1−h)`; heteroatom shift `(Z−6)h`; carbonyl root; `r_CN = [2]/[3]` | `t2_opt_kjmol = t1_opt_kjmol * (one - step_h)` |
| U | 1254–1261 | Diels–Alder: carbene offset, conjugation `β/[2]`, ZPVE shift with a bare 12 | `zpve_diels_alder_shift = d_loop * hbar_q * w_gem_kjmol * mp.mpf(12)` |
| U | 830 | α_EM here is `1/(q[9][10] + 2/(3π))`, not the Form-B cubic used by the other eight producers | `alpha_em = one / (q0 * q_bal(9, q0) * q_bal(10, q0) + two / (three * mp.pi))` |
| L | 876–877 | Slater's rules `Z_eff(C) = 13/4` (screening constants fitted to atomic data, Slater 1930) | `z_eff_c = mp.mpf(13) / four` |
| L | 687–723, 895 | Mulliken–Rieke–Orloff overlap formulas (exact); Cusachs/Wolfsberg–Helmholz bond-energy form `2 I S(2−S)/(1+S)` (semi-empirical) | `two * i_c_2p_kjmol * s_hyb_sp3 * (two - s_hyb_sp3) / (one + s_hyb_sp3)` |
| L | 779–805 | Hückel / SSH alternating-hopping polyene model | `predict_organic_spectra` |
| OK | 66–92 | NIST table is read only on the comparison side (checked: no model path reads it) | |
| OK | 513–515 | CRT literals 2010897 / 378062 / 7463 are scaled copies of `[2]`, Eσ, w_gem used only in an integer identity check | |

- Assertion windows (1551–1553, 1583, 1616, 1636–1637) are set around the reference values (e.g. `270 <= λ <= 305`, `70 <= barrier <= 90`).
- Witness: bond energies +0.28 / −1.28 / +0.36 %; lengths −0.76 / +3.05 / +2.77 %; isomerisation max residual 1.79 kJ/mol; polyene λ_max 166/245/312/369 vs 165/217/268/304 nm (drifts badly past N=1); Diels–Alder −172.3 vs −166.
- Confidence: high on the S findings (all visible in code). Not determined: whether the U formulas are derived in the Lean module `OrganicConfinementAndToolbox.lean` (not read). The preregistration was committed the same day, one commit before the probe (`eb9759cbc9` then `0514d589c1`), so it is not independent evidence of pre-commitment.

---

#### computations/chemistry/row2_coulson_bent_probe.py
- Witness: computations/chemistry/row2-coulson-bent.witness.json; quantities: bond angles of CH4, CO2, NH3, H2O, C2H4 (corrected), H2S, H2Se, H2Te.
- Verdict: **SELECTED-INGREDIENT** — the correction amplitude and the per-molecule weights each have a computed alternative, and the reported "closing" arm is the one within 0.05° of experiment in all three cases; the alternative is labelled "control".

| class | line | what | quote |
|---|---|---|---|
| S | 179–180, 207–215 | amplitude `(1/2)(q−q⁻¹)³` (reported) vs `(1/2)(q−1)³` ("control"); witness: NH3 −0.017° vs +0.188°, H2O −0.041° vs +0.180°, C2H4 +0.013° vs +0.587° | `ds_skein_amp = (h_skein ** 3) / two`; `ds_step_amp = (h_step ** 3) / two` |
| S | 202–203, 209–210 | C2H4 weight: "pure sigma" 2/3 (+0.218°) vs "sigma+pi" 1 (+0.013°); the second is written as `coulson_bent_deg` | `f_c2h4_sigma = two / three`; `f_c2h4_sigmapi = one`; comment `(3/2)*(2/3) = 1 sigma+pi double-bond channel` |
| S | 199–200 vs 213–215 | the two arms also use different per-molecule weights (1/2, 2/3, 1 against 1/3, 1, 1/2), so the "control" is not a like-for-like test | `-(one / three) * ds_step_amp`, `-one * ds_step_amp`, `-(one / two) * ds_step_amp` |
| S | 342–351 | pass criterion is agreement with experiment | `abs(err_nh3_bent) < mp.mpf("0.05")` … |
| U | 179 | overall factor 1/2 and the cubic power | as above |
| U | 60, 120 | baseline VSEPR weights: lone pair `q³`, double bond `q²`, bond `q` | docstrings "1 lone pair weight q^3", "1 C=C weight q^2" |
| U | 147–150 | row ≥ 3 branch `κ = (n−2)[3]_q`, closed form with `u²+3` | `kappa = mp.mpf(n_row - 2) * three_q` |
| U | 192–193 | row-2 gate hard-coded 1 / 0 | `gate_row2 = one`; `gate_row3 = zero` |
| L | 155–163 | Coulson directionality `cos θ = −s/(1−s)` (exact orthogonality theorem, not fitted) | `cos_new = -s_new / (one - s_new)` |
| OK | 223–228 | experimental angles used only for errors | |

- Row 3–5 errors are +0.30°, −0.09°, +0.16° (not improved by this producer).
- Confidence: high. Not determined: whether the K_N "heterotypic edge fraction" weights were fixed before the angles were computed.

---

#### computations/cosmology/jwst_lrd_q_throat_95dps.py
- Witness: computations/cosmology/jwst-lrd-q-throat.witness.json; quantities: α_EM(q) Forms A/B/C and their log-elasticities, Hecke and Reeb lever arms, slope ratios, redshift / line-width inflation on a Δq grid. No measured value is compared anywhere in the script.
- Verdict: **HAS-UNEXPLAINED-LITERALS** — `selected = "none"` is true of the code path (all three α arms carried through), but the grid, the rim ceiling and the α-polynomial coefficients are bare literals.

| class | line | what | quote |
|---|---|---|---|
| U | 87–88, 94, 98–100 | α_EM polynomial: `q[9][10] + 2/(3π)`, `[2]/(8π)`, cubic `−H h²`, Form C `H(ζ(3) − Li₃(q⁻²))/(8π)` | `t_em = qv * _qbal(9, qv) * _qbal(10, qv) + mpf(2) / (mpf(3) * pi)` |
| U | 229 | excursion grid; 7.3e-4 has no stated origin (it is in the preregistration, also without a reason) | `grid_labels = ("1e-4", "5e-4", "7.3e-4", "1e-3")` |
| U | 47, 253–255 | 100 km/s thermal reference width | `THERMAL_REF_FWHM_KMS = mpf("100")` |
| U | 242–243 | Tsallis index identified with `ħ_q` | comment "entropic excess q_T - 1 = hbar_q(q_throat)" |
| U (near S) | 275, 425–430 | rim ceiling 1e-6 gives `|Δα/α| = 6.83e-6`, just under the 1e-5 VLT/Keck bound it is asserted against | `u_rim = mpf("1e-6")`; source text "= 6.833e-6 < 1e-5" |
| U | 218 | spin-orbit ladder evaluated on Form C only, although no arm is selected | `kap_ryd_c = arms_info["Form_C"][...]` |
| L | 242–244 | Tsallis q-Gaussian FWHM / FW10M formulas | |
| OK | 46 | speed of light, exact | |

- Confidence: high that nothing is selected against data here (there is no data). This producer makes predictions, not scorecard comparisons.

---

#### computations/eightfold_way/cottingham_inelastic_polarizability_probe.py
- Witness: computations/eightfold_way/cottingham-inelastic-polarizability.witness.json; quantities: Δm_np (five pathways), m_n, Q_β, β_M^(n−p), several electromagnetic self-energy totals.
- Verdict: **SELECTED-INGREDIENT** — five recoil pathways and five Cottingham variants are computed; the "< 2.5 keV" claim is asserted only on the three pathways that pass, and the headline pathway (A1, +0.035 keV) is the minimum-error combination. `selected = "none"` (line 594) is not true of the claim.

| class | line | what | quote |
|---|---|---|---|
| S | 505–527, 574–590 | pathways B-4C −2.10 keV, B-Reeb −2.94, A1 +0.035, A2 +0.87, A3 −7.21; assertions test only B-4C, A1, A2 against a 2.5 keV tolerance | `"tolerance": "2.5"`; source text "|Delta m_np - CODATA| = 2.103 keV < 2.5 keV" |
| S | 397–401, 459–461, 472 | Cottingham term: five variants computed (−1.416, −1.394, −0.800, −0.806 MeV, and totals −0.980, −1.335); Pathway A uses the once-subtracted Reeb-SU(6) one. The spread (up to 600 keV) dwarfs the 2.5 keV claim | `dm_typeb_su6_static_mev = dm_strong_type_b_mev + dm_wl_disp_su6_mev` |
| S | 477–478, 506–523 | recoil fraction: two candidate radii (`1/128` and `1/(96 q²)`), applied as a multiplicative reduction of the whole static splitting; static errors were +8.06 and +11.06 keV, the "recoil" removes −10.2 / −11.0 keV | `delta_fd_4compton = one / c128`; `delta_fd_reeb = one / (ninety_six * (q0**2))` |
| U | 425–446 vs 505–527 | the polarizability subtraction that names the producer does not enter any Δm_np pathway | `dm_pol_dip4_ld_mev` used only in `dm_em_glr_spin2_free_mev` |
| U | 449 | strong splitting `(q²−1)⁴ m_p` | `dm_strong_type_b_mev = ((q0**2 - one) ** 4) * m_p_cal_mev` |
| U | 466–469 | Borromean splitting and its `(q^{-1/2} − 1)` quadrupole factor | `dm_bor_quad_mev = (one / mp.sqrt(q0) - one) * r_bor4 * m_p_cal_mev` |
| U | 370–382 | `Λ_D = m_p/q`, `(√3/2) m_p`; `r_p = 4ħc/m_p`; `m_Δ = [5]/[2]² m_p`; `m_ρ = √(2/3) m_p`; `g_A = (5/3)[3]/[2]²`; `f_π = m_p g_A/(4π)`; quark masses `q m_p/3`, `m_p/3` | `m_rho_q0_mev = mp.sqrt(two / three) * m_p_cal_mev` |
| U | 384–388 | magnetic moments `3/q`, `−2/q`; `g_miy` formula | `mu_p_reeb = three * qi0` |
| U | 428–431 | extra factor `q⁻¹` inside the heavy-baryon χPT polarizability formula | `(alpha_q0 * (g_a0**2) * qi0) / (sixteen * (mp.pi**2) * (f_pi_q0_mev**2) * m_p_cal_mev)` |
| U | 450–455 | `cos θ_W = √(5/8)`, `m_Z` formula with a bare 3/2 | `cos_tw_tree = mp.sqrt(five / eight)` |
| U | 531 | `−5/32` in the uncertainty propagation | `-(five / mp.mpf(32))` |
| L | 188–260 | Walker-Loud–Carlson–Miller and Gasser–Leutwyler Cottingham integrals with a dipole form-factor ansatz (the dipole shape is itself a fit to electron scattering) | |
| L | 426–431, 448–455, 480–483 | HBχPT O(p⁴) β_M; Collins OPE counterterm; De Rújula–Georgi–Glashow hyperfine; Foldy–Darwin term | |
| OK | 340–352, 635–637 | CODATA m_n, Δm_np, and the GLR / WLCM / BMW comparators are comparison-only; `m_p = m_e·r_pe` is Cal_e × Cal_q | |

- Confidence: high. Not determined: whether the `1/(8 (m r)²)` "dilution of the whole splitting" has a derivation in the Lean companion (the Lean file only checks the algebraic identities listed in lines 62–147).

---

#### computations/eightfold_way/kaon_pion_selection_and_completeness_probe.py
- Witness: computations/eightfold_way/kaon-pion-selection-and-completeness.witness.json; quantities: m_K/m_π for 15 fusion pairs and 6 electromagnetic arms; structural completeness checks (no data).
- Verdict: **SELECTED-INGREDIENT** — the script says so itself (`"epistemic_status_mk_mpi": "Selected"`, line 396), but the witness also carries `selected = "none"` (lines 395, 427, 589), which contradicts it.

| class | line | what | quote |
|---|---|---|---|
| S | 319–327, 490–505 | electromagnetic addend: arms 2–5 are four closures of the same jet; arm 3 `(α/π)(1+ln(1+ħ_q))` is the dashboard value (+51.48 ppb) and is pinned by two assertions. Arm 0 (no EM) is −101,553 ppb, arm 1 (Dashen) −1,168,099 ppb, arm 4 +63.7, arm 5 +45.0 | `"name": "arm3_reproduces_canonical_mk_mpi_dashboard_pred"`, `"expected": "3.53711862102"` |
| S | 270–275, 418–423 | pair (3,4): "unique" under axioms S1 and S2; S2 is "highest channel = 6", i.e. the pair is fixed by a rule stated after the fact; the script admits the h=5 ambiguity | `s2_pion_6ceiling = (a + b - 1) == 6`; "(3, 4) is also the unique h = 4 coincidence locus …" |
| U | 266–267 | search range capped at 6 | `for a in range(1, 7)` |
| U | 320, 323, 326 | the resummation forms themselves | `f_log = mp.mpf(1) + mp.log(mp.mpf(1) + hbar_q)` |
| E (harmless) | 382–384 | literature He ground-state energy 2.903724377 E_h and typed triton / ³He masses 2808.921 / 2808.391 MeV, used only inside an identity that cancels them | `b_e_z2 = mp.mpf("2.903724377") * e_h_mev` |
| OK | 250–257, 310 | PDG kaon / pion masses are comparison-only; the empirical pion splitting is used only in a sign diagnostic | comment "validation boundary diagnostic only, NOT an arm input" |

- Confidence: high. The producer is honest in its prose; the defect is the `selected: none` parameter sitting beside a row it classifies as Selected.

---

#### computations/nuclear/bcs_alpha_preformation_probe.py
- Witness: computations/nuclear/bcs-alpha-preformation.witness.json; quantities: α-decay half-lives of 13 Po–U emitters (dex error), preformation factors, cohort medians / means.
- Verdict: **EMPIRICAL-INPUT** — the half-life model takes Q_α from AME2020 mass excesses; the title "zero-fit … half-lives" does not hold.

| class | line | what | quote |
|---|---|---|---|
| E | 250–254, 262–264 | measured Q_α is the WKB input (half-life is exponentially sensitive to it) | `q_ame = (mp.mpf(str(ep["mass_excess_keV"])) - ... ) / thousand` then `froman_prolate_wkb_half_life(zd, ad, q_ame, mu_mev, ...)` |
| E | 204–205, 255–260 | α and daughter masses from AME / CODATA `u` set the reduced mass | `m_alpha_nuc = four * u_mev + mp.mpf(str(ea_he4["mass_excess_keV"])) / thousand - two * m_e_codata` |
| S | 232–235, 383–387 | two chambers C1 `(400,26,10)` and C2 `(400,27,10)`; the assertion and the description take whichever is better per statistic (6-emitter median from C2 0.068, 12-emitter median from C1 0.076, 12-emitter mean from C2 0.080; the other chamber gives 0.081, 0.086, 0.083) | `_median(dex_canon6_c2) < mp.mpf("0.07") and ... and _median(dex_12_gs_c1) < mp.mpf("0.08") and _mean(dex_12_gs_c2) < mp.mpf("0.081")` |
| S | 288–290 | ²³⁴U (−0.36 / −0.35 dex, the worst row) is dropped from the headline cohort as "rotational-branching" | `if nuc != "234U": dex_12_gs_c1.append(abs(dex_c1))` |
| S | 216–230 | "canonical 6" subset flagged by hand; 13 emitters chosen by hand | `("210Po", 84, 210, _nubase_t_half(210, 84), True)` |
| U | 268–271 | N = 126 preformation set to 1/20 by hand | `# Closed N = 126 magic core: Mayer-Jensen closed-core pair overlap 1/10 * 1/2 = 1/20` |
| U | 278–279 | preformation = product of the largest pair amplitude over two levels | `s_bcs_c1 = max(fp_c1) * max(fn_c1)` |
| U | 173, 266 | pairing gap `(3/2) w_tet / √A` | `kramers_scale = (three * w_tet) / two` |
| U | 165 | `r0 = (3/(4π√2))^{1/3} · (3/2) · ħc/m_π` (the 3/2 bond length) | `mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * (three / two) * r_pi_fm` |
| U | 176–178, 181–182, 190–193 | spin-orbit scale, `c_so = E_TD/2`, `d = c_so·10/26` or `10/27`, gap ratios 27/26, 33/26, 7/6, 77/54 | `d_c1 = c_so * mp.mpf(10) / mp.mpf(26)` |
| L | 232–235 | shell-model level scheme (2f7/2, 1h9/2; 2g9/2, 1i11/2) and magic numbers 82, 126 imported from the Mayer–Jensen model | `p_levels_c1 = [(mp.mpf(0), 4), (gap_p_c1, 5)]` |
| L | 106–136, 262 | BCS number equation; Fröman prolate WKB | |
| OK | 58, 216–230 | NUBASE half-lives are comparison-only | |

- Confidence: high on E and on the chamber cherry-pick. Not determined: whether C1 and C2 were both fixed before scoring (the script calls them "pre-registered Lean chamber witnesses"; I did not find the registration).

---

#### computations/nuclear/davies_nix_droplet_qalpha_slope_probe.py
- Witness: computations/nuclear/davies-nix-droplet-qalpha-slope.witness.json; quantities: 36 mirror-pair Coulomb splittings, 2,542 binding energies, 1,051 Q_α, 1,009 Q_β, B(⁵⁶Fe, ²⁰⁸Pb, ²³⁸U), six end-to-end α half-lives.
- Verdict: **SELECTED-INGREDIENT** — the arm declared "Primary" (arm 3) is worse on binding than arm 1 and is primary because it is best on Q_α; the Coulomb radius is switched between observables.

| class | line | what | quote |
|---|---|---|---|
| S | 724–741 | four arms; arm 3 "Primary". Witness: binding median 0.649 % (arm 1), 0.967 % (arm 2), 1.051 % (arm 3); heavy Q_α median 29.3 %, 22.8 %, 16.4 %. The description quotes arm 3 for Q_α and both for binding | `"Primary Wave-5 zero-fit qou-w5n1 closure: ..."` |
| S | 411–414 vs 584 | radius `r0_fcc` (1.172 fm) for the mirror pairs and the WKB, `r0_pi` (1.414 fm) for the binding Hamiltonian; E_C(²⁰⁸Pb) is 791.6 vs 664.5 MeV under the two | `coulomb_davies_nix_pair_mev(z_lo + 1, av, r0_fcc_fm, ...)` vs `ec_dn = coulomb_davies_nix_pair_mev(zi, ai, r0_pi_fm, a_diff_fm, e2_mev_fm)` |
| S | 744–751 | per-emitter seniority factors assigned by hand, with a different assumed configuration per nucleus | `"226Ra": (one / two, "Racah S_mid = 1/2 (1h_9/2^6 x 1i_11/2^2)")` |
| E | 84 | magic numbers put in by hand (they drive the shell term and β₂) | `CLOSURES = (0, 2, 8, 20, 28, 50, 82, 126, 184, 258)` |
| E (minor) | 752–755, 775–780 | AME masses set the reduced mass in the half-life (Q_α itself is derived here, unlike the BCS producer) | `m_d_nuc = mp.mpf(ad) * u_mev + mp.mpf(str(ed["mass_excess_keV"])) / thousand - ...` |
| U | 85, 495–527 | eight "heavy FCC shells" chosen for a least-squares volume/surface projection of the model's own values | `HEAVY_FCC_SHELLS = (68, 104, 140, 180, 216, 240, 276, 312)`; comment "eliminating non-magic facet kinks" |
| U | 207–208 | diffuseness `λ_π/2`; droplet ratio `(9/4) q⁻¹` | `a_diff_fm = lam_pi_fm / two`; `kappa_ss = (nine / four) * q_inv` |
| U | 228, 593, 608 | pairing `(3/2) w_tet/√A`; ⁴He gets a special `+kramers/2` | `b_he4 = strong_cache[(2, 2)][0] + kramers_scale / two - ec_dn` |
| U | 483 | special case for A = 4 | `one if ac == 4 else z_markov` |
| U | 530–538 | shell amplitudes with thresholds `idx >= 4`, `idx >= 3` and triangular numbers | `amp0 = (mp.mpf((idx_c - 1) * idx_c) / two * e_td_mev) if idx_c >= 4 else e_td_mev` |
| U | 540–543, 555 | deformation cores `(56, 78, 100, 132, 164, 208)` and the valence rule | `for c_a in (56, 78, 100, 132, 164, 208)` |
| U | 616–617 | deformation term added as a binding gain `+½ C₂ β₂²` | `db_def = half * c2_stiff * (b2 ** 2)` |
| U | 636 | bare reference 1852.15 MeV (only in a sign check) | `(mp.mpf(185215) / hundred) - b_exp_238` |
| U | 337, 368 | comparison-set cuts `Q_β > 0.01`, `Q_α > 0.5` MeV | `if q_exp > half:` |
| L | 119–134 | Davies–Nix (1976) Eq. 2.16 folding factor (exact formula) | |
| L | 210–215, 604 | Fermi-gas kinetic symmetry coefficient; Myers–Świątecki / Danielewicz droplet form `a/(1+κ A^{-1/3})` | `a_kin_fcc / (one + kappa_ss * ua)` |
| L | 538, 565, 613–616 | Myers–Świątecki parabolic shell function and `exp(−θ²)` damping; Bohr–Wheeler stiffness `(2/5)a_s A^{2/3} − (1/5)E_C` | `c_theta_ms = mp.sqrt(four * mp.pi / five)` |
| OK | 281–400 | AME2020 bindings and the upstream `E_C_corpus` values are comparison / control only | |

- Witness: ΔB(²⁰⁸Pb) = +11.3 MeV, ΔB(²³⁸U) = +19.0 MeV (arm 3); end-to-end half-lives miss by 21 dex (²¹⁰Po), 3.1 (²¹²Po), 1.4 (²²²Rn), 0.08 (²¹⁴Po).
- Confidence: high on the arm and radius findings; medium on the E label for the magic numbers (they may be derived elsewhere in the corpus; not in this script).

---

#### computations/nuclear/deuteron_triton_coupled_tensor_probe.py
- Witness: computations/nuclear/deuteron-triton-coupled-tensor.witness.json; quantities: B(²H), P_D, r_m, Q_d over seven arms; Hall–Post bounds on B(³H), B(³He); ³He–³H Coulomb split.
- Verdict: **HAS-UNEXPLAINED-LITERALS** in itself (no arm is declared best and no accuracy is asserted on B(²H)); but see the next producer, which selects from these arms. One selected ingredient inside: the continuum form of the Coulomb split.

| class | line | what | quote |
|---|---|---|---|
| S | 150–158, 761, 44–45 | two forms of the ³He–³H Coulomb split: continuum 0.7578 MeV (−0.78 %) and discrete 0.7736 MeV (+1.29 %); the continuum one is used for B(³He) and quoted in the header | `delta_ec_3he_mev = watson_coul["delta_E_C_3He_Watson_FCC_continuum_MeV"]` |
| U (near S) | 749–750 | two candidate pion decay constants, 92.97 and 90.54 MeV, both built to land near the measured 92 MeV | `f_pi_hbar_q_mev = hbar_q0 * m_p_mev`; `f_pi_q9_mev = m_p_mev / nine_q0` |
| U | 935–999 | arm matrix has 7 of the 8 combinations; `reeb … q9 … coester_core` is absent with no reason given | `arms_spec = [...]` |
| U | 738–744 | core radius `2λ_p`, charge radius `4λ_p`, `Λ_D = √12 ħc/r_p`, `q^{1/3}` contraction | `r_p_reeb_fm = r_p_bare_fm / q0_cbrt` |
| U | 748, 756 | `g_A = (5/3)[3]/[2]²`; soft core `−½ h m_p` inside `2λ_p` | `v_coester_core_mev = -(one / two) * h0 * m_p_mev` |
| U | 727–728 | neutron mass from `q^{-1/2}` × Borromean splitting | `dm_np_qou = (one / q_half0) * dm_strong_bor` |
| U | 896–912 | convergence study run only on the `q9 + Reeb` arm | `_eval_potentials(r_reeb_400, v0_q9_mev, eta_reeb, zero)` |
| L | 178–271 | Machleidt–Holinde–Elster dipole-regularised one-pion exchange (the cutoff is fitted in the original; here set by `Λ_D`) | |
| L | 548–613 | Hall–Post bound; Feshbach reduction | |
| OK | 764–774 | AME bindings, CODATA radii, `r_m = 1.97507`, `Q_d = 0.2859` are comparison-only | |

- Witness: B(²H) errors across arms −72.6, −42.8, −39.0, +3.26, −44.7, −1.87, +3.21 %; Q_d errors +19.5 … −17.9 %. Hall–Post upper bounds on B(³H) are 16.7–27.4 MeV against 8.48 measured, so they constrain nothing.
- Confidence: high.

---

#### computations/nuclear/fujita_miyazawa_3n_and_bbn_qvalues_probe.py
- Witness: computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json; quantities: B(²H, ³H, ³He, ⁴He, ⁶Li, ⁷Li, ⁷Be, ¹²C, ¹⁶O) over four arms; 12 BBN Q-values; 12 fuel Q-values; d+d mirror split; tritium Q_β.
- Verdict: **SELECTED-INGREDIENT** — it imports by name the two deuteron arms with the smallest B(²H) error out of seven, and the minimum-error Δm_np pathway out of five; `selected = "none"` (lines 968, 970) is false of the code path.

| class | line | what | quote |
|---|---|---|---|
| S | 441–450 | deuteron input: arms `reeb_unimodular_dipole_hbar_q_coester_core` (−1.87 %) and `bare_dipole_q9_coester_core` (+3.26 %) are read; the other five (down to −72.6 %) are not | `deut_reeb_hq = dt_wit[...]["reeb_unimodular_dipole_hbar_q_coester_core"]` |
| S | 452–461 | Δm_np input: pathway A1 (+0.035 keV, the best of five) and B-4C | `["pathway_A1_typeB_wl_su6_foldy_darwin_reeb"]["dm_np_pred_MeV"]` |
| S | 430, 771, 1073 | continuum Coulomb split (−0.78 %) used for ³He and asserted; discrete (+1.29 %) only reported | `b3he_v = b3h_v - ec_3he_watson_cont` |
| S | 621–641, 643–696 | four arms are hand-picked pairings (`ħ_q` with the Reeb cutoff three times, `[9]_q` with the bare cutoff once), matching the two deuteron arms that bind correctly; the full 2×2×3 matrix is not run | `arms_config = (...)` |
| S | 774–786 | cluster formulas written per nucleus: one bridge bond for ⁶Li, a different hinge for ⁷Li / ⁷Be, a 3/4-capped hinge for ¹²C / ¹⁶O, a mixed recipe for ¹¹B; baseline errors of +27.8 % (⁶Li), +14.7 % (⁷Li), −10.6 % (¹²C) drop below 1 % | `h_aa_net = (three / four) * (two * b_pair + w3_v) - vc_aa_mev`; `b11b_v = two * b4_v + b3h_v + h_aa_net + two * (h_a3_strong - vc_a3_li7_mev)` |
| U | 532 | A = 3 baseline composition | `b3_base_contact = two * b_pair + (one / two) * b_like + w_face` |
| U | 434, 544–545 | bond length `(3/2) λ_π`, evaluation point `x = 3/2`, centrifugal gap `6ħ²/(m_p l²)` | `x_fcc = three / two` |
| U | 536–542 | touching radii `r0(4^{1/3} + A^{1/3})` | `r_touch_ad_fm = r0_fcc_fm * (mp.cbrt(four) + mp.cbrt(two))` |
| U | 622–623, 629–640 | D-state rules: Rayleigh–Schrödinger gap; `P_D(A) = (A−2)P_D(²H)`; `3/2` and `3` multiples | `pd4_ex = two * pd_2h_reeb_hq` |
| U | 508, 512–518 | `m_Δ = [5]/[2]² m_p`, `g_A`, two `f_π`, two `Λ_D` (as in the deuteron producer) | |
| L | 515, 524 | SU(6) quark-model ratio 72/25 (group theory, not fitted); Fujita–Miyazawa strength with −2/81 | `r_su6_nd = seventy_two / twenty_five` |
| L | 96–112 | standard 12-reaction BBN network | |
| OK | 174–364 | exact spin–isospin traces (27/2, 54, −729, …) are computed, not typed in | |
| OK | 462, 547, 872–900 | CODATA Δm_np and AME values are comparison-only | |

- Assertion thresholds (0.8 %, 5 %, factor 40; lines 828, 840, 1074) sit just above the achieved values (0.765 %, 2.7 %, 43.2).
- Witness: ⁴He +0.07 … +0.77 %; BBN median 0.66 – 2.33 % by arm; best arm is the `[9]_q` + bare one.
- Confidence: high on the imports (literal key names). Medium on the cluster formulas: they may follow rules stated in `AlphaClusterDumbBellAndHaloGeometry` (#13276), which I did not read; in this script they are bare.

---

#### Summary
1. Of nine producers, six carry a selected ingredient (organic toolbox, row-2 Coulson–Bent, Cottingham, kaon–pion, Davies–Nix, Fujita–Miyazawa), one uses a measured value inside the model (BCS α-preformation: AME2020 Q_α), and two are only unexplained-literal cases (JWST throat, deuteron–triton); none is clean.
2. `selected = "none"` is false of the code path in Cottingham (assertions cover only the passing pathways), Fujita–Miyazawa (reads the two best deuteron arms and the best Δm_np pathway by name) and organic toolbox (arm A2 is 244 % off and never used); kaon–pion states "Selected" and "none" in the same witness.
3. The selection chains: deuteron (7 arms, −73 % … +3 %) → Fujita–Miyazawa takes the two within ±3.3 %; Cottingham (5 pathways) → Fujita–Miyazawa takes A1 (+0.035 keV). Any scorecard row built on the Fujita–Miyazawa witness inherits both.
4. Recurrent bare literals across the batch: `(3/2)λ_π` bond length, `r_p = 4λ_p`, `f_π ∈ {ħ_q m_p, m_p/[9]_q}`, `g_A = (5/3)[3]/[2]²`, `m_Δ = [5]/[2]² m_p`, pairing `(3/2)w_tet/√A`; none is derived or cited in these scripts (Lean companions not read).
5. Not checked: the Lean modules and the upstream helper modules (`tetrahedral_3d_simplicial_binding`, `radial_star_qalpha_and_prolate_wkb_probe`, `coulomb_energy`), which may contain further fitted or selected ingredients feeding the three nuclear producers.


### Batch 2

### Audit batch 1 — nine nuclear producers (read-only)

Method: every producer read in full; every witness skimmed (per-arm scores extracted). Classes:
S selected, E empirical input, U unexplained literal, L literature import, OK. Line numbers refer to
the producer file named in the section heading unless another file is named.

Scores quoted from the witnesses are medians in percent unless stated.

#### Shared ingredients (appear in producers 1, 2, 3, 5, 7, 9 unless noted; listed once, cited per producer below)

These blocks are copy-pasted between the bulk producers. Line numbers are from
`computations/nuclear/isobaric_qbeta_wigner_tfs_probe.py` (P1); the same code is in the others.

| id | class | P1 line | what | quote |
|---|---|---|---|---|
| SH1 | U | 510 (build 494-507) | Shell-table skew `k_skew = 4`, applied only for closure index >= 4 (i.e. above 28) | `sh_tbl_skew4 = build_shell_table(four)`; `sk = k_skew if idx_c >= 4 else mp.mpf(0)`. Origin is producer 3, docstring l.35-36: "`k_skew = 4`, `5 : 1` outward-particle to inward-hole cliff ratio above `Z, N >= 28`". No derivation of 4. |
| SH2 | U | 498-499 | Shell amplitude ladder `(i-1)i/2 * E_TD` for i>=4, `i(i+1)/2 * E_TD` for i>=3, else `E_TD` | `amp0 = (mp.mpf((idx_c - 1) * idx_c) / two * e_td_mev) if idx_c >= 4 else e_td_mev`. Thresholds 3 and 4 uncited. |
| SH3 | L | 92 | Magic numbers incl. extrapolated 184, 258 | `CLOSURES = (0, 2, 8, 20, 28, 50, 82, 126, 184, 258)`. Producer 5 l.16-17 admits: "combined with standard Mayer-Jensen subshell quantum numbers `(N_osc, l, j)` in `CLOSURES` and `CHAMBER_ORDERED_SUBSHELLS_30`". Producer 2 l.425-438 checks 7 of them against a q0 spectrum; 184 and 258 are not checked. |
| SH4 | L | 841-843 (P2 l.249-254) | Pairing `3 w_tet/sqrt(A)` (and `(3/2) w_tet/sqrt(A)` "kramers") | Producer 2 l.252-253 states it itself: "strength G: a labelled reading, NOT derived -- the gap used below, (3/2) w_tet(q0)/sqrt(A), is the empirical 1/sqrt(A) form with the model w_tet scale". Coefficient 3 vs 3/2 switches between arms (P3 l.556 vs l.580). |
| SH5 | U | 842 | Odd-odd pn term `6 w_tet / A` | `dnp = (six * w_tet) / am` (Gallagher-Moszkowski named; the 6 and the 1/A are not derived). |
| SH6 | U | 839, 913 | Deformed gap `((7 - theta^2)/2) w_tet/sqrt(A)` in the Q_beta path only | `pu_mid = ((seven - theta2_mid) / two) * w_tet / mp.sqrt(am)`. So Q_beta uses 3.5 w_tet while the binding table uses 3 w_tet: Q_beta is not the difference of the model's own bindings. |
| SH7 | U | 251 | Surface-symmetry stiffness `kappa_ss = (9/4)/q0` | `kappa_ss = (nine / four) * q_inv`. Uncited. |
| SH8 | S (labelled Reading) | 808 | Symmetry term `2 a_kin D(D+2)/A`, D=|N-Z| | Producer 2 l.1061-1062: "D(D+4) = 4T(T+2) half: shape and coefficient Reading (virial), not derived (owner card 2026-12-11)". P1 scores four alternatives: parabola 15.63, full D(D+4) 21.58, D(D+2) 11.26; P7 scores three *derived* kappa_W forms at 102-158 % Q_beta. The retained form is the best-scoring non-derived one. |
| SH9 | U | 249-250 | Two different radii and a diffuseness: `r0_pi = lam_pi` for Coulomb, `r0_fcc` for WKB/Fermi energy, `a = lam_pi/2` | `r0_pi_fm = lam_pi_fm`; `a_diff_fm = lam_pi_fm / two`. Which radius goes where is not justified. |
| SH10 | S | 334-346 | Coulomb form factor: Davies-Nix double Yukawa (`dn`) vs single Yukawa (`y1`) | Binding 1.181 -> 0.5611 on switching dn->y1 (P5 arm_3 -> arm_4); WKB 0.829 -> 1.978 the other way. Later producers keep y1 for bindings and quote dn for WKB (P2 l.1476, P9 l.1185). |
| SH11 | U | 91, 300-309 | `a_vol`, `a_surf` from a 2-parameter least-squares line through the model's own values at 8 hand-listed cluster sizes | `HEAVY_FCC_SHELLS = (68, 104, 140, 180, 216, 240, 276, 312)`. Fit is to model output, not data (so not E), but the 8 sizes and the A^(-1/3) form are uncited. |
| SH12 | U | 639 | Valence "openness" map `dv = 4fp(1-fp) * 4fn(1-fn) * dv_max` | `dv_cont = four * fp * (one - fp) * four * fn * (one - fn) * mp.mpf(dv_max)` |
| SH13 | U | 654, 814 | Deformation saturation `b2/sqrt(1+theta^2)` and shell damping `exp(-theta^2)` (`exp(-4 theta^2)` for the skew harmonic, l.818) | `b2_eff = b2_raw / mp.sqrt(one + (theta_raw ** 2))` |
| SH14 | U | 983 | Alpha preformation `S = 1/20` hard-wired when N = 126 (i.e. for 210Po only) | `if np_ == 126: s_bcs = one / mp.mpf(20)` |
| SH15 | U | 770-771 | BCS level energies `27/26 E_TD`, `33/26 E_TD`, degeneracies 4,5 / 5,6 | `p_levels_c1 = [(mp.mpf(0), 4), ((mp.mpf(27) / mp.mpf(26)) * e_td_mev, 5)]` |
| SH16 | E | 522, 966-971 | AME2020 mass excesses of 4He and of the daughter enter the WKB reduced mass | `m_alpha_nuc = four * u_mev + mp.mpf(str(ea_he4["mass_excess_keV"])) / thousand - two * m_e_codata`; `mu_mev = (m_d_nuc * m_alpha_nuc) / (m_d_nuc + m_alpha_nuc)`. Small numerically, but it is a measured mass inside the half-life formula. |
| SH17 | L | 237-243 | Thomas-Fermi + Scott atomic binding `E_h (0.7687 Z^(7/3) - Z^2/2)` | `c_tf_roberts = mp.mpf(1225) / (mp.mpf(144) * ((twelve * mp.pi) ** (two / three)))`. Theory coefficients, not fitted; fine as an import. |
| SH18 | OK | 134-189 | Free-neutron Q_n from q0, alpha(q0), Cal_e, Cal_q | uses `m_e_codata`, `r_pe_codata` only. |
| SH19 | OK/U | 545, 591 | Cohort cuts `Q_beta > 10 keV`, `Q_alpha > 0.5 MeV` | comparison side only; they shape the medians but are not model inputs. |

Light-regime shared block (from `simplicial_regime_topological_splice_probe.py`, P6; reused in 1, 2, 5, 7, 9):
see P6 findings L1-L8.

Preregistration: for all five producers that cite a `PREREGISTRATION_*.md`, the preregistration file and
the producer script were first committed at the same second (e.g. isobaric: both
2026-12-09T19:00:44+01:00; lipkin-nogami: both 2026-12-10T01:03:48+01:00), and three of the five
preregistrations have 4-5 later commits. "Pre-registered prior to execution" is not shown by git.

---

#### computations/nuclear/isobaric_qbeta_wigner_tfs_probe.py
- Witness: computations/nuclear/isobaric-qbeta-wigner-tfs.witness.json; per arm (12 arms): 2,542-nuclide binding median, 1,009-transition Q_beta median / mean keV / parity classes / exothermic count, 1,051 Q_alpha median, Q_alpha(208Pb), 6-emitter WKB dex; scalars Q_n(q0), TFS electron rearrangement.
- Verdict: SELECTED-INGREDIENT — the headline "Q_beta below 10 %" is literally a minimum over three arms, and only one of twelve arms (arm_10, 9.986 %) clears it; that arm is then the baseline of the next producer.
- Findings table:

| class | line | what | quote |
|---|---|---|---|
| S | 1160-1161 | Headline assertion takes the best of three arms | `and min(a9["_raw_qb_med"], a10["_raw_qb_med"], a11["_raw_qb_med"]) < mp.mpf(10)`. Witness: arm_9 10.55, arm_10 9.986, arm_11 10.11. |
| S | 784-797 | 12 arms differing in symmetry form, shell table, Bohr-Wheeler factor, Coulomb form, deformation profile set; arm_10 is carried forward | Producer 5 `arm_0_w7a5_shared_a_baseline` reproduces arm_10 exactly (0.8605 / 9.986 / 25.42). Choice criterion visible in the code is the score. |
| S | 799-808 | Four symmetry-energy forms tried | `"parabola"`, `"full_su4"` (D(D+4)), `"droplet_par_vol_wigner"`, default D(D+2). See SH8. |
| U | 791, 909-910 | Bohr-Wheeler factor `5/(4 pi)` on/off and an `eta_bw/8` vs `stiff/4` relaxation coefficient that differs by branch | `eta_bw = (two * bw_fac) if bw_fac > mp.mpf(0) else one` |
| U | 600, 605 | Core sets: 6 hand-listed cores vs "all cores with zf,nf >= 28" vs ">= 2"; choice varies by arm | `cores_w7a2 = (56, 78, 100, 132, 164, 208)` |
| U | 874-879 | For the y1 arms the Q_beta step silently switches shell table to `sym_1h`/`skew4_2h` regardless of the arm's own `sh_mode` | `elif iso_ws_mode in ("y1_sym", "y1_sym_jm4_splice"): iso_sh_mode = "sym_1h"` |
| L/U/E | — | SH1-SH17 all apply | |
| OK | 229-233 | Q_n(q0) vs CODATA | comparison only. |

- Confidence: high on the selection finding (it is in the assertion text). Could not determine from the code whether arm_10 was named as primary in the preregistration before the run (same-second commit).

#### computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py
- Witness: computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json; per arm (6 arms): 2,548 binding and rest-mass medians, Q_alpha 1,051 / A>=150 / 150-209, Q_alpha(208Pb), 6-emitter WKB, Q_beta 1,013 and 1,009 medians and parity classes; LN gap profile.
- Verdict: SELECTED-INGREDIENT — the scorecard arm (arm_4, per the owner-card comments at l.249 and l.1179) is a combination whose parts are kept or dropped by score, and binding and WKB claims are taken from different arms.
- Findings table:

| class | line | what | quote |
|---|---|---|---|
| S | 1470-1476 | Binding/Q_alpha claims from the y1 arm, WKB "< 1 dex" from the dn arm | `and a5["_raw_wkb_med"] < one`. Witness: arm_4 (y1) B 0.557, WKB 1.348; arm_5 (dn) B 1.175, WKB 0.894. |
| S | 975-1008 | Pauli blocking term defined only at closures {50, 82, 126} with exactly one valence pair, docstring lists the nuclei it is built to leave alone and the mass band it is built to lift | `if zf in (50, 82, 126) and (zi - zf) == 2:`; docstring l.981-983: "preserving `204Hg`, `206Pb`, `208Pb`, `210Po`, and `212Po`, lifting open-shell `150 <= A < 210` emitters". Effect: WKB 1.937 -> 1.083. |
| S | 928-948 | Deformation openness `eta = up*un + 1/4[(1-up) nu_n^3 + (1-un) nu_p^3]`, docstring states the target nuclei | l.931-932: "preserving spherical `208Pb` and `210,212Po` while polarizing mid-shell neutron-open `Pt/Hg/Pb/Po` isotopes in `180 <= A < 210`". The 1/4 and the cube are uncited. |
| U | 1113-1114 | Q_beta step always uses single-Yukawa Coulomb, even in the dn arm | `ec_i = ec_single_yukawa(za, aa, r0_pi_fm)` inside `eval_q_beta_neutral`, no `coul_mode` test. Hence arm_4 and arm_5 Q_beta are identical (9.631). |
| U | 1070 vs 1131 | Binding uses the skew-4 shell table, Q_beta uses the symmetric table | `sh_sph = (sh_tbl_skew4[zi] + ...)` vs `sh_raw_i = (sh_tbl_sym[za] + sh_tbl_sym[na])` |
| U | 449, 464, 475 | LN solver reference mass `A = 150`, window `mw = 10`, Strutinsky width = hbar-omega | `a_ref_ln = mp.mpf(150)`; `mw = 10` |
| U | 1159-1162 | Cap `min(1, theta^2)` and `exp(-4 theta^2)` damping of the LN quench | `th_ln = min(one, th2_mid)` |
| U | 973 | Spin factor `1 + (1/3) sigma_pn` | `return base_6 * (one + (one / three) * sigma_pn)` |
| U | 1074-1076 | Hexadecapole stiffness `a_surf A^(2/3) - (5/27) E_C` and the `comp_42` coupling | `c4_bw = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_val)` |
| L | 396 | Bohr-Mottelson oscillator spacing form | `hw_bm_pref = (five / four) * ((hbar_c_mev_fm ** 2) / (m_p_pred * (r0_fcc_fm ** 2))) * ((three / two) ** (one / three))` |
| L | 214 | Dirac-Schwinger Z^(5/3) atomic term | `c_ds_tietz_schwinger = (mp.mpf(22) / (nine * (mp.pi ** 2))) * ((four / three) ** (one / three))` (theory coefficient). |
| L (self-declared) | 249-254 | Pairing strength | see SH4. |
| OK | 399 | Orbit-orbit coefficient `(q0-1)/(4 q0^2)` replacing the literature 11/500 | a genuine reduction of a fitted literal. |
| OK | 599-602 | LN ratio cap 23/20 removed by owner card | a genuine reduction. |
| OK | 209 | Q_beta uses the scored neutron `m_n_pred - m_p_pred - m_e` | consistent, rests on the named conjecture C3. |
| E | 355, 1255-1260 | AME masses in WKB reduced mass | SH16. |
| — | — | SH1-SH3, SH5-SH15 apply | |

- Confidence: high. Could not determine whether the witness's `lipkin_nogami` ingredient or the Pauli term is the one the scorecard row is labelled by; the row should be Selected either way.

#### computations/nuclear/nilsson_oddodd_qbeta_and_translead_qalpha_probe.py
- Witness: computations/nuclear/nilsson-oddodd-qbeta-and-translead-qalpha.witness.json; per arm (5 arms): 2,542 binding, 1,009 Q_beta (+ parity classes, exothermic count), 1,051 Q_alpha, Q_alpha(208Pb), per-nuclide Q_alpha and WKB half-life for 210Po, 212Po, 214Po, 222Rn, 226Ra, 238U.
- Verdict: SELECTED-INGREDIENT — this is where `k_skew = 4` is introduced, with no derivation and no preregistration cited, and its only visible justification is that it "closes" the 210Po Q_alpha cliff; the headline also quotes each metric from a different arm.
- Findings table:

| class | line | what | quote |
|---|---|---|---|
| S | 403, 538, docstring 35-41 | `k_skew = 4` chosen; effect is Q_alpha(210Po) 2.94 -> 4.83 MeV and WKB median 4.69 -> 1.84 dex | docstring: "zero-mean 3D Strutinsky cubic particle-hole skewness (`k_skew = 4`, `5 : 1` outward-particle to inward-hole cliff ratio above `Z, N >= 28`) ... cutting 6-emitter ... median `|dex|` to `1.84 dex`". No other k value is scored in the file, but no derivation of 4 is given either. |
| S | 741-750, 813-835 | Headline mixes arms: Q_beta from arm_2/arm_3, binding 0.860 % from arm_4, WKB from arm_3 | description: "achieving 1.018% (0.860% with Y20 Bohr-Wheeler) ... and 1.84 dex". Witness: arm_3 B 1.018 / Qb 11.32 / WKB 1.836; arm_4 B 0.8605 / Qb 13.46 / WKB 2.279; best Q_beta is arm_1 (10.84). |
| U | 393 | Skew applied only above closure index 4 (Z,N >= 28) | `sk = k_skew if idx_c >= 4 else mp.mpf(0)` |
| U | 539, 594 | Bohr-Wheeler term enters with a minus sign and factor `5/(4 pi)`; producer 5 later flips it to `+ (5/(8 pi))` | here `b_sh = sh_d - bw_fac * c2_bw * (b2_eff ** 2)`; producer 5 l.1213-1216 `"trap_minus_y20"` vs `"virial_plus_y20_half"`. |
| U | 563 vs 578 | Symmetry coefficient `a_kin` in the baseline arm, `2 a_kin` in all others | `e_kin_drop = -(a_kin_fcc / ...)` vs `e_sym = -(two * a_kin_fcc / ...)` |
| U | 244-250 | Test literal `s_cusp_test = 2.1` | identity check only, not in a model value. |
| OK | 526-531 | Hard-coded literature Q_alpha (5.40753 ...) | unused in the model (`_` at l.633); 4.26975 appears only as an assertion threshold (l.832). |
| note | 32, 746-747 | Stale docstring: says arm_2 Q_beta = 10.72 %, witness has 11.15 %; arm_1 15.59 % vs witness 10.84 % | docstring numbers no longer match the witness. |
| — | — | SH2-SH5, SH7, SH9, SH11-SH16 apply | |

- Confidence: high that the row is not a prediction as labelled; medium on calling `k_skew = 4` Selected rather than Unexplained, because the script scores only k=0 and k=4 and I found no record of other values being tried.

#### computations/nuclear/otsuka_monopole_tensor_pf_probe.py
- Witness: computations/nuclear/otsuka-monopole-tensor-pf.witness.json; A=17..56 (327 nuclides) binding mean/median/signed mean, sd/pf cohort (306), 56Fe, 56Ni, 40Ca residuals, for 2 baselines and 4 arms; 19 benchmark nuclides.
- Verdict: HAS-UNEXPLAINED-LITERALS — three positive binding terms with hand-written normalisations are added to a baseline that underbinds by 3.6 %; all four arms are reported and none is singled out by score, so I do not call it Selected.
- Findings table:

| class | line | what | quote |
|---|---|---|---|
| U | 486 | Tensor term `V0 J2/(2A) (U_p - U_n)^2` | `delta_otsuka_var = (v0_val * j2_val / (two * a_mp)) * ((u_p - u_n) ** 2)`; the 1/(2A) and the claim that 2nd-order attraction minus 1st-order repulsion is a perfect square are asserted in a comment (l.484-485). |
| U | 489-490 | "Open-subshell l-weighted quadrupole-pair" term `(b_pair/2)(4ZN/A^2)(sum l * open)` | `delta_open_quad = (b_pair_pivotal / two) * pn_sym * (l_open_p + l_open_n)` |
| U | 496, 498-499 | T=0 condensate `b_pair * open_p * open_n * env` with two ad hoc envelopes `exp(-|N-Z|/2)` or `8/(8+4T(T+1))` | `t0_env = mp.exp(-mp.mpf(abs_i) / two)`; `t0_env = eight / mp.mpf(8 + cas4)` |
| U | 337, 341 | Dipole cutoff `(sqrt3/2) m_p`, optionally times `q0^(1/3)` | `lam_d_bare = (mp.sqrt(three) / two) * m_p_t3`; `lam_d_reeb = (q0 ** (one / three)) * lam_d_bare` |
| U | 332-333 | Two candidate pion decay constants `hbar_q m_p` and `m_p/[9]_q` | both scored; spread 0.02 points, so no selection effect. |
| S (weak) | 607-608 | The arm named primary for the benchmark table is the best-scoring of the four | `if arm_id == "hbar_q_exp_T0": primary_b_map = b_arm`. Witness means 1.753 / 1.774 / 1.754 / 1.776. Difference is negligible. |
| L | 89-101 | Mayer-Jensen level order for N,Z <= 50 written out by hand | `SDPF_ORDERED_SUBSHELLS` |
| L | 459 | Pairing `(3/2) w_tet/sqrt(A)` | SH4. |
| ? | 457 | Coulomb energy read from another witness | `ec_c = mp.mpf(str(r_m["E_C_corpus_MeV"])) if r_m.get("E_C_corpus_MeV") else mp.mpf(0)` — provenance of `E_C_corpus_MeV` not determined (see below). |
| OK | 612 | Arms self-labelled "Conditional" | `scored["epistemic_status"] = "Conditional"` |

- Confidence: medium. Could not determine how `E_C_corpus_MeV` in `mass-table-comprehensive.witness.json` is produced (I found only readers of it, not its writer); if it contains a fitted Coulomb radius the row becomes Empirical. The baseline `#13281` functional itself (imported from `simplicial_hodge_binding_and_composite_qbeta_probe`) was not audited.

#### computations/nuclear/shared_alpha_octupole_and_gm_spin_qbeta_probe.py
- Witness: computations/nuclear/shared-alpha-octupole-and-gm-spin-qbeta.witness.json; per arm (8 arms): binding 2,542, Q_beta 1,009 (+ parity gap), Q_alpha 1,051, Q_alpha(208Pb), WKB; plus Table-3.4a beta emitters (3H, 14C, 60Co, 90Sr, 137Cs, 210Bi): Q_beta and Behrens-Buhring half-lives "at Q_exp" and "at Q_3D".
- Verdict: EMPIRICAL-INPUT — the beta half-life rows use measured excitation energies inside the model Q, measured Q values in the "at Q_exp" column, and per-nuclide matrix-element factors written by hand; the bulk rows additionally rest on a Coulomb-form and sign choice made by score.
- Findings table:

| class | line | what | quote |
|---|---|---|---|
| E | 1482, 1491, 1531 | Measured 137mBa excitation energy subtracted from the model Q | `e_star_137ba_mev = mp.mpf("0.661657")`; `q_3d_br = max(zero, q_3d_arm7_gs - e_star_mev)` |
| E | 1479, 1489 | 60Co branch excitation energy formed from two measured Q values | `q_60co_exp_br = mp.mpf("0.31817")`; spec passes `q_60co_exp_gs - q_60co_exp_br` as `e_star_mev` |
| E | 1533, 1540 | Half-life "at Q_exp" integrates the phase space at the measured endpoint | `t_pred_at_exp_ep = integrate_behrens_buhring_halflife_s(zd, ap, is_1u, b_eff, q_br_exp)`. Witness: median 0.34 dex at Q_exp vs 1.01 dex with the model Q; model Q errors are 3H +33 %, 14C +766 %, 60Co +53 %, 210Bi +76 %. Any scorecard row quoting the 0.34 dex is not a prediction. |
| S | 1487-1492 | Per-nuclide nuclear matrix element: hand-entered `S_MJ` (1, 1, 1/32, 1/12, 1/48, 1/100) and a per-nuclide power of `p_coll` (cubed for 14C, first power for 60Co and 210Bi, absent for 90Sr and 137Cs) | `("14C", ..., (g_a_zero ** 2) * (p_coll ** 3), ...)`, `("60Co", ..., (g_a_zero ** 2) * (one / mp.mpf(32)) * p_coll, ...)`, `("90Sr", ..., (g_a_zero ** 2) * (one / mp.mpf(12)), ...)`. No rule in the script assigns the exponent; 14C is the well-known anomalously slow decay. |
| S | 1053-1061, 1182-1186 | Coulomb form factor switched dn -> y1 between arm_3 and arm_4; arm_4/arm_7 carried forward | binding 1.181 -> 0.5611, Q_alpha 22.71 -> 18.77, but WKB 0.829 -> 1.978 (SH10). |
| S | 1213-1216 | Sign and size of the deformation energy flipped relative to producers 1 and 3 | `if vir_sign_mode == "trap_minus_y20": db_def = -y20_norm * c2_bw * (b2_eff ** 2)` else `db_def = (y20_norm / two) * c2_bw * (b2_eff ** 2)`; described as "virial prolate stabilization sign fix" (l.1594-1595); WKB 2.279 -> 1.301. |
| S | 1059-1060, 1703-1705 | Two odd-odd spin projections tried; the better one is the production arm and the other is renamed "control" | `a7["_raw_qb_med"] < a6["_raw_qb_med"]`; witness 9.727 vs 10.28. |
| U | 408, 412 | Octupole scales `Delta E_3 = 3 E_TD`, `V_3 = (7/(4 pi)) * 3 w_tet`, with `A^(-1/3)` | `delta_e3_mev = three * e_td_mev`; `v3_scale_mev = y30_norm * (three * w_tet)` |
| U | 198-215 | Octupole envelope `(n/n*) ((dM-n)/(dM-n*))^((dM-n*)/n*)`, `n* = 2N-2` | `expo = (dm_mp - ns_mp) / ns_mp` — shape uncited. |
| U | 1089 | `1 + (1/3) sigma_pn` | as producer 2. |
| U | 1388 | `sin^2(theta_W) = 3/13` | `sin2_tw = three / mp.mpf(13)` (may be derived elsewhere; not cited here). |
| U | 1522-1523 | 3H handled by a special-case formula | `if zp == 1 and np_ == 2: q_3d_arm6_gs = q_n_cott - delta_ec_3he_watson + delta_b_elec_tfs_mev(1)` |
| L | 1454-1455 | Finite-size coefficients 61/630, 207/3080 | `vol_k1_factor = one + (mp.mpf(61) / mp.mpf(630)) * (az ** 2)` (Behrens-Buhring; theory). |
| L | 1394-1439 | Fermi function, lambda_2, Sirlin outer correction | standard theory formulas, not fitted. |
| L | 16-17, 102, 107-113 | Mayer-Jensen quantum numbers, closures and intruder bands declared as inputs | "combined with standard Mayer-Jensen subshell quantum numbers `(N_osc, l, j)`" |
| OK | 1516, 1532 | Branching fractions 0.9988, 0.9470 | used only to convert the measured half-life to a partial half-life (comparison side). |
| — | — | SH1-SH9, SH11-SH17 apply | |

- Confidence: high.

#### computations/nuclear/simplicial_regime_topological_splice_probe.py
- Witness: computations/nuclear/simplicial-regime-topological-splice.witness.json; A=2..16 (65 nuclides) mean/median, global 2,542 mean/median/weighted, rest-mass medians for 3 baselines x {unspliced, Ikeda-coupled splice, pure-partition splice}; 20 light benchmarks; deuteron B and D-state probability; 3H, 3He, 4He, 6Li, 12C, 16O values.
- Verdict: SELECTED-INGREDIENT — the regime boundary itself is derived (integer identities), but inside the light regime 2H, 6Li, 12C and 16O are routed to bespoke constructions, and the headline arm is the one with those special cases; it beats the uniform arm exactly on those nuclei.
- Findings table:

| class | line | what | quote |
|---|---|---|---|
| S | 1192-1195, 1570-1575 | Headline arm adds per-nuclide routes for N=Z nuclei | `if arm_mode == "topological_ikeda_coupled_splice" and z_val == n_val and n0 == n3 and n0 >= 3: return ikeda_alpha_ring_mev(n0)` (12C, 16O); `... and n0 == 2 and n2 == 1: return b_6li_halo` (6Li). Witness, special vs uniform arm: 2H -1.88 vs +2.42 %, 6Li -1.65 vs +2.87 %, 12C -1.49 vs -3.17 %, 16O -0.14 vs +0.23 %; median 1.882 vs 2.163. |
| S | 1177-1182 | Deuteron: two models, the coupled-channel one is used in the headline arm | `return (b_2h_reeb_ope if arm_mode == "topological_ikeda_coupled_splice" else b_2h_open_k2)` |
| U | 108-111 | 6Li geometry: two extra sites placed by hand | `LI6_HALO_SITES = ALPHA_K4_SITES + ((-1, -1, 0), (-1, 0, -1))` |
| U | 1146-1153 | Alpha-cluster formula: `n(n-1)/2` inter-alpha bonds worth `2 b_pair` each, Coulomb `4 e^2/(2 l_bond)` per pair | `+ mp.mpf(n_hinge) * (two * b_pair) - mp.mpf(n_coul) * vc_pair_tet` |
| U | 337, 345, 368 | Deuteron hard core: radius `2 lambda_p`, depth `-(1/2)(q0 - 1/q0) m_p` | `r_core_fm = two * lam_p_fm`; `v_coester = -(one / two) * h0 * m_p_mev` |
| U | 340 | Dipole cutoff `q0^(1/3) (sqrt3/2) m_p` | `lam_d_reeb = mp.cbrt(q0) * (mp.sqrt(three) / two) * m_p_mev` |
| U | 347-350 | Radial grid: 400 points, r_max 32 fm, ratio `q0^(1/10)`; producer 8 solves the same deuteron on 420 points, 35 fm, `q0^(1/16)` | `q_grid = q0 ** (one / mp.mpf(10))`. Result is a 0.2 % level number on a coarse geometric grid; grid dependence not shown. |
| U | 375-379 | S/D channel weights `G = diag(8, 1)` | `a0[iu] = eight * ck_sum + eight * wk * vc` |
| U | 1269-1279, 1291-1293 | A = 56 gets its own complex in the K2 baseline | `if ai == 56: st_t = eval_poly_continuous(poly_56, mp.mpf(zl))`. Contradicts docstring l.40 "zero magic-`A` cutoffs". |
| U | 1209-1215 | A = 13..16 interpolated between the A=12 and A=16 complexes | `if n0 == 4: fa = mp.mpf(a_val - 12) / four` |
| U | 209-215 | Oscillator shell capacities 2, 6 hard-coded for the "shell jump" | `if m_occ <= 8: return m_occ - 2` |
| L | 119-150, 152-162 | Mayer-Jensen subshell order (30 subshells) and magic bands written out | `CHAMBER_ORDERED_SUBSHELLS_30`, `MAGIC_SHELL_BANDS` (last band truncated at 209) |
| L | 1027 | Pairing | SH4. |
| ? | 1125-1127, 1370 | `E_C_corpus_MeV` read from the mass-table witness into the `#13281` baseline | provenance not determined. |
| OK | 199-206 | Regime classifier (A in {2,3}; A <= 16; A >= 17) from integer identities | no measured input. |
| OK | 1016-1026 | Bond weights from q0 and Cal_e | |
| OK | 492-509 | 3He-3H Coulomb split closed form | |

- Confidence: medium-high. I did not audit the imported `TetrahedralSimplicialEvaluator` or `compute_k2_slot1_invariants`, on which every weight here depends.

#### computations/nuclear/surface_symmetry_skin_and_alpha_quartet_probe.py
- Witness: computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json; per arm (10 arms, docstring says seven): binding 2,548, rest mass, Q_beta 1,013 / 1,009 and diagnostics, Q_alpha 1,051 / 1,119 / mass bands, Q_alpha(208Pb), WKB, 37 mirror doublets; `kappa_w_derived_MeV`.
- Verdict: SELECTED-INGREDIENT — the three arms that use the *derived* Wigner coefficient score 102-158 % on Q_beta and are not adopted, while the adopted symmetry term is the labelled "Reading"; and the arm promoted by the assertion (arm_4) is the best Q_alpha scorer.
- Findings table:

| class | line | what | quote |
|---|---|---|---|
| S | 684-695, 1001-1003 | Three candidate isospin functions T(T+1), 4T(T+2), T(T+4) with the derived coefficient, scored side by side | `f_t = t2 * (t2 + two) / four  # T(T+1)` ... Witness Q_beta: 157.7 / 101.9 / 155.0 %, binding 4.28 / 3.07 / 4.17 %. Baseline non-derived form: 9.745 %, 0.560 %. The derived route loses to the fitted-shape route and the fitted-shape route is what the other producers use. |
| S | 1339-1349 | arm_4 promoted because it wins on Q_alpha, including against the internally consistent arm_5 | `and a4["_raw_qa1051_med"] < a5["_raw_qa1051_med"]`. Witness arm_4: Q_alpha 15.59 (best of arms 0-6) but binding 0.754 vs 0.560 and Q_beta 10.37 vs 9.745 for arm_0. |
| S | 993-1004 | arm_4 mixes ingredients across observables: binding table `skew4_2h`, Q_beta step `sym_1h`, classical Coulomb | `("arm_4_strutinsky_2h_table_and_k4_quartet", "w8a5", "y1_classical", "skew4_2h", "sym_1h", False, True)` |
| U | 744 | Surface quartet term `3 w_tet A^(-1/3) * 4f(1-f) * 4f'(1-f')` | `return ((three * w_tet) / mp.cbrt(mp.mpf(zi + ni))) * up * un` |
| U | 662 | Exchange with self-interaction removal `Z(Z-1) - c (Z^(4/3) - Z)` | `z_hf = zm * (zm - one) - c_fock_slater * ((zm ** (four / three)) - zm)` |
| U | 664-667 | Neutron-skin compression of the proton radius `1 - (1/3) f_skin I (1+I)` | `r_p = r0_base * (one - (one / three) * f_skin * iso_i * (one + iso_i))` |
| U | 566, 698 | `kappa_pot = kappa_ss * a_surf/a_vol`; potential symmetry coefficient set equal to `a_vol` | `e_pot = -(a_vol_tfcg / (one + kappa_pot * ua)) * (...)` |
| L | 344 | Slater exchange coefficient `(5/4)(3/(2 pi))^(2/3)` | theory coefficient. |
| OK | 352-353 | `kappa_W = 8 (b_pair - b_like)` cites a proposition | `# Derived Wigner coefficient (prop:wigner-coefficient-from-channel-split)` |
| OK | 1367 | The mirror-doublet test is reported even though the new Coulomb makes it worse (0.60 -> 1.31 MeV) | `a2["_raw_mir36_med"] > a0["_raw_mir36_med"]` — honest negative. |
| — | — | SH1-SH9, SH11-SH17 and P6 light-regime findings apply | |

- Confidence: high.

#### computations/nuclear/triton_axial_mec_and_zerofit_h2o_lvap_probe.py
- Witness: computations/nuclear/triton-axial-mec-and-zerofit-h2o-lvap.witness.json; Part A: tritium half-life for bare, A1, A2, A3 and an Ft-ratio arm, Sirlin correction, P_D, P_S'; Part B: O-H bond energy and L_vap(H2O) for four arms; oxygen single-zeta exponents.
- Verdict: EMPIRICAL-INPUT — every tritium half-life in the witness is computed at the measured AME2020 endpoint energy; with the model's own Q the half-life is wrong by about a factor of ten, which the script's own audit block shows.
- Findings table:

| class | line | what | quote |
|---|---|---|---|
| E | 949-950, 1009, 1142 | Measured Q_beta(3H) is the endpoint of the phase-space integral in all arms | `q_3h_exp_mev = mp.mpf(str(ame_3h["beta_decay_energy_keV"])) / thousand`; `f0_3h, f_rad_3h, delta_r_prime_3h = eval_triton_phase_space(q_3h_exp_mev)`; `t_pred = k_beta_s / (v_ud_sq * inner_fac * beff_val * phase_f)`. Witness key is named `Q_beta_AME2020_isolation_MeV`. Model Q values in the same witness: 36.8, 24.7, 8.85 keV vs 18.59 keV measured; half-life at the 36.8 keV value is 3.91e7 s vs 3.888e8 s measured. |
| S | 1568-1571, 1211-1222 | Headline is arm A1 (+0.33 %); the "full" arm A3 with every correction gives -5.4 %, worse than the uncorrected baseline (-3.0 %), and is left out of the assertion | `1 if (abs(err_a1) < (one / two) and abs(err_a2) < (one / two)) else 0`. Witness: A1 +0.3265, A2 +0.4417, A3 -5.375. |
| E | 1237 | Ft-ratio arm uses the measured superallowed Ft value | `t_comparative_exp_ft = (two * ft_00_exp_s) / (beff_a1 * f_rad_3h)` — labelled, separate arm. |
| U | 1174 | P_D(3H) = (3/2) P_D(2H) | `pd_a1 = (three / two) * pd_2h_reeb_hq` ("Hall-Post" named, no derivation). |
| U | 1175-1180 | MEC amplitude `36 c_mec Y_2(3/2) sqrt((1-P_D) P_D /(243/2))` | integers 36 and 243/2 are checked exactly at l.941-944 (OK); the evaluation of Y_2 at the fixed point `x = 3/2` (l.1073) is a choice. |
| U | 1121-1123 | S' admixture: gap `4 hbar^2/(m_p R^2)`, `(3/2)((dV/2)/gap)^2` | `e_sp_gap_mev = four * (hbarc_mev_fm ** 2) / (mp_mev * (r0_fcc_fm * mp.cbrt(three)) ** 2)` |
| U | 1089-1094 | Same deuteron hard core as producer 6, different grid (420 points, 35 fm, `q0^(1/16)`) | `build_reeb_q_grid(m_grid, mp.mpf(35), q0 ** (one / sixteen))` |
| L | 1297-1300 | Slater's 1930 screening rules (empirically fitted rules) | `z_eff_o_slater = mp.mpf(91) / mp.mpf(20)`; `i1_o_slater_kjmol = (mp.mpf(833) / mp.mpf(800)) * e_ry_kjmol` |
| L | 853-858 | Cusachs approximation `K = 2 - S` (semi-empirical extended-Hueckel formula) | `two_hab = (two - s_ovlp) * (haa + hbb) * s_ovlp` |
| U | 1300, 1316 | Bond length ansatz `R_OH = n^2/Z_eff + 1` bohr | `r_oh_slater_bohr = mp.mpf(171) / mp.mpf(91)`; `r_oh_cr_bohr = (two / z2p_cr) + one` |
| U | 1293 | Factor `sqrt((1+q0^2)/2)` on the covalent baseline | `e_oh_b1_kjmol = e_cov0_kjmol * eta_hyb_bent * mp.sqrt((one + q0 * q0) / two)` |
| U | 1272 | Hybridisation shift `-(4/6) h^3/2` | `apply_coulson_shift(cos_h2o_0, -(four / six) * ds_skein)` |
| U | 1289, 1294 | `L_vap = 2 h_A^2 E_OH` | pre-existing relation, uncited here; also compared against the 100 C value (-1.5 %) rather than the 25 C value (-9 %), both reported. |
| OK | 676-745 | Oxygen exponents found by minimising the energy functional, compared with Clementi-Raimondi only in an assertion | published values at l.123-126 are comparison side. |
| OK | 1017, 1255 | Helium variational screening 27/16 | textbook theory result. |
| OK | 1068 | N-Delta coupling ratio 72/25 | quark-model ratio. |
| OK | 1151, 1346 | Arms self-labelled "Conditional" | |
| note | 28 vs 1014 | Docstring says overlap probability "2048/729"; code uses 512/729 | `p_sudden_1s_to_1s = mp.mpf(512) / mp.mpf(729)` — typo in docstring. |
| note | 1600-1604 | Four bond-energy arms span -3.7 % to -0.02 %; the description quotes the range | not selected, but a scorecard row quoting -0.17 % or -0.02 % alone would be. |

- Confidence: high on the empirical endpoint and the A1/A3 selection. Could not determine which bond arm (if any) the scorecard uses.

#### computations/nuclear/unified_2548_nuclide_topological_atlas_weld_probe.py
- Witness: computations/nuclear/unified-2548-nuclide-topological-atlas-weld.witness.json; per arm (4 arms): binding 2,548 / 2,542 / A<=11 / A<=16, rest mass, Q_alpha 1,051 / 1,119, Q_alpha(208Pb), WKB, Q_beta 1,013 / 1,009, Q_beta(3H), B(4He), B(8Be), Q_alpha(8Be), separation-energy signs for 5He, 5Li, 4H, 4Li; 6 restored light nuclides.
- Verdict: SELECTED-INGREDIENT — it adds little of its own (it welds producer 6's light regime onto producer 5's bulk arm) but inherits every selected ingredient of both, and its assertion again takes binding from the y1 arm and WKB from the dn arm.
- Findings table:

| class | line | what | quote |
|---|---|---|---|
| S | 1179-1185 | Binding from arm_1 (y1), WKB "< 1 dex" from arm_2 (dn) | `a1["_raw_b2548_med"] < a0["_raw_b2548_med"] ... and a2["_raw_wkb_dex"] < one`. Witness: arm_1 B 0.5604, WKB 1.978; arm_2 B 1.171, WKB 0.829. |
| S | 507-510, 760-762 | Ikeda special cases on (arm_1) vs off (arm_3); arm_1 is the headline | `if use_ikeda_clusters and z_val == n_val and n0 == n3 and n0 >= 2:`. Witness A<=16 median 1.98 vs 2.327. |
| U | 377-378 | 8Be special case `2 B(4He) - V_C`, so Q_alpha(8Be) = V_C by construction | `if n_alpha == 2: return two * b_k4_singlet - vc_pair_tet`; the assertion "8Be unbound" (l.1198) is therefore built in, and checked as an identity at l.1049-1051. |
| U | 696 vs 721, 693 vs 737 | Binding uses skew-4 shells and `3 w_tet` pairing; Q_beta uses symmetric shells and `(7-theta)/2 w_tet` | `sh_d = ((sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) * ...)` vs `sh_mid_i = ((sh_tbl_sym[za] + sh_tbl_sym[na]) * ...)` |
| U | 713-714 | Q_beta step hard-wired to single-Yukawa Coulomb in both Coulomb arms | `ec_i = ec_single_yukawa(za, aa, r0_pi_fm)` |
| U | 495-499 | Extra Pauli condition `min(Z,N) == 2` on the 4He-core route | `if n1 == 1 and min(z_val, n_val) == 2:` |
| OK | 304-356 | Regime partition identities | integer checks. |
| OK | 1046-1048 | Q_beta(3H) formula checked as an identity; model value 24.6 keV vs 18.6 keV measured is reported, not hidden | `"Q_beta_3H_to_3He_MeV"` |
| E | 261, 896-901 | AME masses in WKB reduced mass | SH16. |
| — | — | SH1-SH9, SH11-SH17, producer 5 octupole/spin literals and producer 6 light-regime findings apply | |

- Confidence: high.

---

#### Summary

1. Seven of nine producers carry at least one ingredient chosen by score (P1, P2, P3, P6, P7, P9, and the bulk part of P5); two use measured numbers inside the model value (P5 beta half-lives; P8 tritium half-life at the measured endpoint); P4 has only unexplained literals. None is CLEAN, and `selected = "none"` is not true of any code path I read except arguably P4.
2. The recurring selection pattern is arm ladders: each producer scores 4-12 variants, the next producer's "baseline" is the previous best scorer (P3 arm_3 -> P1 arm_0; P1 arm_10 -> P5 arm_0; P5 arm_4/7 -> P7/P9 arm_0), and assertions quote binding from the single-Yukawa arm but alpha half-lives from the double-Yukawa arm (P2 l.1476, P9 l.1185).
3. Shared unexplained literals propagate through six files by copy-paste: `k_skew = 4`, the shell-amplitude thresholds, preformation `1/20` for N=126, level energies `27/26` and `33/26`, pairing `3 w_tet/sqrt(A)` (self-declared empirical form), `kappa_ss = 9/(4 q0)`, and the non-derived `D(D+2)` symmetry term whose derived replacement scores 102-158 % on Q_beta (P7 arms 7-9). Q_beta is also computed with different shell and pairing ingredients from the binding table it is supposed to be a difference of.
4. Worth crediting: P2 retires two literature literals (11/500, the 23/20 cap), P7 reports a mirror-doublet test that gets worse, P8 prints its own sensitivity audit, and P4/P8 label their arms "Conditional". All preregistration files were first committed in the same second as their scripts, so "pre-registered prior to execution" is not shown by git.
5. Not determined: how `E_C_corpus_MeV` in the mass-table witness is produced (feeds P4 and P6 baselines); the imported evaluators (`tetrahedral_3d_simplicial_binding`, `unified_bstarstar_joint_probe`, `radial_star_qalpha_and_prolate_wkb_probe`, `bcs_alpha_preformation_probe`) were not audited; which arm each scorecard row actually cites.


### Batch 3

### Audit batch 2 — nine "zero-fit" producers

Read-only audit. Every script was read in full; every witness was skimmed by key. Line numbers refer to the producer script.
Classes: S = selected by score, E = measured value inside the model equation, U = unexplained literal, L = literature import, OK = derived or comparison-only.
Not determined anywhere in this batch: which witness fields feed which scorecard row (I did not trace the scorecard builder), and the provenance of imported helpers (`compute_k2_slot1_invariants`, `tait_cushion_invariants`, `canonical_mass`, `coulomb_energy`, `mass-table-comprehensive.witness.json`), which were not in the batch.

---

#### computations/nuclear/unified_bstarstar_joint_probe.py
- Witness: `computations/nuclear/unified-bstarstar-joint.witness.json`. Quantities: six "joint zero-fit arms", each with binding/mass error over 2,542 nuclides, Q_beta over 1,009 transitions and 6 benchmarks, Q_alpha over 1,051 emitters, B(4He/56Fe/208Pb); mirror-pair Coulomb medians (36 pairs); 208Pb Coulomb budget at three radii.
- Verdict: **HAS-LITERATURE-IMPORTS** — no measured number enters B**(Z,N), but the shell term hard-codes the Mayer–Jensen subshell ordering and the empirical magic numbers, and the functional is a semi-empirical-mass-formula template (Fermi-gas kinetic symmetry, A^-1/2 pairing) whose coefficients are unexplained in the script; six arms mix three Coulomb radii with no rule for which is the model.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| L | 91-123 | 30-entry nuclear subshell ordering typed in as a table; this is the standard spin-orbit shell-model level order | `# Parameter-free 30-subshell Thomas-Dirac spin-orbit ordering (#13280)` / `CHAMBER_ORDERED_SUBSHELLS_30 = ((0, 0, True), (1, 1, True), ...` |
| L (borderline E) | 125-135 | The observed magic numbers typed in as band edges for the zero-mean shell subtraction used in every arm (`belt_zm`, `s_td_zm`) | `MAGIC_SHELL_BANDS = ((0, 2), (2, 8), (8, 20), (20, 28), (28, 50), (50, 82), (82, 126), (126, 184), (184, 209))` |
| U | 134 | Last band edge 209 has no stated origin | `(184, 209),` |
| S (menu) | 588-641, 1181-1206 | Three Coulomb length scales (K1 `(3/2) lambda_pi`, K2 pion sphere, Voronoi-T0 `q0^2 lambda_pi`), single vs double Yukawa fold, two kinetic coefficients, two shell terms, capped vs uncapped edge share, `w_oct` vs `4 w_hinge`: six arms each a different bundle. The arm labelled "Canonical" (1.87 % mean) is not the best (uncapped K1 arm is 1.33 %), so it was not a min-error pick, but no criterion other than the scores is given | `"Canonical #13278 T_d-star TF-CG + w_oct + K2 pion-sphere kinetic (8.023 MeV) + zero-mean belt shell ..."`; docstring l.43 `reporting the exact 3-scale Yukawa Coulomb radius trade-off` |
| U | 596-599 | Yukawa range `2/lambda_pi` and bond length `(3/2) lambda_pi` | `mu_yuk = two / lam_pi_fm` / `d_k1_fm = (three / two) * lam_pi_fm` |
| U | 619-632 | Separate radius rule only for A < 4 (feeds the 37-pair mirror median that includes 3H/3He) | `if t0_for_lt4 and av < 4: d_lt4 = (q0 ** 2) * lam_pi_fm` |
| L | 547-550 | Fermi-gas kinetic symmetry energy with r_0 set to the pion Compton wavelength; two versions (8.02 and 13.14 MeV) used in different arms | `eps_f_k2 = ((nine * mp.pi / eight) ** (two / three)) * (m_pi ** 2) / (two * m_n_avg)` / `a_kin_fcc = (one / six) * ((three * (mp.pi ** 2) / four) ** (two / three)) * (m_pi ** 2 / m_p_pred)` |
| L + U | 543, 878-880 | Pairing term with the textbook A^-1/2 fall-off; scale `(3/2) w_tet` not derived here | `kramers_scale = (three * w_tet) / two` / `kramers_scale / mp.sqrt(mp.mpf(ai))` |
| U | 532-542 | Coupling ladder: pair weight, face/tet/hinge/oct weights as powers of `rho_q1`, and `4*w_hinge` | `q_m1_lin = (one + q0) / (hbar_q0 ** 3)` / `w_oct = b_pair * (rho_q1 ** 4)` / `w_tube4 = four * w_hinge` |
| U | 553 | Spin-orbit energy scale | `e_td_mev = (h0 ** 2) * (m_pi ** 2) / (two * m_p_pred)` |
| U | 824-845, 803-805 | A = 56 has its own code path (exact complex, and no "unsaturated edge" rule) while every other A is interpolated between closures. The "no double count at A=56" assertion compares that value with itself | `if ai == 56: ... row_tfcg[zl] = eval_poly_continuous(poly_56, mp.mpf(zl))` |
| U | 829-845 | Below the first closure the bulk is scaled linearly by A/4 | `scale_a = mp.mpf(ai) / c0_a` |
| OK | 654-663, 1119-1120 | Measured m_p, m_n, AME binding and Q values appear only in `m_exp`, `q_exp`, `ame_split` | `m_exp = mp.mpf(za) * m_p_exp + mp.mpf(na) * m_n_exp - b_ame` |
| OK (note) | 683, 709 | Comparison cohorts are filtered by the measured Q (> 10 keV, > 0.5 MeV) | `if q_exp > mp.mpf("0.01")` |
| note | 1257-1258, 1311-1314 | Assertions pin scores against data (2.509 %, 1.783 %, mean ≤ 3.15 %). Gates, not inputs | `abs(med_mirror_a5_y1_pct - mp.mpf("2.509")) < mp.mpf("0.01")` |
- Confidence: medium. Could not determine whether `q_beta_base_MeV["pred"]` (l.660) and `B_pred`/`E_C_corpus` in the mass-table witness are themselves free of measured inputs, or whether the magic-number table could be replaced by the derived closure rule in `fcc_gamow_teller_halflife_selection_probe.py` (it is not imported here).

#### computations/probes/alpha_cluster_dumbbell_be8_and_halo_probe.py
- Witness: `computations/probes/alpha-cluster-dumbbell-be8-and-halo-probe.witness.json`. Quantities: Gamma(8Be→2α) in 16 variants; B(4He)/B(d) ratio; B(6Li) for three geometries and S_d; 12 fusion Q values before/after; Ikeda B(8Be), B(12C), B(16O) in two variants; site censuses.
- Verdict: **EMPIRICAL-INPUT** — the 8Be width takes the measured AME Q-value and the measured alpha mass as inputs; in addition three headline numbers (8Be width, 6Li binding, 4He/d ratio) are the closest member of a candidate list.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| E | 528 | Decay energy of 8Be taken from AME2020 mass excesses and fed to the width formula (the width is exponentially sensitive to it) | `q_alpha_8be_mev = _me_mev(4, 8) - two * _me_mev(2, 4)` |
| E | 435, 529-530 | Alpha mass and reduced mass from CODATA `u` and the AME mass excess | `m_alpha_nuc_mev = four * u_mev + _me_mev(2, 4) - two * m_e_mev` |
| S | 534-561, 291-297 | Four channel radii × four width formulas = 16 candidates. Witness errors range −93 % to +49 %; the reported one (touching Wigner–Seitz spheres + 3D R-matrix) is −3.39 %; next closest is +1.1 % (tet bond + 1D). The assertion requires the chosen one within 1 σ | `ch_collapsed / ch_ws / ch_tet / ch_bound = evaluate_be8_resonance_channel(...)`; l.919 `abs(ch_ws["Gamma_Rmatrix_3D_pull_sigma"]) < one` |
| L | 291-297, 327, 357, 365 | Gamow WKB, Wildermuth 2n+L=4 oscillator quantum, Teichmann–Wigner limit, Lane–Thomas R-matrix with Thomas shift, θ²=1 | `hbar_omega_mev = (eleven / two) * hbar_sq / (mu_mev * r_ch_fm * r_ch_fm)` / `gamma_w_3d_sq_mev = three * hbar_sq / (two * mu_mev * r_ch_fm * r_ch_fm)` |
| S | 100-112, 601-633 | 6Li: three site sets are evaluated (radial bitetrahedron +27.8 %, compact octahedron +10.4 %, halo K4∨K3 −1.65 %); the halo is put into the fusion table because it "cures overbinding"; the assertion checks the measured sign count | `bmap_after[(3, 6)] = b_li6_halo_beta`; l.928 `"li6_halo_cures_overbinding_and_restores_12_of_12_fusion_signs"` |
| S | 511-523 | 4He/d ratio read from a witness list named `yekutieli_tetrahedron_folding_candidates` (≥ 7 candidates, errors −35 % … +1900 %); this script reports `2r − 4` at −0.73 % and asserts < 1 % | `r_k4_2complex_cheeks = two * r_k4_1skel - four`; l.902 `abs(ratio_b4_b2_cheek_err_pct) < mp.mpf(1)` |
| S (menu) + U | 688-699 | Ikeda cluster formula: hinge count switched off for two alphas, hinge worth `2*b_pair`, two Coulomb distances (WS, tet) both reported; 12C also has Sierpinski, antiparallel, radial and mass-table values (−20 % … −1.5 %) | `n_hinge = 0 if n_alpha <= 2 else (n_alpha * (n_alpha - 1)) // 2` / `mp.mpf(n_hinge) * (two * b_pair)` |
| U | 440 | Bond length | `l_bond_fm = (three / two) * r_pi_fm` |
| OK | 91-96 | NUBASE width only in error/pull fields | `"be8_gamma_exp_eV": "5.57"` |
- Confidence: high for E and for the three S findings (witness numbers confirm the reported value is the closest or near-closest candidate).

#### computations/probes/annular_blob_coulomb_and_sylvester_qvalue_probe.py
- Witness: `computations/probes/annular-blob-coulomb-and-sylvester-qvalue-probe.witness.json`. Quantities: ΔE_C(3He−3H) in four variants; heavy-nucleus Coulomb energies in three variants; Q_beta over 1,009 transitions in three arms; Q_alpha over 1,051 emitters in two arms; Sylvester identity residuals.
- Verdict: **EMPIRICAL-INPUT** — the two headline Q_beta arms (17.35 % and 21.69 % median) start from the measured AME neutron decay energy; the witness still records `free_parameters: 0`.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| E | 58, 654, 1006, 1013 | Measured free-neutron Q_beta (AME, 0.78233341 MeV) is the base of arms A and B | `qbeta_n_ame = mp.mpf(str(Q_BETA_MEV_AME))` / `qb_ws = qbeta_n_ame + d_sym_ws - d_coul_ws + d_pair_ws` |
| S | 986-1013 | Arm A uses `3*w_tet` in the symmetry term and `3*w_tet/sqrt(A)` pairing with screened Coulomb; arm B uses `4*w_tet`, pairing `a_sym_kin/sqrt(A)`, unscreened Coulomb. No rule picks 3 vs 4; arm A (the better one) is the one carried forward into `composite_beta_halflives_and_benchmark_qbeta_probe.py` l.844-847 | `a_pot_3tet = three * w_tet_mev` / `a_pot_4tet = four * w_tet_mev` / `d_pair_un = mp.mpf(u_par - u_dau) * (a_sym_kin_mev / sqrt_a)` |
| S | 692, 712-715, 751-754 | 3He−3H Coulomb shift: four candidates (lattice Poisson −3.74 %, blob × q0^-2 −0.78 %, blob × [3]/[2]² −7.99 %, bare +22 %). The q0^-2 one is asserted within 1 % | `holonomy_b91 = q0 ** (-2)` / `adj_over_pair = qn(3) / (qn(2) ** 2)`; l.1221 `abs(rel_err_blob_3he) < mp.mpf("0.01")` |
| U | 913-914 | 3He is exempted from the screening factor | `if z_val == 2 and a_val == 3: return raw_unif` |
| L + U | 915 | Coulomb screening/exchange factor of Slater/Wigner–Seitz form | `screen = one - (three / four) * ((three / (two * mp.pi * mp.mpf(z_val))) ** (one / three))` |
| L | 693-698, 1003 | Fermi-gas kinetic symmetry coefficient and the Bethe–Weizsäcker 4(N−Z−1)/A step | `d_sym_ws = asym_ws * mp.mpf(4 * (n_i - z_i - 1)) / mp.mpf(a_i)` |
| L + U | 567-570 | Pairing, A^-1/2 form, scale `2*b_pair` (a different scale from arms A and B) | `pair_term = -mp.mpf(unpaired) * (two * b_pair / mp.sqrt(mp.mpf(a_val)))` |
| U | 707, 778 | Factor 8 in the Borromean distance; neutron threshold `2*8*G_q*m_e*ln q0` | `d_bor_fm = eight * g_q * (hbar_c_mev_fm / mp_mev)` / `qbeta_9s_gq = two * eight * g_q * me_mev * ln_q0` |
| U | 776-777 | Extra q0^-2 on the "q^-4" arm, Jackson overlap factor | `e_coul_blob_q4_3d = f_s_hankel * delta_ec_blob * (q0 ** (-2))` |
| U | 607 | SU(4) quartet factor in the diagnostic arm | `sym_4zn = mp.mpf(4 * z_val * n_val) / mp.mpf(a_val * a_val)` |
| OK | 1016 | Arm C (sublattice) uses only derived quantities | `qb_subl = qbeta_9s_gq + (get_b_subl(z_i + 1, n_i - 1) - get_b_subl(z_i, n_i))` |
- Confidence: high for E; medium for S (the 3-vs-4 choice is not scored inside one loop, but both integers are run and only the better is reused downstream).

#### computations/probes/borromean_diquark_quadrupole_split_probe.py
- Witness: `computations/probes/borromean-diquark-quadrupole-split-probe.witness.json`. Quantities: Δm_np = 1.30140 MeV (+0.62 %), m_n (+8.58 ppm), free-neutron Q_beta = 0.79040 MeV (+1.03 %), with propagated uncertainties.
- Verdict: **HAS-UNEXPLAINED-LITERALS** — no measured input and no in-script candidate list, but the result is `q0^(-1/2) × R_Bor × m_p` where the exponent −1/2, the scale m_p and the [2]³ normalisation are assumptions (packaged in a Lean hypothesis class), and the "quadrupole" label is not what the code computes.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| U (S suspected) | 309-310, 314 | The whole −0.0697 MeV "quadrupole contraction" is the factor `q0^(-1/2) − 1`. Without it the split is 1.3711 MeV (+6.0 %); with it +0.62 %. No derivation of the exponent in the script | `r_bor_framed_0 = q_half_inv0 * r_bor4_0` / `r_bor_quad_shift_0 = (q_half_inv0 - one) * r_bor4_0` |
| U | 186-203 | The quark charge quadrupole vectors are only checked to sum to zero; they do not enter the number | `u_c, d_c = sp.Integer(2), sp.Integer(-1)` … `+ int(cross_mix != 0)` |
| U | 307-308 | Ratio normalised by [2]³ with an extra power of h beyond the trace (h⁴ vs the h³ of the polarisation trace) | `split_num0 = (h0 ** 4) * (h0 ** 2 + two) * (h0 ** 2 + three)` / `r_bor4_0 = split_num0 / (two_q0 ** 3)` |
| U | 313 | Mass scale chosen as m_p | `dm_strong_mev = r_bor4_0 * m_p_cal_mev`; l.493 `at Lambda = m_p` |
| S (route level) | 482-496 | The script scores itself against the previously scored route ("C1-C3", −1.33 %) and reports the error-reduction factor as the reason for the new route | `"error_reduction_factor_delta_m_np": fmt(mp.mpf("1.33326") / abs(dm_rel_pct), 12)` |
| OK | 279-286, 352-364 | Measured m_n and Δm_np used only for errors and pulls | `dm_rel_err = (dm_net_mev - dm_np_codata_diff_mev) / dm_np_codata_diff_mev` |
| OK | 47-48 | Pion mass literal recorded but unused in the model | `M_PI_CHARGED_STR = "139.57039"` |
- Confidence: medium. The script itself says "Conditional on BorromeanDiquarkQuadrupoleSplitClass", so "Conditional" is the honest label; I could not determine whether other framing exponents were tried before −1/2 (nothing in this file or the Lean file's §4 shows a list).

#### computations/probes/color_tube_extensive_channel_binding_mass_probe.py
- Witness: `computations/probes/color-tube-extensive-channel-binding-mass.witness.json`. Quantities: pair weight `b_pair` (bare and pivotal) and a deuteron "slot-1" value; nine arms (3 baselines × {none, shelling octahedron, 4-hinge tube}) with binding, rest-mass and Q_beta errors; FCC Euler/Hodge counts.
- Verdict: **EMPIRICAL-INPUT** — the headline deuteron number (+0.78 %) is built on the measured neutron mass; the pair weight used by every arm is the one of two candidates that lands nearer the deuteron, and the octahedral channel comes in two alternative weights.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| E | 66-68, 268-271 | Measured m_n and m_p set the energy unit of the deuteron slot-1 value | `qbeta_n_val = m_n_val - m_p_val - m_e` / `deut_s2_pivotal = b1_deut_qbeta_unit * q_m1_pivotal` |
| S | 185-186, 200-207, 691 | Two pair-weight moments: bare `M_1(q0^-1)` (−7.7 % / −9.2 % vs deuteron) and "pivotal" `q0·M_1` (+2.4 % / +0.78 %). The pivotal one feeds `b_pair`, `w_face`, `w_tet`, `w_hinge` for all arms; the assertion requires it within 0.8 % of the measured deuteron | `m1_bare = (one + q_inv) / (hbar_q0 ** 3)` / `q_m1_pivotal = (one + q0) / (hbar_q0 ** 3)` / `abs((deut_s2_pivotal - b_deut_ame) / b_deut_ame) < mp.mpf("0.008")` |
| S (menu) | 206-207, 478-489, 596-606 | Two octahedron weights (5.05 MeV `b·rho⁴` vs 1.44 MeV `4·w_hinge`) × three baselines × two star centres. Mean binding error ranges 5.84 % → 2.30 %; the 4-hinge tube is best on every baseline and is the one later called "canonical #13281" in `unified_bstarstar_joint_probe.py` | `w_oct_shelling = b_pair_pivotal * (rho_q1 ** 4)` / `w_oct_polar_tv = four * w_hinge` |
| U | 207, 210 | Factor 4 on the hinge weight; pairing scale 3/2 | `kramers_scale = (three * w_tet) / two` |
| L | 209, 473-475 | Fermi-gas kinetic symmetry term, A^-1/2 pairing | `a_kin_sphere_mp = (one / six) * ((nine * mp.pi / eight) ** (two / three)) * (m_pi ** 2 / m_p_t3)` |
| U | 469-470 | Baseline binding and Coulomb energy imported from another witness without stated provenance | `ec_c = mp.mpf(str(r_m["E_C_corpus_MeV"]))` |
| OK | 246 | Measured nucleon masses in the comparison mass only | `m_ame = mp.mpf(z_a) * m_p_val + mp.mpf(n_a) * m_n_val - b_ame` |
| note | 728-747 | Assertions are thresholds on the scores of named arms | `mp.mpf(td_tv["binding_median_pct"]) < mp.mpf("2.0")` |
- Confidence: high for E and for the pair-weight S; medium for the octahedron menu (the script reports all nine arms and does not itself declare a winner).

#### computations/probes/composite_beta_halflives_and_benchmark_qbeta_probe.py
- Witness: `computations/probes/composite-beta-halflives-and-benchmark-qbeta-probe.witness.json`. Quantities: half-lives of 3H, 14C, 60Co, 90Sr, 137Cs, 210Bi in five dressing variants; Q_beta of the same six in several 3D variants (ground-state and branch); G_F, α, g_A, V_ud, M_W, M_Z.
- Verdict: **EMPIRICAL-INPUT** — every half-life is computed from the measured decay endpoint, and the "branch" Q values subtract measured excitation energies; `free_parameters` is written as 0.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| E | 361-368, 387-467 | Phase-space endpoint for each half-life is the AME2020 Q value, a typed-in 60Co branch endpoint, and the 137Cs value minus the measured 661.657 keV level | `q_60co_exp_br = mp.mpf("0.31817")` / `q_137cs_exp_1u = q_137cs_exp_gs - mp.mpf("0.661657")` / `"q_endpoint_MeV": q_137cs_exp_1u` |
| E | 671-673, 857-859 | Model branch Q = model ground-state Q minus a measured daughter excitation energy (60Co: difference of two measured values; 137Cs: 0.661657) | `("137Cs", 55, 82, q_137cs_exp_gs, mp.mpf("0.51400"), mp.mpf("0.661657"))` / `q_sylv_watson_br = max(zero, q_sylv_watson_gs - e_star_mev)` |
| U (S suspected) | 385-466 | Per-nuclide matrix-element factor: rational 1, 1, 1/32, 1/12, 1/48, 1/100 and a power of `p_coll` that is 3 for 14C, 1 for 60Co and 210Bi, 0 for 90Sr and 137Cs. No rule for the power in this script | `"b_eff": (g_a_zero ** 2) * (p_coll ** 3)` / `"b_eff": (g_a_zero ** 2) * (one / mp.mpf(32)) * p_coll` / `"b_eff": (g_a_zero ** 2) * (one / mp.mpf(48))` |
| L (borderline E) | 385-466 | The 1/((2j_n+1)(2j_p+1)) factors need the shell-model orbital of each nucleus (e.g. 1h11/2→2d3/2), i.e. measured spins and standard shell assignments | `"s_mj": Fraction(1, 48)` |
| S (presentation) | 506-557, 942-951 | Five dressing variants per nuclide; the description quotes vol+rad for 137Cs (+4.1 %) and bare or Wilkinson+Rose for 3H (−3.0 %/−2.6 %) while full dressing gives 3H −6.7 %. Cohort median dex is unchanged (0.337 → 0.341) | `"while keeping 3H -> 3He at -3.00% bare (-2.62% Wilkinson+Rose, -6.70% full outer+inner radiative)"` |
| L | 308-353, 497-504, 271 | Behrens–Bühring λ₂, Dirac–Coulomb Fermi function, Wilkinson L₀, Rose Thomas–Fermi screening, Sirlin g(W,W₀), electroweak inner box log | `delta_in_ew = (alpha_em / (two * pi)) * (four * mp.log(mz_qou_mev / m_p_pred_mev))` |
| U | 497 | Screening coefficient 29/20 | `v0_rose = (mp.mpf(29) / mp.mpf(20)) * (alpha_em ** 2) * (mp.mpf(z_par) ** (four / three))` |
| U | 267 | Weak mixing angle typed in | `sin2_tw = three / mp.mpf(13)` |
| U / L | 256-257 | g_A from the SU(6) quark-model 5/3 times a q-ratio; V_ud formula | `g_a_zero = (five / three) * (q3 / (q2 ** 2))` / `v_ud_sq = (q2 ** 2) / ((q2 ** 2) + four * (h0 ** 2))` |
| U | 242-254 | Tree terms and constants of the two coupling cubics | `ew_bare_tree = q0 * qbal(4, q0) * qbal(6, q0) * qbal(8, q0)` / `t_em = q0 * qbal(9, q0) * qbal(10, q0) + two / (three * pi)` |
| U | 172-177 | Z = N nuclei are given zero unpaired nucleons (affects 14C→14N) | `if z_val == n_val and z_val >= 1: return 0` |
| U | 657-659, 801-809, 849-851 | A = 3 has its own branch with an unexplained Coulomb prefactor | `(two * mp.sqrt(two) * pi) * delta_ec_blob_3he * (four * g_fcc_110_watson)` |
| U | 731-734, 844, 847 | Same 3He screening exemption and `3*w_tet` integer as the annular-blob probe | `d_sym_sylv = (a_kin_fcc_mev + three * w_tet_mev * cf_a) * d_4tz2_sylv / mp.mpf(a_val)` |
| S (menu) | 856-859, 925-931 | Q_beta medians for radial-star (89.6 %), Sylvester+Watson (16.6 %), Sylvester+blob (48.9 %); the headline is the lowest. Note 14C is +2125 % and 90Sr +187 % in the headline arm | `med_sylv_w_gs_pct < med_1d_br_pct` |
| note | docstring 44, 955 | Text says 38.06 % branch median; witness has 37.88 % | `"38.06% branch median"` |
- Confidence: high for E. I could not find in this file where the `p_coll` powers come from; the sibling probe below gives only verbal labels.

#### computations/probes/fcc_gamow_teller_halflife_selection_probe.py
- Witness: `computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json`. Quantities: superallowed Ft = 3113.46 s (+1.34 %); half-lives of the same six nuclides (bare); belt closures; K3 Slater strengths; G_F, g_A, V_ud, α.
- Verdict: **EMPIRICAL-INPUT** — the six half-lives use measured AME/ENSDF endpoints. The Ft(0+→0+) value alone uses no measured input.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| E | 542-550, 563-656 | Measured endpoints, including two ENSDF level energies, are the phase-space inputs | `# ENSDF 137Ba*(11/2-) isomeric level energy E* = 661.657 keV` / `q_137cs_1u_mev = q_137cs_gs_mev - mp.mpf("0.661657")` / `q_60co_gt_mev = mp.mpf("0.31817")` |
| L (borderline E) | 560-661 | Spins, parities and shell orbitals of each nucleus typed in from nuclear data; they fix S_MJ and the sector | `"transition": "7/2+ -> 11/2- (1u, 1h_{11/2} -> 2d_{3/2}, S_MJ = 1/48)"` / `"twoJi": 7, "twoJf": 11` |
| U (S suspected) | 583, 601, 655 | Suppression power of `p_coll`: 3 for 14C ("3-strand cancellation"), 1 for 60Co ("belt crossed") and 210Bi, 0 for 90Sr and 137Cs; the grade classifier (l.172-181) does not output a power | `"b_eff": (g_a_zero ** 2) * (p_coll ** 3)` |
| U | 656 | 210Bi is classed first-forbidden non-unique but integrated with the allowed shape | `"phase_space": allowed_coulomb_integral(84, 210, q_210bi_mev)` |
| U | 135-143 | Magic numbers 2…184 come out of one rule whose threshold (6 = \|S₃\|) puts the first intruder shell at n = 3; single rule, but the threshold is asserted, not derived here | `s3_order = 1 * 2 * 3` / `return s3_order < n * (n + 1)` |
| L / U | 361-363 | g_A (quark-model 5/3 × q-ratio), V_ud | `g_a_zero = (five / three) * (q3 / (q2 ** 2))` |
| U | 346-359 | Cubic tree terms `q[4][6][8]`, `q[9][10]`, `1/pi`, `2/(3 pi)` | `t_ew = n_v_tree + one / pi` |
| U | 340 | Bond length 3/2 pion wavelengths sets the nuclear radius in the Fermi function | `l_bond_fm = (three / two) * r_pi_fm` |
| L | 480-535 | Dirac–Coulomb Fermi function, Behrens–Bühring λ₂ | `* mp.mpf(144) * ratio_g * ratio_d` |
| OK | 459-464 | Ft uses only derived G_F and V_ud; Hardy–Towner value on the comparison side | `ft_00_pred_s = k_beta_s / (two * v_ud_sq)` |
| OK | 200-298 | K3 Slater check gives M_F² = 1, M_GT² = 3 by exact integer arithmetic | `"fermi_strength_num": fermi_num` |
- Confidence: high. Half-life errors in the witness are large (14C +185 %, 60Co −64 %, 210Bi −69 %), so the per-nuclide powers do not look tuned to hit the data closely; they are still unexplained.

#### computations/probes/level_3a_isobaric_symmetry_parabola_probe.py
- Witness: `computations/probes/level-3a-isobaric-symmetry-parabola.witness.json`. Quantities: a_sym^kin = 13.1426 MeV, r₀ = 1.105 fm, ρ₀; a symmetry-slope ladder; 18 arms each with binding error (2,542), valley ΔZ (153 isobar chains), Q_beta error (1,009); combinatorial identities.
- Verdict: **SELECTED-INGREDIENT** — 18 arms are scored against AME2020 and the docstring headline quotes the best Q_beta arms (59.6 % → 49.5 %, and 41.2 % for a different arm); no measured value enters any arm.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| S | 395-474, docstring 41-44 | 18 arms: 4 Coulomb treatments (cell "one", ×(2/3)^(1/3), Wigner–Seitz factor, cell "q0sq"), 3 forms of the kinetic term (N−Z)²/A, Weyl, Casimir, with/without kinetic, plus writhe and multiplicity variants. The headline numbers are per-metric best arms: Q_beta median from `strong3d_coulA_fcc_pauli_kin_nz2` (49.5 %) and `ruled1d_em_level3A_e0_plus_fcc_pauli_kin` (41.2 %), valley ΔZ from `strong3d_coulWS_fcc_pauli_kin_cas` (1.29). Those same arms are 35 %, 112 % and 46 % off on binding | `"cutting composite Q_beta median error from 59.9% to 44.9% (30.5% on B_ruled_em_MeV + Level-3A + FccPauliKineticSym)"`; l.587 `mp.mpf(kin_ws_cas["valley_mean_abs_dZ"]) < mp.mpf("1.5")` |
| note | docstring 43-44 | Quoted 44.9 % and 30.5 % do not match the witness (49.5 % and 41.2 %) | — |
| L | 172-179, 382-392 | Fermi-gas kinetic symmetry energy and the full Fermi-gas asymmetry expansion; density from one nucleon pair per pion-wavelength cube, which the script itself calls conditional | `# FccPauliKineticSym scales at conditional a_grid = lambda_bar_pi = hbar*c / m_pi` / `eps_fermi_mev = ((u_fermi * m_pi) ** 2) / (two * m_p)` |
| U | 166-170 | Energy scales used by individual arms: `8·Catalan·m_e`, `2·…·ln q0`, `m_e/hbar_q²`, and the Coulomb factor (2/3)^(1/3) | `alpha_8g_mev = m_e * mp.mpf(8) * mp.catalan` / `c_arm_b_factor = (two / three) ** (one / three)` |
| U | 404, 439 | Writhe coefficient and `E0/6` symmetry coefficient | `- kappa_8g_mev * mp.mpf(int(r3["E"])) / n3_denom * two * c_diff` / `- (e0_tower_mev / six) * cas4_over_a` |
| OK | 476 | Free-neutron Q from the predicted nucleon masses, not the measured ones | `q_free_n = m_n - m_p - m_e` (with `m_p, m_n = proton_neutron_mass_mev()`) |
| OK | 311-314, 352 | AME values only in `b_ame`, `m_atom_ame`, `q_exp` | — |
| OK | 186-267 | Casimir, ballot, colouring and shell-count identities are exact integer checks | — |
- Confidence: medium-high. The a_sym^kin value itself is a Fermi-gas formula with one assumed length; the S verdict applies to the benchmark rows built from the arms, not to the coefficient.

#### computations/probes/molecular_lvap_h2s_and_bloch_b3_probe.py
- Witness: `computations/probes/molecular-lvap-h2s-and-bloch-b3-probe.witness.json`. Quantities: 1/α in three forms and Rydberg; E_cov0, E_OH = 457.455 kJ/mol, L_vap(H2O) = 39.987 kJ/mol (−1.65 %); bond angles H2O, H2S, H2Se, H2Te; row-2 hydride survey; Bloch-B₃ jet residuals.
- Verdict: **SELECTED-INGREDIENT** — the two-loop 1/α term is chosen between a k = 2 and a k = 1 candidate by their pull against CODATA (the description uses the word "selection" and an assertion enforces it); the O–H energy chain reproduces the purged empirical 458.9 to −0.31 % with a factor applied to H2O only.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| S | 253-262, 436-437, 620-628 | Three 1/α candidates: Form B (c₂ = 0, −0.365 ppb), Form C with ζ(3)−Li₃ (−0.024 ppb, −0.16 σ), Clause A with ζ(2)−Li₂ (+0.311 ppb, +2.03 σ). Form C is declared the model; the assertion requires it to beat Clause A by 10× in pull. A structural reason (k = D − 1 = 2) is stated as a premise, but the test coded is the score | `"Mellin-k=2 (-0.024 ppb, -0.16 sigma) selection against the Clause-A 2D quadratic-Laplacian k=1 (+0.311 ppb, +2.03 sigma, 12.9x larger pull) obstruction"` / `fabs(ep["alpha_clause_a_b2_pull_sigma"]) > mpf(10) * fabs(ep["alpha_form_c_pull_sigma"])` |
| U (S suspected) | 277-287 | O–H energy = `2 Ry/([3]+3)` × `sqrt((1+q²)/2)` × `eta_hyb`; latent heat = `2 h_A² E_OH`. The product is 457.455 against the literal 458.9 it replaces. None of the three factors or the `2 h_A²` is derived in the script | `ecov0_fb_ev = (mpf(2) * ry_fb_ev) / (three_q + mpf(3))` / `ax2e2_geom_factor = sqrt((mpf(1) + qv ** 2) / mpf(2))` / `lvap_fb_kj = mpf(2) * (h_a ** 2) * e_oh_fb_kj` |
| S | 312-314 | In the "out-of-sample" survey the hybrid factor is applied to H2O only; errors are CH4 −1.0 %, NH3 +14.3 %, H2O −0.31 %, HF −16.7 %, so the recipe matches only the molecule it was built for | `eta_m = eta_h2o if mol_name == "H2O" else mpf(1)` |
| U | 323-326, 153-163, 475 | Row switch: `kappa = (n − 2)[3]_q`, threshold 1, and the s-mixing closed form with its `+1` and `+3`. H2O (n = 2) and H2S… (n ≥ 3) are computed by two unrelated models. Replaces an earlier fixed 90° that the description calls "[Selected]" | `pc_n3_h2s = _pauling_coulson_pure_p_branch(mpf(1) * three_q)` / `fs_star = (mpf(1) - u / sqrt(u ** 2 + mpf(3))) / mpf(2)` |
| U | 121-126 | Repulsion weights q², q⁶, q⁴ for bond–bond, lone–lone, bond–lone in the water geometry | `grad_gamma = -(qv ** 6) * cg_star / (mpf(2) * (sg ** 2)) + (mpf(4) * (qv ** 4) * cb_star * sg / (denom_bl ** 3))` |
| L | 134-136 | Coulson hybridisation relation cos θ = −f_s/(1−f_s) and Pauling bond-strength function | `eta_hyb = ((sqrt(fs_bond) + sqrt(mpf(3) * fp_bond)) ** 2) / mpf(4)` |
| U | 248-251 | Tree and constant terms of the α cubic | `t_tree = qv * _qbal(9, qv) * _qbal(10, qv)` / `t_zero = mpf(2) / (mpf(3) * pi)` |
| note | 100-111 | A 14-step secant iteration solves the water geometry, although the docstring claims "zero `findroot`" | `# Analytic secant refinement from exact tetrahedral starting bracket` |
| note | 52, 413, 531-550 | A second, muon-pinned q is evaluated for a comparison layer; it does not enter the proton-pinned values | `q_mu = q_muon_at()` |
| OK | 296-310 | Latent heat, angles, hydride energies, D₀(H2), CODATA α and Rydberg are used only for errors | `# Experimental comparison boundary values (strictly comparison-side only)` |
- Confidence: high for the 1/α selection (it is stated in the script's own words); medium for the L_vap chain (suspicious agreement with the purged literal, but I found no list of rejected alternatives). The H2Se and H2Te angles were not used to choose anything that I can see.

---

#### Summary
1. None of the nine is clean. Five use a measured number inside a model equation (8Be width; annular-blob Q_beta arms A/B; deuteron slot-1; both half-life probes), two are Selected by score (isobaric-parabola arms; molecular 1/α form), two have no measured input but rest on literature templates or unexplained literals (unified B**; Borromean n–p split).
2. The commonest measured input is a decay energy: AME Q values and ENSDF level energies feed every half-life and the 8Be width, and the AME neutron Q_beta is the base of the best annular-blob Q_beta arms.
3. Selection mostly appears as arm menus scored on AME2020 with the best arm quoted or reused downstream: 16 width variants for 8Be, 3 geometries for 6Li, a named "candidates" list for 4He/d, bare vs pivotal pair weight, `3*w_tet` vs `4*w_tet`, two octahedron weights, 18 isobar arms, three 1/α forms.
4. Recurring unexplained literals across the batch: bond length `(3/2) lambda_pi`, pairing scale `(3/2) w_tet / sqrt(A)`, `4*w_hinge`, per-nuclide `p_coll` powers 0/1/3, `sin²θ_W = 3/13`, the 3He exemption from Coulomb screening, an A = 56-only code path, and the `q0^(-1/2)` framing factor that moves Δm_np from +6.0 % to +0.62 %.
5. Three docstring figures disagree with their witnesses (38.06 vs 37.88 %; 44.9 and 30.5 vs 49.5 and 41.2 %), and two "zero" claims are false as coded (`free_parameters: 0` with a measured neutron Q; "zero findroot" with a secant loop).


### Batch 4

### Audit batch 3 — nine "zero-fit" producers (read-only)

Classes: S = selected by agreement with data; E = measured number inside the model equation; U = unexplained literal; L = literature import; OK = derived or comparison-only.
Line numbers refer to the producer script unless another file is named. Nothing was run; witnesses were read only.
Calibrations treated as allowed: m_e (CAL-1), m_p/m_e -> q_0 (CAL-2), m_pi+- = 139.57039 MeV (CAL-3, `M_PI_PM_MEV_VALIDATION`, `computations/substrate/codata_constants.py:24,343`).

---

#### computations/probes/muon_type_b_discharge_verify.py

- Witness: `computations/probes/muon-type-b-discharge-verify.witness.json`; produces m_mu (Type-B) = 105.65837539 MeV (-1.025 ppb), m_mu/m_e, shifted q_0^TypeB, Koide m_tau/m_e and m_tau. Feeds scorecard §2/§3.1a row `m_mu_type_b` (`scripts/generate-accuracy-scorecard.py:124`, labelled there "[Derived]").
- Verdict: **SELECTED-INGREDIENT** — the counterterm scale 8G (Borromean volume) with unit coefficient was picked as the one hit out of 22 candidate scales against the measured muon mass, and it is applied to a proton constant "12" that the repo itself records as fitted.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| S | 376, 298-303 | Counterterm scale Lambda_Bor = 8·Catalan, coefficient 1 | `lambda_bor_8g = mp.mpf(8) * mp.catalan`. `computations/scorecard_epistemic_status.py:117-121`: "Lambda_Bor=8G is the only hit of 22 preregistered scales (probes/lambda_bor_selection), a 0.47 % match, not a derivation"; `computations/probes/lambda_bor_selection/findings.md`: "Of 11 preregistered coefficients only c = 1 hits … Unknown: how many candidate scales were considered when 8G was first adopted". The required value was computed from the measured muon first (`proton_muon_stokes_carrier_and_counterterm_probe.py:249-250`: `k_req = two * mmu_me_exp * f_bor_q0 - mp_me_exp`). |
| S/U | 317-319, 424, 438 | Proton constant 12, replaced by 12 − delta_k | `fj = … - (r_pe + mp.mpf(12) - dkj)`. Scorecard status file: "the replacement 12 -> 12 - delta_k of the fitted proton constant 12 (ruling 2026-11-18); neither is derived". |
| U | 303 | Factor 1/3 ("N_c = 3 colour-singlet equipartition") | `return -(tr_m * lambda_bor) / mp.mpf(3)`; the Lean module proves the algebra of the split, not that the muon pin sees one third. |
| U | 293-295 | Muon carrier Vol(4_1)/(1−q^-1)^2 | `return (q_jet ** 2) * vol41 / ((q_jet - mp.mpf(1)) ** 2)`; this is `conj:muon-lepton-relation` (Conditional), not derived here. |
| L | 324-335 | Koide relation Q = 2/3 used to get m_tau | `"""Exact Q = 2/3 Koide quadratic positive root…"""`; an empirical relation (Koide 1982); the repo claims a derivation under owner ruling Q1-B, so Conditional at best. |
| E (diagnostic only) | 456 | Measured m_mu/m_e fed through Koide ("R1") | `_koide_tau_ratio_jet(DualJetMp(r_mue_exp, mp.mpf(1)))`; used only as the comparison arm, not in the reported m_tau. OK as comparison. |
| note | 449-451 | Hard assert on agreement with CODATA m_mu | `assert abs(ppm_err) < two_ppb_in_ppm` — the script fails unless the model is within 2 ppb of the measured muon mass; an acceptance gate on data, not an input. |
| OK | 189-278, 379-406 | Hecke H_3 identities, Markov trace factorisation, pole-order checks | exact rational checks at q = 2, 3, 5/3. |

- Confidence: high (the selection is documented in the repo's own status file). Not determined: how many scales were tried before the 22-scale preregistration (the findings file says this is unknown). The generator's source-list label "[Derived]" (line 124) disagrees with the status file ("Conditional (relabelled from Derived 2026-12-12)"); by the Selected rule the row is Selected.

---

#### computations/probes/radial_star_qalpha_and_prolate_wkb_probe.py

- Witness: `computations/probes/radial-star-qalpha-and-prolate-wkb.witness.json`; produces nine Q_alpha arms over 1,051 emitters (exothermic counts, median errors, Q_alpha for 208Pb/210Po/212Po/238U), lattice beta_2 values, and alpha half-lives for 210/212/214Po, 222Rn, 226Ra, 238U (0.125 dex mean). Scorecard §3.5a–b.
- Verdict: **EMPIRICAL-INPUT** — the half-life model takes the measured AME2020 Q_alpha and measured nuclear masses as inputs, and the headline numbers are each taken from a different one of nine scored arms.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| E | 870-874, 891-894 | Measured Q_alpha drives the WKB half-life | `q_ame = (mp.mpf(str(ep["mass_excess_keV"])) - … ) / thousand` then `froman_prolate_wkb_half_life(zd, ad, q_ame, …)`. The script's own model Q_alpha (section 2) is not used; it is off by 150–180 % median. |
| E | 847-850, 875-880 | Reduced mass from AME mass excesses and CODATA u | `m_d_nuc = mp.mpf(ad) * u_mev + mp.mpf(str(ed["mass_excess_keV"])) / thousand - …` |
| E/L | 259 (`core_a: int = 208`), 833 | Magic core (82,126) put in by hand to define the valence sites that give beta_2 | `build_polar_valence_fcc_ordering(fcc_pts, core_a=208, max_a=252)`; magic numbers are also inside the imported `belt_roof_bonuses` ("(28, 50, 82, 126) equatorial-hoop folding", line 22). |
| S | 793-830, 1055-1071 | Nine arms scored against AME; each headline comes from a different arm | 212Po from `az_star_td_onecell_belt_sharp` (8.70 MeV), exothermic count from `az_star_td_portcap_belt_occ` (1047/1051), median |ddB| from `az_star_td_onecell_belt_occ`. In the witness the same 212Po value ranges from −0.72 to +16.7 MeV across arms and the arm that gives 8.70 has only 237/1051 exothermic. Assert at 1067: `abs(… arm_az_oc_shp["Q_alpha_212Po_MeV"] - mp.mpf("8.954")) < mp.mpf("0.3")` (8.954 is the measured value, typed inline). |
| S/L | 838-845 | Per-nuclide preformation factors 1/20, 25/81, 40/81, 40/81, 1/2, 25/54 | `"210Po": (one / mp.mpf(20), "S_MJ(9,1)*S_MJ(1,1) = 1/20 (closed N=126)")`, `"238U": (mp.mpf(25) / mp.mpf(54), "Racah S_mid = 25/54 (1h_9/2^10 x 1i_11/2^10)")`. Each needs a shell-model orbital assignment (Mayer–Jensen level scheme) and a choice of rule (S_MJ for 210Po, S_mid for the rest). The headline 0.125 dex is the "+seniority" column; the bare columns are reported but not headlined. |
| U | 293-299 | Valence sites fill prolate-first | `touching.sort(key=lambda p: ((2*p[0]-1)**2 + (2*p[1]-1)**2 - 2*(2*p[2]-1)**2, …))`; nothing forces prolate over oblate; the choice produces the barrier thinning. Cut-offs `<= 135`, `range(-9, 11)` unexplained. |
| U | 472 | Radius constant, factor 3/2 | `r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * (three / two) * r_pi_fm` |
| U | 415 vs 380-381 | Quadrupole Coulomb coefficient 3/10 in code, "(3/5)" in docstring | `b2_coul = k_scale * (three / ten) * …` |
| U | 475-480 | Alternative kinetic scale with q_0^-4 | `* (q0 ** (-4))` (arm `…fcc_q0sq…`). |
| U | 672, 702-703 | Pairing scale 3·w_tet/2 and 1/sqrt(A) law | `kramers_scale = (three * w_tet) / two`; `p_unit = kramers_scale / mp.sqrt(mp.mpf(a_i))` |
| U | 569-577 | Bond weights | `q_m1_lin = (one + q0) / (hbar_q0 ** 3)`, `rho_q1 = mp.sqrt(qn(2) * qn(3) / qn(4))`, `eta_tv = (qn(2) ** 2) / ((qn(3) ** 2) * qn(4))` — no derivation in the script. |
| L | 379-435 | Gamow WKB + Fröman (1957) / Rasmussen–Segall (1956) prolate formula, assault frequency v/(2R) | `nu0 = v_rel / (two * rt0)`; `froman_enh = mp.exp(-two * dg_vol - b2_net) * f_1f1` |
| L | 474 | Fermi-gas symmetry kinetic coefficient with r_0 = pion Compton length | `a_kin_sphere_mp = (one / six) * ((nine * mp.pi / eight) ** (two / three)) * (m_pi ** 2 / m_p_pred)` |
| L | 330 | beta_2 = 4 sqrt(pi/5) × inertia ratio | standard liquid-drop conversion. |
| OK | 482-519 | Algebraic cross-checks; t_exp used only in dex comparison (910-913). |

- Confidence: high for E (Q_AME into the WKB) and for the arm cherry-pick; medium for the seniority table (I did not open the Lean module `SeniorityAlphaPreformation` to see whether the orbital assignments are derived or assumed). Not determined: contents of imported `coulomb_energy_mev`, `belt_roof_bonuses`, `compute_k2_slot1_invariants`, `solve_form_b_alpha`.

---

#### computations/probes/simplicial_hodge_binding_and_composite_qbeta_probe.py

- Witness: `computations/probes/simplicial-hodge-binding-and-composite-qbeta.witness.json`; produces six binding/Q_beta arms over 2,542 nuclides and 1,009 beta transitions (best quoted: 3.26–3.34 % mean binding, Q_beta median 26.7–38 %), plus nu_q/nu_1 = 1.004537 and kinetic scales. Scorecard §3.2c, §3.4b.
- Verdict: **SELECTED-INGREDIENT** — six arms (shell term on/off, origin vs hole star, two kinetic scales, discrete vs star) are scored against AME2020 and the code names one `best_arm`.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| S | 725-732, 818-820 | Arm picked by score | `best_arm = arms["star_one_cell_pion_sphere_kin_kramers_no_shell"]`; asserts at 824-838 require the picked arms to beat production. Witness: discrete arm has the best binding (2.71 %) but 463/1009 exothermic; hole-star arm has the best Q_beta (26.7 %); the reported row mixes them. |
| S | 665-668 | Shell term dropped in the reported arms; kept in a sibling arm | `b_star_sphere_nosh` vs `b_star_sphere_sh` — the with-shell arm scores worse (3.52 % vs 3.34 %) and is not the one reported. |
| S | 581-594 | Star centre: lattice origin vs tetrahedral hole | two orderings computed, the hole one headlined for Q_beta. |
| S/U | 426-429 | Kinetic scale: pion sphere vs FCC grid × q_0^-4 | `a_kin_fcc_q0sq = a_kin_fcc_mp * (q0 ** (-4))`; docstring line 26-28 shows the unscaled FCC value is 13.14 MeV and only the q_0^-4 version (8.66) is run as an arm. |
| U | 231-233 | Edge-share rule | `(u, v, z_markov if edge_nt[(u, v)] <= 1 else half)` — boundary edges get the Markov weight, bulk edges 1/2; the Lean lemma cited clears an identity about this rule, it does not derive the rule. |
| U | 181-188 | Which FCC sublattice holds protons | `if (x % 2, y % 2, z % 2) in ((0, 0, 0), (1, 1, 0))` |
| U | 507-515 | Bond weights q_m1_lin, rho_q1, eta_tv | as in producer 2. |
| U | 634-637 | Pairing 3·w_tet/2 / sqrt(A) | `kramers_scale = (three * w_tet) / two` |
| L | 426 | Fermi-gas symmetry kinetic term | same formula as producer 2. |
| L | 659 | Even-even/odd-odd pairing sign rule with A^-1/2 | standard Bethe–Weizsäcker pairing form. |
| OK? | 473 | Free-neutron Q base | `qn_t3_mev = mp.mpf(str(ma_data["observables"]["q_beta_base_MeV"]["pred"]))` — the model value 0.76509 MeV (measured 0.78233), so not an empirical input. |
| ? | 629-632 | Coulomb and shell terms read from the mass-table witness | `ec_corp_by_zn[…] = mp.mpf(str(r_m["E_C_corpus_MeV"]))`, `shell_by_zn[…] = …["B_shell_MeV"]` — provenance not audited here. |
| OK | 417-457, 534-544 | Diffusivity lock, Garland K_4 identity, Hodge trace counts. |
| note | 641 | `q_wigner_1tet` is computed and written to the witness but is not used in any arm. |

- Confidence: high on the selection (the variable is literally named `best_arm`); medium on U items that live in imported modules. Not determined: whether `B_shell_MeV` / `E_C_corpus_MeV` in the mass table carry fitted or magic-number inputs.

---

#### computations/probes/spin_orbit_magic_shell_and_yukawa_mirror_coulomb_probe.py

- Witness: `computations/probes/spin-orbit-magic-shell-and-yukawa-mirror-coulomb-probe.witness.json`; produces E_TD = 0.4537 MeV, magic-closure peaks, 37 mirror-pair Coulomb splittings (2.51 % median), 2,542-nuclide binding with spin-orbit term (4.53 % mean / 3.85 % median). Scorecard §3.2c, §3.3a.
- Verdict: **SELECTED-INGREDIENT** — the single-Yukawa form factor is chosen over the double-Yukawa and bare forms by error and a Spearman gate against AME, with a special spacing switched in for A = 3; the "derived" magic numbers come from a hard-coded shell-model level order.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| S | 314-337, 595-606, 673-674 | Single vs double Yukawa vs bare site sum | witness keys `"double_yukawa_site_sum_fails_0p4_gate"`, `"single_yukawa_one_density_passes_0p4_gate"`; assert `abs(rho_a11_yuk1) < abs(rho_a11_double) and med_a5_yuk1 < med_a5_prod / mp.mpf(8)`. The 0.4 Spearman threshold is a literal. |
| S/U | 318 | Different lattice spacing for A < 4 | `d_eff = d_t0_holonomy_fm if a_val < 4 else d_fcc_fm` (q_0^2 λ_π for 3H/3He, 1.5 λ_π otherwise); used for the "all 37" 2.36 % median. |
| L/E | 91-122 | 30-subshell energy order | `CHAMBER_ORDERED_SUBSHELLS_30` is the Mayer–Jensen level sequence (1s, 1p3/2, 1p1/2, 1d5/2, 2s, … 1h11/2 before 3s … ) typed in as a tuple; the magic closures 28/50/82/126 follow from this order, which historically was fixed from spectroscopy. Comment says it is copied from a Lean catalogue, not derived. |
| U | 236, 248 | Spin-orbit scale uses (q − 1/q)^2 while the docstring says hbar_q^2 | `hq = q0 - mp.mpf(1) / q0` … `eta_td = (hq ** 2) * (hbar_c ** 2) / (mp.mpf(2) * (m_p_pred ** 2) * (lam_pi_fm ** 2))`; docstring line 23: `eta_TD = hbar_q^2 (hbar c)^2 / (2 m_N^2 lambda_bar_pi^2)`. Elsewhere hbar_q = 1 − 1/q; the two differ by (1+q)^2 ≈ 4.45. Also m_p used for "m_N". |
| U | 255-257 | Yukawa range λ_π/2 and spacing (3/2) λ_π | `a_range_fm = lam_pi_fm / mp.mpf(2)`; `d_fcc_fm = mp.mpf(3) / mp.mpf(2) * lam_pi_fm` (attributed to "OneDensity" / "SitePackedCharge", not derived here). |
| U | 309 | Mirror prefactor 2Z/(A(A−1)) with origin-centred site filling (181-189). |
| S | 440-447, 608-621 | Production shell term swapped for the new spin-orbit term and asserted better | `b_pre_mir = b_prod - b_sh_fy`; `b_td_shell = b_pre_mir + delta_b_td`; assert `m_td["mean_abs_rel_pct"] < m_prod["mean_abs_rel_pct"]`. |
| L | 248 | Thomas spin-orbit form; Landé ⟨l·s⟩ (132-136) | textbook. |
| note | 216-227, 463-495 | Least-squares fit to AME residuals (6-term liquid-drop design) | `_normal_eq_projection` — used only to report a "magic-distance slope" diagnostic; not a model input, but the description headline ("magic slope -0.76 -> -0.50 MeV/step") is a fitted quantity. `"reference_accuracy_md_frontier_slope_MeV_per_step": "-0.58"` (739) is a typed literal. |
| OK | 305-307, 437 | AME values used only as targets. |

- Confidence: high on the Yukawa selection and the hard-coded level order; medium on the hq/hbar_q mismatch (could be a naming slip, but it changes E_TD by 4.45×, so one of docstring/code is wrong). Not determined: `ce.mirror_displacement_mev(cell="q0sq")` baseline internals; mass-table columns.

---

#### computations/probes/tf_cg_half_twist_k2_ladder_unification_probe.py

- Witness: `computations/probes/tf-cg-half-twist-k2-ladder-unification.witness.json`; produces ten binding / rest-mass / Q_beta arms (discrete + shell 3.24 % mean, star + octahedra 4.59–4.91 %, Q_beta median 26 %), five edge shares s_k, kinetic scales a_K2 = 8.022, a_K1 = 11.673 MeV. Scorecard §3.2c, §3.4b.
- Verdict: **SELECTED-INGREDIENT** — ten arms are scored against AME2020, different arms supply different headline numbers, and the pion-sphere kinetic scale is preferred over the lattice scale by an assertion on the scores.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| S | 705-716, 799-837 | Ten arms; headlines drawn from three of them | `disc_sh = arms["discrete_tfcg_plus_shell"]` for binding/mass (3.24 %, has the shell term, 461/1009 exothermic); `td_t1` for Q_beta median; `td_kr` for 1009/1009 exothermic. No single arm has all the quoted numbers. |
| S | 811-822 | K2 (pion sphere) vs K1 (FCC) kinetic scale | assertion name `k2_pion_sphere_ladder_improves_over_k1_fcc_on_both_binding_and_qbeta`; `source="… Q_beta median 75.5% -> 46.1%"`. |
| S? | 454-460 | "TF-CG" is one of three scored share rules upstream | `…["results"]["scores"]["TF-CG"]`; the upstream witness has TF (3.60 %), TF-C (3.68 %), TF-CG (3.79 %). TF-CG is the worst of the three, so this one is not a best-pick; noted as a candidate family. |
| U | 416, 531 | Share exponent rule s_k = z·q^(−k/2), k = tets + octahedra on the edge | `tfcg_shares = {k: z_markov * (q_half_inv ** k) for k in range(5)}`; Lean proves identities satisfied by these numbers, not that the bond share follows this rule. |
| U | 516, 529 | Octahedral cell weight b_pair·rho^4 | `w_oct = b_pair * (rho_q1 ** 4)` |
| U | 605-608, 641 | T = 1 pairing term | `mu_plus = (z_markov + q_inv) / two_q0`; `f_u1 = (q0 ** 2) * (q0 ** 2 - one) / (q0 ** 4 + one)`; `p_t1_mev = -u1_mev * mp.log(mu_plus)` |
| U/L | 381-390 | Pauli ladder: spacing 8ε_F/(3A), reference A/4, Wigner term d/2 for odd-odd N = Z with A ≥ 4 | `d = (mp.mpf(8) * eps_f) / (mp.mpf(3) * mp.mpf(a))`; `if a >= 4 and n_n == z_a and (z_a % 2 == 1): sh += d / mp.mpf(2)` — Fermi-gas level spacing and the Wigner term are liquid-drop imports; the A ≥ 4 cut and the 1/2 are unexplained. |
| U | 438 | c_K1 with factor 3/2 | `c_k1 = ((three / (four * mp.pi * mp.sqrt(two))) ** (one / three)) * (three / two)` |
| L | 439 | Fermi energy with r_0 = pion Compton length | `eps_f_k2 = ((nine * mp.pi / eight) ** (two / three)) * (m_pi ** 2) / (two * m_n_avg_mt)` |
| U | 209-216, 507-515, 609 | Sublattice assignment, bond weights, Kramers scale | as producers 2–3. |
| OK | 469-470, 679 | Measured m_p, m_n used only to build the comparison mass. | `m_exp = mp.mpf(z_a) * m_p_exp + mp.mpf(n_a) * m_n_exp - b_ame` |
| OK | 468 | q_beta_base is the model value. |

- Confidence: high on arm selection; medium elsewhere. Not determined: the mass-table `B_shell_MeV` / `E_C_corpus_MeV` inputs.

---

#### computations/probes/type_b_higgs_pole_split_probe.py

- Witness: `computations/probes/type-b-higgs-pole-split-probe.witness.json`; produces Delta m_np^strong = +2.72065 MeV, m_mu (Type-B) = −1.025 ppb, pole shift 0.2299 keV, and companion channel values. Scorecard §2, §3.1a rows `m_mu_type_b`, `delta_m_np_strong_type_b`.
- Verdict: **SELECTED-INGREDIENT** — same selected 8G scale and fitted "12" as producer 1 for the muon row; the n–p row takes one of several computed characters ("Primary") and is compared with a lattice number, not a measurement.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| S | 660-665, 497-508 | Lambda_Bor = 8G, coefficient 1, on the constant 12 | `lambda_bor_dimless = mp.mpf(8) * mp.catalan`; `delta_k_at_q0 = -(one / three) * trm_closed * lambda_bor_dimless`. Same evidence as producer 1 (`scorecard_epistemic_status.py:117-121`, `probes/lambda_bor_selection/findings.md`). |
| S | 594, 612-614, 638-640, 841-852 | Which character gives the strong n–p split | `# Primary Type-B (3,1) cyclic character magnitude` / `dm_np_strong_mev = abs_chi31_closed * m_p_mev`. The script also computes chi_22, chi_211, the (2,1,1)−(3,1) difference, a flagpole split, and "conjugate + D3 ball" and "strong + BMW QED" totals. The sign is flipped by hand (`abs_chi31 = -chi31_val`). No rule in the script says why (3,1) × m_p is the split rather than the others. |
| U | 614 | Scale m_p multiplying a dimensionless character | `abs_chi31_closed * m_p_mev` |
| E (audit row only) | 627-632, 851 | Lattice QCD/QED numbers typed in and one added to the model value | `bmw_qed_mev = mp.mpf("-1.00")`; `"strong_31_plus_bmw_qed_MeV": fmt(dm_np_strong_mev + bmw_qed_mev, 25)`. Comparison target for the headline is the BMW lattice 2.52 ± 0.17 ± 0.24 MeV — a computation, not a measurement; the measured total Delta m_np (1.293 MeV) is only compared in the companion block. |
| U | 643-653 | Fine-structure cubic constants | `t0_em = q0 * q9 * q10 + two / (three * mp.pi)`; `hab_norm = q2_int / (mp.mpf(8) * mp.pi)` — the integers 9, 10 and 2/(3π), 8π have no derivation here (conj:alpha-em-two-loop-bloch-schwinger). |
| L/U | 654-656 | Uniform-ball Coulomb 3/5, factor −1/3, FCC constant with 3/2 | `f_ball = mp.mpf(3) / mp.mpf(5)`; `de_em_fcc_ball_mev = -(one / three) * f_ball * alpha_q * m_pi_mev / c_fcc` |
| U | 673 | Muon relation Vol(4_1)/hbar_q^2 | Conditional (conj:muon-lepton-relation). |
| note | 54 | CAL-3 typed inline | `M_PI_CHARGED_STR = "139.57039"` (allowed value, but not read from the constants module). |
| note | 757, 769, 782-784 | Asserts pin the outputs to typed values and to < 0.05 sigma of CODATA m_mu | `abs(type_b_pull_vs_direct_mev) < mp.mpf("0.05")` |
| OK | 267-480 | H_4 Hecke algebra, characters, Markov trace — exact symbolic checks. |

- Confidence: high for the muon row; medium for the n–p row (the choice of the (3,1) character may be argued in the Lean class `TypeBHiggsPoleSplitClass`, which I did not read; the status file calls the row "conditional on" that class, i.e. the identification is a hypothesis).

---

#### computations/standard_model/ckm_full_3gen_jarlskog_probe.py

- Witness: `computations/standard_model/ckm-full-3gen-jarlskog.witness.json`; produces, for five arms, all nine |V_ij|, |V_ub|/|V_cb|, alpha/beta/gamma, delta_CKM, sin 2beta, Wolfenstein parameters, J_CP. Scorecard §3.4a.
- Verdict: **EMPIRICAL-INPUT** — four of the five arms, including both arms the scorecard quotes, take the six PDG quark masses, alpha_s(M_Z) and M_Z as inputs to the model matrix; the script's `selected = "none"` is not true of how the scorecard uses it.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| E | 437-445, 499-502 | PDG quark masses, alpha_s(M_Z), M_Z inside the CKM model | `alpha_s_mz = mp.mpf("0.1180")`, `m_u_2gev = mp.mpf("0.00216")`, … `m_t_mt = mp.mpf("162.5")`; `au_common = mp.sqrt(m_u_2gev / m_c_2gev) / two`, `cd_common_tbm = mp.sqrt(m_s_2gev / m_b_2gev) / (two * q2 * q3)`. Comment at 436 admits "Empirical PDG 2024 inputs enter ONLY in the mass-anchored comparison arms (never in Arm A)", but the witness metadata (724) says "PDG 2024 CKM values enter strictly at post-derivation comparison boundary" — true of the CKM targets, not of the masses. |
| S | 505-559; `scripts/generate-accuracy-scorecard.py:144, 3274-3275` | Arm choice by agreement, per quantity | the generator reads arms [1] and [2] (`ck_un`, `ck_fr`) and its source line quotes "|V_ub| -0.15 sigma, |V_cb| +0.09 sigma, … J_CP +0.18 sigma". In the witness |V_cb| +0.09σ is the unframed arm (framed: +1.78σ) while |V_ub| −0.15σ and J_CP +0.18σ are the framed arm (unframed: −3.41σ, −1.65σ). The pure-q_0 arm (|V_us| −6.9σ, |V_ub| −5.8σ) is not quoted. |
| S/U | 536 | The "q_0 ribbon framing" factor on one entry | `mp.mpc(q0 * cd_common_tbm, mp.mpf(0))` — the framed and unframed arms differ only by this factor q_0 ≈ 1.11; it moves |V_ub| from −3.4σ to −0.15σ. No derivation in the script. |
| U | 501-502 | Normalisations [3] on the up 2–3 step and [2][3] on the down 2–3 step | `cu_common_tbm = mp.sqrt(m_c_2gev / (q3 * m_t_2gev)) / two`; the un-normalised versions are kept as "foil" arms and are 20–150σ off. |
| U | 511-514 | Arm A closed forms | `a_u = 2 (h_0/[2])^2`, `w23 = −i h_0/(2[2][3])`, `a_d = q_0^{1/2} h_0/[2]`, `c_d = (h_0/[2])^2` — four expressions with literal factors (2, 1/2, q^{1/2}) and no source. |
| U | 520-521, 542 | Phases (+π/2, −π/2) vs (+π/2, 0) | "canonical orthogonal phases"; the Lean result cited is that J is maximal at π/2, which is a maximisation principle, not a derivation of the phase. |
| U | 447 | m_t reached with n_f = 5 running | `alpha_s_2loop_lambertw(m_t_mt, mz_gev, alpha_s_mz, 5)` |
| L | 499-500, 544-546 | Fritzsch / Gatto–Sartori–Tonin texture relation tan-angle = sqrt(m_i/m_j) | `"unnormalized 6-zero Fritzsch 2-3 square-root steps"` |
| L | 97-98, 121-122 | Two-loop QCD beta and mass anomalous-dimension coefficients | `b0 = 11 − 2 n_f/3`, `b1 = 102 − 38 n_f/3`, `g1 = 404/3 − 40 n_f/9` (calculated coefficients, not fitted — benign). |
| OK | 128-142, 561-644 | Cayley unitarity, det = 1, Jarlskog identities, phase linearity. |
| OK | 480-497 | CKM targets used only in z-scores. |

- Confidence: high. Not determined: whether the content block states the mass inputs openly; the witness wording does not.

---

#### computations/standard_model/electroweak_unitarity_triangle_probe.py

- Witness: `computations/standard_model/electroweak-unitarity-triangle.witness.json`; produces |V_ud*| = 0.974365, |V_us*| = 0.224920, |V_cb*|, |V_ub*|, superallowed Ft* = 3072.445 s, tau_n* = 882.65 s, M_W, M_Z, on-shell sin^2 = 0.22347, MS-bar sin^2 theta_W across a 3 × 4 grid of UV choices. Scorecard §3.4a.
- Verdict: **EMPIRICAL-INPUT** — the neutron lifetime uses a literature phase-space factor f = 1.6887 (built from the measured neutron–proton mass difference) taken from the table the script labels "NEVER used upstream"; in addition the reported tau_n, Ft and sin^2 rows are each the best of several computed arms.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| E | 58, 76, 541, 573 | Neutron phase-space factor from the literature | table header: `# Strictly isolated empirical comparison-boundary table (NEVER used upstream in any model formula)`; `"wilkinson1982_neutron_fC": "1.6887"`; `fc_neutron = mp.mpf(COMPARISON_BOUNDARY["wilkinson1982_neutron_fC"])`; `tau_val = (k_beta_s / mp.log(two)) / (fc_neutron * (v_ud_val ** 2) * rad_ker)`. f depends on the measured Q value (m_n − m_p − m_e), so a measured quantity sits inside tau_n*. (The script has its own `_f0_phase_space` at 163 but does not use it for the neutron.) |
| E (minor) | 623-640 | Measured Q_EC of eight superallowed emitters | `qec_mev = (… ep["mass_excess_keV"] − ed["mass_excess_keV"]) / thousand` — used only for the atomic phase-space shift percentage and a sign assertion (791), not for Ft*. |
| S | 517-518, 587-595; scorecard 3257 | Axial coupling: two candidates, the closer one reported | `g_a_sym3 = (five / three) * (q3 / (q2 ** 2))`, `g_a_qcg = (three * q3 - four) / (q2 ** 2)`. Witness: q-CG gives tau_n +0.48 %, Sym^3 gives +2.39 %. The generator reads `"skew_cayley_3x3_with_qcg_correlated"`. |
| S | 489-493, 561-563 | V_ud: bare 2×2, Padé 2×2, 3×3 "star" — Ft pulls −40.6σ, −5.2σ, +0.24σ | the star arm is the one asserted (`abs(ft_star_pull) < mp.mpf("0.3")`, 790) and headlined. For tau_n the Padé arm is actually closer (+0.35 %) than the star (+0.48 %). |
| S | 679-684, 719-723, 754-758, 915 | MS-bar sin^2: 4 thresholds × (1 + 3) UV couplings | `("Sweedler_k17", mp.mpf(17) * neg_ln_u0)`, `k18`, `k20_lcm45`, `Kashaev_pi_over_hbar_q0`; `"route_a_tew_k17_headline_sin2_MSbar"`. Witness spread: 0.197 to 0.257; the headline (T_EW/2π, k = 17) is +0.50 %, the closest of the 16 cells. The block is tagged `"selected": "none"` (904) and the text calls k = 17..18 a bracket, but a key named "headline" singles one cell out. The integers 17, 18, 20 are unexplained. |
| U | 430-438 | Cabibbo and 2–3 parameters | `r_kpi = q3 * q4`; `a_star = h0·[4]·(r+1)^2 / ([2][4](r+1)^2 − (r−1)^2)`; `c_star = two * ((h0 / q2) ** 2)`; `b_star = zero`. No derivation in the script ("Ademollo-Gatto Pade"). |
| U | 382-383, 395 | Coupling cubics | `t_em = q0 * q9 * q10 + two / (three * pi)`; `t_ew = q0 * (q2 / two) * q4 * q6 * q8 + one / pi`; `h_hab = q2 / (eight * pi)` — literal integers 9, 10 / 4, 6, 8 and constants 2/(3π), 1/π. |
| U | 406-410 | M_Z/M_W ratio | `r_zw = (tp3 * (q2 ** 2)) / (tp2 * four)` |
| U | 418-422, 666-670 | Vacuum polarisation: electron, muon, and "14/3" lump with proton-mass threshold | `+ (mp.mpf(14) / three) * (mp.log(mz_over_mp_l0 ** 2) - five / three)` — hadronic contribution modelled with all quarks at m_p. |
| U | 519-523 | Axial mass 1 + 2m_π/m_p; Born constants (3/4)g_A and (3/4)(6/g_A) | `ma_over_mp_2pi = one + (two * m_pi_mev) / m_p_cal_mev` |
| U | 400 | Weak scale v = N_v · m_p | `v_weak_mev = n_v * m_p_cal_mev` |
| L | 414-417 | One-loop Sirlin Δr; Δρ = 3/(32π²) (i.e. y_t = 1) | `drho_yt1 = three / (mp.mpf(32) * (pi ** 2))` |
| L | 525-529 | Marciano–Sirlin form of Δ_R^V | `three * mp.log(mz_over_mp_l2) + mp.log(mz_over_mp_l2 / ma_over_mp_2pi) + two * c_born_v_sym3` (note: Δ_R^V uses the Sym^3 Born term even in the q-CG arm). |
| L | 616-621 | Thomas–Fermi total binding (Roberts) 1225/(144(12π)^{2/3}) Z^{7/3} | `c_tf_roberts = …` |
| L | 673-675 | SM one-loop gauge beta coefficients 41/10, −19/6, −7. |
| ? | 543-548 | Outer radiative correction read from another witness | `delta_out_neutron = …["outer_correction"]["delta_out_model"]` — not audited. |
| OK | 190-319 | Symbolic Cayley / GQW identities; PDG values at 495-512 used for pulls only. |

- Confidence: high on the fC input and on the g_A and sin^2 selections; medium on the V_ud "star" (it is the newest construction rather than one picked from a list, but the script scores it against two predecessors and asserts the pull). Not determined: provenance of `delta_out_model`.

---

#### computations/standard_model/coupled_qou_beyond_sm_predictive_probe.py

(Eighth in batch order; written last.)

- Witness: `computations/standard_model/coupled-qou-beyond-sm-predictive.witness.json`; produces, on six "rungs" k_H ∈ {0,1,2,3,7,14}: MS-bar sin^2 theta_W(M_Z), M_W, m_b(m_b), m_s(2 GeV), m_d, m_c(m_c), three sqrt(Δm²_31) arms; and for five atomic-binding profiles × two nuclear cores: Q_beta (1,009), Q_alpha (1,051), six alpha half-lives. Scorecard §3.3a, §3.4b, §3.5b.
- Verdict: **SELECTED-INGREDIENT** — the script reports everything side by side with `selected = "none"`, but the scorecard reads the one rung (k_H = 2) where m_b lands within about 1σ, the one seesaw arm of three that matches, and the best of five atomic profiles on the better of two nuclear cores; the alpha half-lives also take measured masses as inputs.
- Findings:

| class | line | what | quote |
|---|---|---|---|
| S | 407-413; `scripts/generate-accuracy-scorecard.py:2715, 158` | Heavy-doublet threshold rung k_H | `for kh in (0, 1, 2, 3, 7, 14):` / `mh2_gev = mz_gev * (u0_sweedler ** (-kh))`. Witness m_b pulls: k_H=0 −12.3σ, 1 −8.1σ, **2 −1.03σ**, 3 +5.3σ, 7 +25.6σ, 14 +25.5σ. Generator: `cb_k2 = cbsp[…]["rungs"]["kH_2_active_Sweedler_tower"]`, source line "sin^2 theta_W = 0.230992, m_b = 4.17581 GeV, sqrt(Delta m^2_31) = 51.25 meV" — all k_H = 2 values. The integer k_H is a free discrete parameter chosen by m_b. (At the chosen rung sin^2 is −7.5σ and it gets worse monotonically; k_H = 0 would be best for sin^2.) |
| S | 550-554, 614-615, 649-654, 692-706; generator 2722 | Seesaw arm | three arms: SO(10) 2-stage 51.25 meV, LR tree 50.53 meV, LR two-way 29.30 meV (measured ≈ 50.13). Tagged `"selected": "none"` but the generator reads `["SO10_LambdaEWB_over_q3_2stage_Weinberg_RG_meV"]`. |
| S | 787-793; generator 3594, 3885-3886 | Atomic-binding profile and nuclear core | five profiles × two cores; generator reads `cb_prof["tfs_tietz_closed_form"]` on `w8a1_arm3_davies_nix…`. In the witness Tietz is the minimum on every quoted metric (Q_beta 9.7206 %, actinide Q_alpha 6.2355 %, WKB 0.7890 dex, 238U +0.428 %) and arm3 gives 0.79 dex vs 1.94 dex for arm7. The generator text says "no profile selected". The spread between profiles is small (9.72–9.73 %), so this pick changes little; the core pick changes a lot. |
| S/U | 336-337, 717-721 | Fixed rungs k_U = 7, k_R = 14 | `mr_gev = sc["mr_sweedler_k14_gev"]`, `m4c_gev = sc["m4c_patisalam_k7_gev"]` (`heavy_quark_unification_rg_probe.py:613-615`: `mz_gev * (u0_sweedler ** (-14))`). Integers 7 and 14 not derived here; how they were fixed was not audited. |
| E | 934-936, 1164-1174 | Measured masses in the WKB reduced mass | `m_d_nuc = mp.mpf(ad) * u_mev + mp.mpf(str(ed_ame["mass_excess_keV"])) / thousand - …`; `mu_mev = …` passed to `froman_prolate_wkb_half_life`. (Unlike producer 2, the Q value here is the model's `q_pred`, line 1250-1252 — good.) |
| E/L | 986, 1176; imports 67-68 | Magic numbers as inputs | `all_open_cores: set[int] = {56, 78, 100, 132, 164, 208}`, `magic_floor`, `CLOSURES`, `HEAVY_FCC_SHELLS` imported; `polar_by_core[208]`. |
| U | 918, 902-915 | Shell-shape skew k_skew = 4, switched on from the 5th closure | `sh_tbl_skew4 = build_shell_table(four)`; `sk = k_skew if idx_c >= 4 else zero`; amplitudes `idx_c*(idx_c+1)/2 * e_td` only `if idx_c >= 3`. The symmetric table is used for Q_beta (1078) and the skew-4 table for Q_alpha (1131) — two different shell terms for two observables. |
| U | 1181-1186, 1148-1149 | Preformation: 1/20 if N = 126, else BCS with hand-set levels | `if np_ == 126: s_bcs = one / mp.mpf(20)`; `p_levels_c1 = [(zero, 4), ((mp.mpf(27) / mp.mpf(26)) * e_td_mev, 5)]`, `n_levels_c1 = [(zero, 5), ((mp.mpf(33) / mp.mpf(26)) * e_td_mev, 6)]`. |
| U | 350-352 | Higgs quartic: [3]²/72, h²/24, and their average | `lam_h_mid = (lam_h_ir + lam_h_uv) / two` |
| U | 344; hq 746 | alpha_s(M_Z) = mean of a 2-loop and a 4-loop value | `as_mz = sc["as_mz_typeb_mid"]`; `as_mz_typeb_mid = (as_mz_typeb_2l + as_mz_typeb_4l) / two` |
| U | 535-539 | Charm Yukawa | `(q3 ** 2) * ((ymu_over_ytau_mz ** 2) / nine) * mp.exp((three / two) * (it_uv + it_ir)) * yt_mut0` |
| U | 553, 615 | Seesaw Dirac mass g_U·μ·sqrt(2[3]); "ribbon" factor q_0 on m_tau²/M_R | `md3_so10_gev = (g_u * mu_t0_gev) * mp.sqrt(two * q3)`; `(q0 * (mtau_gev ** 2) / mr_gev)` |
| U | 814, 1064 | Surface-symmetry constant 9/(4q) | `kappa_ss = (nine / four) * q_inv` |
| U | 829-833, 1028, 1046-1047, 1051-1057, 1099 | Octupole gap 3·E_TD, coupling (7/4π)·3w_tet, valence interpolation 4f(1−f)·4f(1−f), saturation b/sqrt(1+θ²), n–p term 6w_tet/A·(1+σ/3), pairing (7−θ)/2·w_tet/sqrt(A) | e.g. `pu_mid = ((seven - th_ln) / two) * w_tet / mp.sqrt(am)` |
| U | 844-849 | Edge share forced to 1 when both ends have degree ≤ 3 | `one if (comp["deg"][e[0]] <= 3 and comp["deg"][e[1]] <= 3) else tfcg_shares[…]` |
| L | 506-508, 530-531 | b–τ unification; Georgi–Jarlskog factors m_s = m_μ/3, m_d = 3 m_e at the unification scale | `ms_2gev_mev = rq_common * (mmu_gev * r_lep_mu_mz / three) * …`; `md_2gev_mev = rq_common * (three * me_gev * r_lep_e_mz) * …` (upstream seeds `mb_seed_mev = (12/5) * mtau`, `mc_seed_mev = (3/4) * mtau`, `heavy_quark_unification_rg_probe.py:737-738`, are in the imported module). |
| L | 375-380, 384, 519 | SM / 2HDM / LR one-loop beta coefficients; Δρ = 3/(32π²); 89/432 decoupling constant; 3-loop Chetyrkin running | calculated coefficients (benign). |
| L | 782-785 | Thomas–Fermi–Scott–Dirac–Schwinger atomic binding coefficients | theoretical constants (benign). |
| L | 873-900 | Davies–Nix diffuse-surface Coulomb; liquid-drop deformation energies (2/5 a_s A^{2/3} − 1/5 E_C etc., 1084-1089) | Bohr–Wheeler / Myers–Swiatecki forms. |
| note | 863-871 | Linear least-squares of the model's own shell energies against A^{-1/3} to get a_vol, a_surf | a fit to model output, not to data; acceptable but it is a regression inside the model path. |
| OK | 95-113, 387-399 | PDG / NuFIT values used for pulls only. 133-312: identities. |

- Confidence: high on the k_H = 2, SO(10)-arm and Tietz/arm3 selections (visible in the generator); medium on the U list (many live in imported modules: `heavy_quark_unification_rg_probe`, `shared_alpha_octupole_and_gm_spin_qbeta_probe`, `unified_bstarstar_joint_probe`, `bcs_alpha_preformation_probe`, none read in full). Not determined: how k_U = 7 and k_R = 14 were chosen; whether the preregistration file predates the first run (it lists the rungs but names no preferred one).

---

#### Summary

1. All nine producers fail "zero-fit" by the Selected rule or the empirical-input rule: none is CLEAN. Six are SELECTED-INGREDIENT, three are EMPIRICAL-INPUT (two of those also have selections).
2. The commonest pattern is a script that scores 5–16 arms against data and tags the block `selected = "none"`, while `scripts/generate-accuracy-scorecard.py` reads one arm (often a different arm per quantity): CKM (lines 3274-3275), k_H = 2 (2715), Tietz/arm3 (3594, 3885), q-CG g_A (3257).
3. The two muon Type-B producers rest on the scale 8G, which the repo's own status file calls "the only hit of 22 preregistered scales … not a derivation", applied to the proton constant 12 it calls "fitted".
4. Measured numbers inside model equations: PDG quark masses and alpha_s in the CKM arms the scorecard quotes; AME Q_alpha and masses in the alpha half-lives; the literature neutron phase-space factor 1.6887 in tau_n; magic numbers / the Mayer–Jensen level order in the shell terms.
5. Not audited: imported modules and the mass-table witness columns (`B_shell_MeV`, `E_C_corpus_MeV`); one possible code/docstring mismatch found (spin-orbit scale uses (q − 1/q)² where the docstring says hbar_q², a factor ≈ 4.45).


### Batch 5

### Audit batch 4 — zero-fit claims of Standard-Model producers

Read-only audit. Classes: S = selected by agreement with data, E = measured number inside the model equation, U = unexplained literal, L = literature import, OK = derived or comparison only. Line numbers refer to the producer script. Witness values quoted are from the committed witness JSON.

Shared upstream block (appears in almost every producer here, listed once): the "pure q_0" electroweak scales are built from formulas the scripts state but do not derive or cite. They are U in every script that repeats them:

| class | what | quote (heavy_quark_unification_rg_probe.py) |
|---|---|---|
| U | alpha_EM cubic source term | L571 `t_em = qv * _qbal(9, qv) * _qbal(10, qv) + two / (three * pi)` |
| U | v_EW cubic source term | L577 `t_ew = qv * (q2 / two) * _qbal(4, qv) * _qbal(6, qv) * _qbal(8, qv) + one / pi` |
| U | rho-parameter shift with no top mass | L589 `drho = three / (mp.mpf(32) * (pi ** 2))` |
| U | vacuum-polarisation weight 14/3 | L596 `+ (mp.mpf(14) / three) * (mp.log(mz0_over_mp ** 2) - five / three)` |
| L | Koide relation for m_tau (Koide 1982, an empirical mass relation) | L559-564 `_koide_tau` |
| L | Sirlin one-loop Delta r | L590-598 |

I could not determine from these scripts whether those formulas are derived elsewhere in the paper; inside the scripts they are bare.

---

#### computations/standard_model/strong_coupling_upward_rg_probe.py

- Witness: computations/standard_model/strong-coupling-upward-rg-audit.witness.json; quantities: Lambda_MSbar^(3) (bare 308.27 MeV, dressed 327.34 MeV), alpha_s(M_Z), alpha_s(m_tau), IR-to-UV compression factors.
- Verdict: EMPIRICAL-INPUT — the asserted alpha_s(M_Z) uses the PDG charm and bottom masses as flavour thresholds, and replacing them with the script's own q_0 thresholds moves the result from -0.78 sigma to about -3.1 sigma.

| class | line | what | quote |
|---|---|---|---|
| E | 560-561, 564-577 | PDG m_c, m_b are the N_f thresholds of both primary arms | `mc_ref = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mc_msbar_mev"])`, `mb_ref = ...`; passed to `_evaluate_upward_flow_arms(...)`. The table comment (L61-62) admits "used only for comparison pulls and the standard CKS heavy-quark reference-threshold sensitivity check" |
| E (impact) | 579-589, 617-622 | the "zero-quark-input" cross-check disagrees with the headline | comment L580 "verifying 80x insensitivity"; witness: PDG thresholds 0.117300 (pull -0.78), pure-q_0 thresholds 0.115188 (about -3.1 sigma). No assertion tests this spread |
| S | 698-707, 666-672 | only the dressed anchor is asserted against data | `"name": "type_b_dressed_alpha_s_MZ_within_1sigma_pdg"`, `"type_b_dressed_lambda_nf3_within_1sigma_flag"`. Witness: bare 308.27 MeV is -1.40 sigma vs FLAG, dressed 327.34 MeV is -0.27 sigma |
| S | 609-613 | the asserted number is one of five routes | uses `pdg_2loop_anchor_plus_exact_lambertw_cks`. Witness, dressed arm at M_Z: 0.11616 (-2.04), 0.11628 (-1.92), 0.11730 (-0.78), 0.11859 (+0.66), midpoint 0.11795 (-0.06). The two "exact 2-loop" routes fail 1 sigma |
| U | 505 | midpoint of a 2-loop and a 4-loop value | `as_mz_2l_4l_mid = ((one / u_mz_nf5_2) + as5_mz_4l) / two` |
| U | 360 | Lambda_MSbar^(3) identified with m_p/[3] in the MS-bar scheme | `mu_cell_mev = mp_mev / q3` (no scheme argument) |
| U | 361-362 | "Type-B gluon-reflection" dressing factor | `c_refl = one + (one - qi ** 2) / q3`; only the algebraic identity [3]+(1-q^-2)=q^2+2 is checked |
| U | 581-582 | q_0 thresholds m_tau and [3] m_tau | `pure_q0_mu_45 = sc_p["q_dim_3"] * sc_p["m_tau_mev"]` |
| L | 196-296, 462-483 | perturbative QCD: 2-loop and 4-loop beta coefficients, CKS decoupling 11/72 and 3-loop term, PDG eq. (9.5), RunDec reversion | computed coefficients, not fitted |
| OK | 63-74 | remaining comparison data | pulls only |

- Confidence: high. Not determined: whether c_refl has a derivation in the Lean module beyond the identity.

#### computations/standard_model/heavy_quark_unification_rg_probe.py

- Witness: computations/standard_model/heavy-quark-unification-rg.witness.json; quantities: m_t pole, m_b(m_b), m_c(m_c), m_s(2 GeV), m_d(2 GeV), alpha_s(M_Z) (bare, Type-B, midpoint), sin^2 theta_W(M_Z), g_U, thresholds M_4C(k=6,7,8), M_R(k=14), Lambda_EWB.
- Verdict: SELECTED-INGREDIENT — the asserted m_t, m_b, m_c, m_s come from one arm each out of 6 x 2 (top) and 5 x 4 (bottom/charm) alternatives, and the asserted arm is the closest to PDG in every case; `selected = "none"` is not true of the code path.

| class | line | what | quote |
|---|---|---|---|
| S | 863-913, 1469-1471, 1528-1534 | top: one UV boundary of six is asserted | `"zero_fit_top_pole_mass_from_MR_gU_matches_pdg_within_quarter_percent"` reads `arms["yt_MR_eq_gU"]`. Witness pulls: g_U -0.19, g_1(M_R) -8.5, g_2(M_R) +14.4, two-stage +52.5, Lambda_EWB +43.5 |
| S | 1470, 995-1000 | top: the 1-loop Yukawa value is asserted although the 2-loop value is computed | `["mt_pole_1loop_yuk_gbgs2_gev"]`. Witness: 1-loop 172.51 GeV (-0.19 sigma), 2-loop 178.15 GeV (+19.2 sigma) |
| S | 614-616, 1536-1548 | Pati-Salam exponent k chosen among 6, 7, 8 | `"patisalam_sweedler_k6_k7_k8_simultaneously_bracket_and_close_mb_mc_ms"`, source text "geometric half-step k=7 ... landing m_c(m_c) = 1.2757 GeV (+0.21%)". Witness m_b: k6 -5.65%, k7 -2.07%, k8 +1.31%, k14 +18.2%, Lambda_EWB +32.6% |
| S | 1221-1226, 1493-1495 | charm Clebsch c_10 among four | only `"c10_eq_qDim3_sq"` is read for the assertion and report. Witness at k=7: [3]^2 +0.21%, 9 -1.89%, [3]^2-1 -7.79%, [3] -51.4% |
| S | 1370, 1437-1446 | Type-B alpha_s and Type-B leptons, N_H = 2 are the asserted combination | `top_tb_nh2`, `bc_tb_nh2`. Witness: bare arm gives m_t -2.6 sigma |
| S | 1420 | the selected top arm is fed into bottom and charm | `yt_mut0_ref = mp.mpf(top_tb_nh2["arms"]["yt_MR_eq_gU"]["yt_mut0_1loop_bernoulli"])` |
| U | 737-738 | heavy-quark thresholds as rational multiples of m_tau | `mc_seed_mev = (three / four) * mtau_typeb_mev`, `mb_seed_mev = (mp.mpf(12) / five) * mtau_typeb_mev` (1333 MeV and 4264 MeV, next to PDG 1273 and 4183). Comment L652-653 promises "then refine thresholds once from QOU's own derived m_c(q_0), m_b(q_0) below"; no refinement exists in the code |
| U | 746 | alpha_s taken as midpoint of 2-loop and 4-loop | `as_mz_typeb_mid = (as_mz_typeb_2l + as_mz_typeb_4l) / two` (0.11700 and 0.11840 give 0.11770) |
| U | 612-616 | threshold scales | `mu_lambda_ewb_gev = (v_ew_gev ** 5) / (m_e_gev * (m_p_gev ** 3))`, `mz_gev * (u0_sweedler ** (-14))`, exponents 6, 7, 8 |
| U | 618-629 | Higgs content of the left-right stage | "(N_Phi=1, N_chi=0, N_Delta=1) + N_H=2"; `b1_uv = mp.mpf(42) / sixty_pi`, `b2_uv = -mp.mpf(70) / sixty_pi` |
| U | 811 | top matching scale, i.e. y_t = m_t/(v/sqrt 2) evaluated at v/sqrt 2 | `mu_t0_gev = v_ew_gev / mp.sqrt(two)` |
| U | 546-547, 557 | Type-B muon dressing | `mmu_typeb_mev = mmu_bare_mev * (one - tr_m4_p1_abs / three)` |
| U | 942-955 | 2-loop Yukawa shift with endpoint-averaged couplings | `g3_avg_sq = (g3_uv ** 2 + bern["g3_lo"] ** 2) / two` |
| L | 1162-1206 | b-tau unification and Georgi-Jarlskog factors 3 and 1/3 (GUT Clebsch relations introduced to match m_s/m_mu) | `ms_at_mz_gev = rq_common * (mmu_gev * r_lep_mu_to_mz / three)` |
| L | 796-1050 | Pendleton-Ross/Hill focusing, 1-loop SM and 2HDM beta coefficients, GBGS pole conversion, Chetyrkin mass running, CKS decoupling (11/72, 89/432), 1-loop QED mass running | computed coefficients |
| OK | 63-80 | PDG table | comparison only; I found no PDG value in the model path |

- Confidence: high on the selection findings (read from the witness), medium on whether the scale formulas are derived elsewhere.

#### computations/standard_model/higgs_quartic_plancherel_rg_probe.py

- Witness: computations/standard_model/higgs-quartic-plancherel-rg.witness.json; quantities: m_H tree ([3]/6 v) 124.903 GeV, m_H with 1-loop and 2-loop dressing, single-sheet H_3 variant, Arm B m_H for six M_R candidates, lambda values, alpha_s(M_Z) 0.11519, sin^2 theta_W 0.21056.
- Verdict: EMPIRICAL-INPUT — every dressed or RG-run m_H uses the PDG top pole mass 172.57 GeV inside the model; only the tree value is free of it, and that tree value is one of several reported variants.

| class | line | what | quote |
|---|---|---|---|
| E | 688, 717, 723, 746-770, 809-834 | PDG m_t pole drives y_t, the matching scale and all threshold shifts | `mt_pole_ref = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mt_pole_gev"])`; `_exact_gbgs_2loop_qcd_yt(mt_pole_ref, vew, as_mt)`; `_degrassi_higgs_threshold_shifts(mh_pl_bare, mt_pole_ref, ...)`. The table header (L60) says "Arm A uses zero non-CAL-1/2/3 inputs", true only for the tree line |
| S | 918-925 | Arm A: tree and 1-loop values asserted as a bracket | `"arm_a_tree_plancherel_and_1loop_bracket_pdg_mh"`. Witness: tree 124.903 (-2.70 sigma), 1-loop 125.591, tree/1-loop midpoint 125.247 (+0.43 sigma), 2-loop at mu = M_t 126.023, 2-loop at mu = m_t(MS-bar) 125.392, H_3 variant 125.126 (-0.68 sigma) |
| S | 753 | averaged tree and 1-loop value reported in bold in the summary | `mh_pl_tree_1l_midpoint = (mh_pl_bare + mh_pl_pole_1l_at_mt) / two` |
| S | 777-802, 868-869, 927-934 | Arm B: two of six M_R candidates asserted | `"arm_b_sweedler_k12_k14_chiral_thresholds_bracket_pdg_mh"`. Witness pulls: Markov -6.1, k12 -3.9, k14 +11.7, k15 +17.5, k18 +29.7, k20 +34.5 |
| U | 692, 694 | tree relation m_H = ([3]/6) v and lambda = [3]^2/72 | `ratio_pl = q3 / six`; the sympy block checks identities only |
| U | 702-703 | alternative "single-sheet" normalisation | `ratio_h3_single = (q3 + three) / twelve` |
| U | 707 | UV boundary lambda(M_R) = h^2/24 | `lam_uv_crit = (q3 - three) / twenty_four` |
| U | 603-606 | unification log uses exponent 20 here (14 in the sibling producers) | `l_gqw = -mp.mpf(20) * mp.log(u_sw) / (two * pi)`; gives sin^2 theta_W = 0.21056 against 0.23122 |
| U | 616-617 | flavour thresholds m_tau and [3] m_tau | `mu_45 = q3 * mtau_mev` |
| U | 810 | lambda seed for the upward run | `[g1_mt, g2_mt, g3_mt, yt_mt, lam_h3_single]` |
| L | 184-438 | Sirlin-Zucchini / Degrassi et al. threshold shifts, GBGS, full 2-loop SM RGE (Machacek-Vaughn), CKS, PDG eq. (9.5) | computed coefficients |
| OK | 685-689 | m_H, v PDG | comparison only |

- Confidence: high.

#### computations/standard_model/miyazawa_mu_twostage_mb_and_cat6_scales_probe.py

- Witness: computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json; quantities: mu_p/mu_n (4 arms), m_b(m_b) on a k_H x k_U grid, a_t, a_s, 1S0 crossover E_lab, proton alpha_E and beta_M, T_c (6 arms).
- Verdict: HAS-UNEXPLAINED-LITERALS — the script itself asserts only identities and reports every arm, so `selected = "none"` holds inside it, but it is a menu (any scorecard row taken from it is a pick) and it inherits the selected ingredients of heavy_quark_unification_rg_probe.py.

| class | line | what | quote |
|---|---|---|---|
| S (inherited) | 55-62, 426, 899-904 | imports the heavy-quark scales: alpha_s midpoint, 0.75 and 2.4 m_tau thresholds, k=14, and the y_t(M_R) = g_U arm | comment "Reference UV boundary y_t(M_R) = g_U(q_0) matching heavy_quark_unification_rg_probe.py primary Pati-Salam table" |
| S (latent) | 438-469 | m_b grid, 7 or 8 rungs for each of k_U = 6, 7, 8 | witness at k_U=7: k_H 0..7 gives -2.07, -1.35, -0.17, +0.88, +1.85, +2.73, +3.54, +4.30 %. The grid crosses PDG, so a quoted rung is a choice |
| S (latent) | 284-301 | four exchange-current arms for mu_p/mu_n | witness: 1-body -2.26%, arms -1.99, -1.97, -1.93, -2.15 %. None closes the gap |
| S (latent) | 685-702 | paired arms for a_t, a_s, E_lab | witness: a_t -0.80% / -0.04%; a_s +5.1% / +0.18%; E_lab +9.1% / -1.4% |
| U | 685 | effective range | `r0t_pair_fm = (six / five) * lambda_pi_fm` |
| U | 641, 643 | core radius and "gyrator" factor | `r_core_fm = two * lambda_p_fm`, `gamma_gyr = (one + qi0) / two` |
| U | 681 | deuteron binding | `bd_qou_mev = (m_e_mev / three) * q3 * q4 * (one + (h0 ** 2))` |
| U | 691-692 | singlet scattering length | `as_tait_gyr_fm = -lambda_pi_fm / (two * gamma_gyr * dinf_minus_1_poly)` |
| U | 725, 729 | deconfinement points | `h_d_sq = (mp.sqrt(nineteen) - three) / two`, `h_n_sq = mp.sqrt(three) - one` |
| U | 739-746 | three T_c formulas | `tc_cal3_qd_mev = ((q_d + one / q_d) / two) * m_pi_pm_mev` |
| U | 660 | 4-node "Borromean Tait" network | `edges = [(0, 2, q0), (2, 1, qi0), ...]` |
| L | 712-713 | heavy-baryon chiral perturbation theory polarisabilities, beta = alpha/10 | `alpha_e_hbchpt_1e4fm3 = ((five * mp.pi) / six) * vol_pol_pi_fm3 * mu_pi_sq * ten_4` |
| L | 688, 735-737 | effective-range expansion; Goldberger-Treiman; SU(6) g_A = 5/3; Gasser-Leutwyler sqrt(8) f_pi | `f_pi_gt_mev = (mp_model_mev * ga0_sym3) / (four * mp.pi)` |
| OK | 54, 888 | charged-pion mass | Cal_pi (the constant is named `M_PI_PM_MEV_VALIDATION`) |
| OK | 279-280 | exact-match delta_G | diagnostic only, not used in any arm |

- Confidence: medium. A preregistration file exists (commit f76b4c29be, same day as the probe commit 3d970fa6f1); I did not check whether the arms match it or which arm any scorecard row cites.

#### computations/standard_model/seesaw_pmns_weinberg_lock_probe.py

- Witness: computations/standard_model/seesaw-pmns-weinberg-lock.witness.json; quantities: m_nu1..3, Delta m^2_31, Delta m^2_21, sum m_nu (5 arms); sin^2 theta_13, theta_12, theta_23, delta_CP, J_CP (5 arms x 2 phases); sin^2 theta_W lock 0.231142.
- Verdict: SELECTED-INGREDIENT — the asserted neutrino spectrum and mixing angles are the best arms of two candidate lists, and the solar angle is taken at a different phase from the Jarlskog invariant in the same assertion.

| class | line | what | quote |
|---|---|---|---|
| S | 395-431, 539, 563-572 | seesaw: arm S1 of five is asserted | `hl_s1 = seesaw_arms["Arm_S1_MR_k14_q0_framed_tau_Hecke4h2"]`. Witness Delta m^2_31: S1 +1.6%, S2 (bare m_tau) -17.5%, S4 (k=12) +28000%, S5 +130% |
| S | 399 vs 406 | the sqrt(q_0) "framing" of the Dirac mass is what separates +1.6% from -17.5% | `mp.sqrt(q0) * m_tau_qou_gev` |
| S | 348-349 | two hierarchy steps | `r23_hecke_4h2 = four * (h0 ** 2)` (Delta m^2_21 +4.2%) vs `r23_gj_lepton` (+8.5%); the former is asserted |
| S | 450-471, 575-584 | PMNS: two of five charged-lepton angles asserted | `"reciprocal_3x_gj_and_hecke_h0_charged_lepton_arms_match_reactor_theta13_within_1sigma"`. Witness theta_13 pulls: C1 -43.9, C2 -28.0, C3 -0.36, C4 -0.22, C5 -2.2 |
| S | 493-505, 586-594 | phase: theta_12 taken at 2 pi/5, J_CP and delta_CP at pi/2 | assertion mixes `hl_c3["J_CP_PMNS_orth_85dps"]` with `hl_c3["sin2_theta12_bring_z5_2pi5_85dps"]`. Witness: sin^2 theta_12 = 0.3407 at pi/2 (+2.7 sigma), 0.2977 at 2 pi/5 (-0.85 sigma) |
| S (upstream) | 322, 558 | M_R exponent 14 is the "Weinberg-locked" value, i.e. the exponent that reproduces sin^2 theta_W | `abs(sin2_mz_w5_lock - mp.mpf("0.23122")) < one / mp.mpf(2000)` (measured value typed inline, outside the comparison table) |
| U | 354 | lightest neutrino mass set to zero, normal ordering assumed | `mnu1_ev = zero` |
| U | 392-393 | SO(10) arm scales | `mr_so10_color_gev = mu_lambda_ewb_gev / q3` |
| U | 588-590 | expected J_CP is the model's own value | `"expected": "-0.034"` |
| L | 157-185 | tribimaximal mixing (Harrison-Perkins-Scott ansatz, built to match data), TM2 sum rule, Type-I seesaw, Fritzsch angle sqrt(m_e/m_mu), Georgi-Jarlskog 3 | `p1 = sp.Matrix([[4, -2, -2], ...])` |
| OK | 265 | CODATA proton/electron ratio | Cal_q |
| OK | 49-80 | NuFIT and PDG table | comparison only |

- Confidence: high.

#### computations/standard_model/strong_cp_su3_audit.py

- Witness: computations/standard_model/strong-cp-su3-audit.witness.json; quantities: theta_bar_tree = 0 residuals, J_CP "zero-fit" 2.2385e-5, |V_us| 0.2097, |V_cb| 0.0400, |V_ub| 0.00416, six quark masses at 2 GeV, Ellis-Gaillard shift 2.2e-16, benchmark J_CP 2.885e-5.
- Verdict: EMPIRICAL-INPUT — the arm labelled "QOU zero-fit" contains the measured muon/electron mass ratio, a typed tau mass, a PDG top mass and two typed Lambda ratios; the theta_bar = 0 statements are algebraic identities and are unaffected.

| class | line | what | quote |
|---|---|---|---|
| E | 399-400, 461, 473, 479 | measured muon mass feeds m_s, hence m_c, the Cabibbo step and J_CP | `r_mu_e_codata = codata("muon-electron mass ratio").value`; `ms_2gev_qou = (m_mu_gev / three) * (...)` |
| E | 465 | tau mass typed as a number in the "qou" bottom mass | `mb_2gev_qou = mp.mpf("1.77686") * (` (PDG m_tau = 1776.86 MeV) |
| E | 419, 431, 469-472 | PDG top MS-bar mass sets the scale for the model m_t | `mt_mt_pdg = mp.mpf("162.5")`; `alpha_s_mt = alpha_s_2loop_asymptotic_exact(mt_mt_pdg, lambda_nf5_gev, 5)`; used in `mt_2gev_qou` |
| U | 423, 429, 435, 440 | flavour-threshold Lambda ratios typed as decimals | `lambda_qcd_nf3_gev * mp.mpf("0.885")`, `lambda_nf5_gev = lambda_qcd_nf3_gev * mp.mpf("0.635")`; both enter the model masses |
| U / S trace | 407-409 | a clipped empirical-looking floor was tried and then overwritten | `r_uc_common_qou = max(mp.mpf("0.00185"), (v_us_cayley_q0 ** 2) - r_ds_common_qou)` then comment "Wait: use pure algebraic QOU ratio ..." and `r_uc_common_qou = (h0 ** 2) / (q3 ** 3)` |
| U | 301 | weak mixing angle | `sin2_tw_tree = three / mp.mpf(13)` (comment: "3/13 tree / 0.23122 running; check both!"; only 3/13 is used; gives M_W = 77.6 GeV) |
| U | 469, 473 | y_t = 1 and the charm relation | `mt_2gev_qou = (v_weak_gev / mp.sqrt(two)) * (...)`, `mc_2gev_qou = mt_2gev_qou * ((ms_2gev_qou / mb_2gev_qou) ** 2) * q3` |
| U | 478-484 | mixing steps and phases | `cd_qou = h0 / (two * q2 * q3)`, `cu_qou = (h0 / q2) ** 2`, `w23_L_qou = mp.mpc(zero, -cu_qou)` |
| U | 556-557 | benchmark arm carries factors 4 and 0.75 | `cu_fx = (mc_at_2gev / mt_at_2gev) * four`, `cd_fx = (ms_2gev_pdg / mb_at_2gev) * mp.mpf("0.75")`; this arm's J_CP is quoted in the description next to PDG 3.08e-5 |
| E (benchmark only) | 417-418, 551-553 | PDG quark masses typed inline, no comparison table | `mc_mc_pdg = mp.mpf("1.273")`, `mu_2gev_pdg = mp.mpf("0.00216")` |
| L | 581 | neutron EDM per unit theta | `dn_per_theta_ecm = mp.mpf("2.4e-16")` |
| L | 232-260, 584-590 | 2-loop alpha_s and mass running; Ellis-Gaillard estimate; Georgi-Jarlskog; Fritzsch texture | |
| OK | 331-337 | arbitrary phase trials | test the identities only |

- Confidence: high. The witness carries `free_parameters: 0` and no `selected` field. Model masses at 2 GeV are far from data (m_c 0.395 GeV, m_t 322.8 GeV), so nothing here looks tuned; the problem is the "zero-fit" label.

#### computations/standard_model/weinberg_two_stage_chiral_threshold_probe.py

- Witness: computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json; quantities: sin^2 theta_W(M_Z) and alpha_s(M_Z) on a 96-row grid (two routes each), single-desert baselines, neutron lifetime tau_n (3 arms), Ft, lambda.
- Verdict: SELECTED-INGREDIENT — the headline sin^2 theta_W row is the best of 96 (model x N_H x M_R x M_U) combinations, and tau_n additionally takes the measured phase-space factor f = 1.6887 as a model input.

| class | line | what | quote |
|---|---|---|---|
| S | 397-433, 481-521, 673-675, 704-719 | headline row hand-picked from the grid | `hl_triplet_nh2_k14_lewb = two_stage_table["LR_Triplet_Seesaw_DParity__NH2__MR_Sweedler_k14_7hop__MU_Lambda_EWB_cubic"]`. Witness, |error| on sin^2 theta_W over 96 rows: this row 0.034% (rank 1), next 0.108%, 0.156%, worst 9.5%. This is the origin of the "Weinberg-locked" k = 14 used by the other producers |
| S | 705, 713 | 1-loop sin^2 theta_W asserted with 2-loop alpha_s | `["sin2_thetaW_MZ_1loop"]` and `["alpha_s_MZ_2loop_ll"]`. Witness for this row: sin^2 2-loop +0.54%; alpha_s 1-loop -5.9%, 2-loop -1.55% |
| S | 532-573 | two routes for alpha_U | Route B (internal alpha_EM) is the headline; Route A (`inv_au_kashaev`) gives -1.39% |
| E | 653-654, 660-662 | measured neutron phase-space factor inside tau_n, taken from the table headed "NEVER used upstream in any model formula" | `f_c_n = mp.mpf(COMPARISON_BOUNDARY["wilkinson1982_neutron_fC"])`, `f_r_n = f_c_n * (one + delta_out_n)` |
| E? | 647-652 | outer radiative correction read from another witness | `outer_witness["data"]["outer_correction"]["delta_out_model"]`; its producer (computations/probes/neutron_outer_rc_and_ft_ratio_probe.py) uses `codata("fine-structure constant")` at L110 and `f_n = mp.mpf("1.6887")` at L170 |
| S | 629-645, 729-738 | axial coupling: q-Clebsch arm kept, Sym^3 arm "excluded" by the data | `"qcg_correlated_tau_n_strictly_brackets_bottle_and_beam_and_excludes_sym3"`. Witness: 882.65 s (qCG), 881.52 s (AG2), 899.41 s (Sym^3); bottle 878.4(5), beam 887.7(22) |
| U | 631-635 | axial mass and Born coefficients | `ma_over_mp_2pi = one + (two * m_pi_mev) / m_p_mev`, `c_born_a_sym3 = (three / four) * (six / g_a_sym3)` |
| U | 391 | second unification coupling | `inv_au_kashaev = (four * pi / three) / hbar_q0` |
| U | 450 | single-desert exponents | `for k_step in (17, 18, 20, 21):` |
| U | 619-627 | CKM V_ud closed form | `a_star = a_num / z_ud_num` |
| L | 165-220, 136-162 | Machacek-Vaughn 2-loop gauge matrix, left-right beta coefficients, Amaldi-de Boer-Furstenau leading-log step, Georgi-Quinn-Weinberg | |
| L | 637-641, 657-662 | Marciano-Sirlin radiative correction form; neutron lifetime master formula | `delta_rv_qou = a2pi * (three * mp.log(mz_over_mp_l2) + ...)` |
| OK | 51, 330 | pion mass, proton/electron ratio | Cal_pi, Cal_q |

- Confidence: high on the grid selection (ranked from the witness). tau_n is not tuned to either measurement (it sits 8.5 sigma above the bottle average), but it is not a pure model value.

#### computations/standard_model/sm_completeness_and_obstructions_probe.py

- Witness: computations/standard_model/sm-completeness-and-obstructions.witness.json; quantities: operator counts (16 Weyl states, 27/25/35 operator classes), anomaly sums, threshold scales and suppression ratios, m_mu bare (+211 ppb) and Type-B (-1.03 ppb), m_nu3 tree 0.0505 eV and 1-loop 0.0362 eV, M_H2 (k=2) 1691 GeV, mu_p/mu_n arms, cell entropy, Hausdorff dimension.
- Verdict: HAS-UNEXPLAINED-LITERALS — the counting and identity content is clean, but the one data-facing assertion (muon mass to under 2 ppb) rests on an uncited coefficient 8·Catalan/3, and the neutrino row reuses the selected seesaw arm.

| class | line | what | quote |
|---|---|---|---|
| U (S suspected) | 139, 186, 1284-1290 | muon correction coefficient, asserted against the measured muon mass | `eight_g = mp.mpf(8) * mp.catalan`, `dk_d = _mul((-eight_g / three, mp.mpf(0)), trm4_d)`; assertion `"row29_typeb_muon_equipartition_sub_2ppb_and_jet_converged"` requires `mp.fabs(mp.mpf(r29["m_mu_TypeB_rel_ppb"])) < two`. Witness: bare +211.2 ppb, Type-B -1.03 ppb |
| U | (cross-file) | three different "Type-B" muon formulas exist in this batch | here the Catalan jet; heavy_quark L557 `mmu_bare_mev * (one - tr_m4_p1_abs / three)`; weinberg_dim5 L798-799 `m_mu_bare_mev * (q0 ** dk_typeb)` giving 104.97 MeV (-0.65%) |
| S (inherited) | 584, 612-613 | neutrino row uses the selected seesaw arm (k = 14, sqrt(q_0) framing) | `md3_gev = mp.sqrt(q0) * m_tau_typeb_gev`, `mnu3_tree_ev = ((md3_gev ** 2) / mr_k14_gev) * billion` |
| S (suspected) | 582 | second-doublet mass fixed at exponent 2 | `mh2_k2_mz_gev = mz_qou_gev * (u0_sweedler ** (-2))`. In the miyazawa witness the (k_U=7, k_H=2) rung is the one closest to PDG m_b (-0.17%) |
| U | 660 | bottom Yukawa as twice the tau mass | `yb_mz = mp.sqrt(two) * (two * m_tau_typeb_gev) / v_ew_qou_gev` |
| U | 638-639 | 1-loop alpha_s with fixed 23/(6 pi) and 7/(2 pi), no thresholds | `inv_as_mz_1l = (mp.mpf(23) / (mp.mpf(6) * pi)) * mp.log(mz_qou_gev / lam3_gev)` |
| U | 713 | benchmark gradient | `dq_frac_benchmark = mp.mpf(5) * (mp.mpf(10) ** (-4))` |
| U | 347-356, 1265-1273 | the eight beyond-SM classes are a typed list, so the "35:8" assertion counts the list | `non_sm_active_qou_classes = [...]` |
| U | 190-193 | a Newton iteration solves for q although the header says "Zero numeric root finders" | `for _ in range(14): ... q_cur = q_cur - fv / dfv` (method issue, not a fit) |
| L | 615-672 | Babu-Leung-Pantaleone / Antusch et al. running of the dimension-5 operator; Koide; 1-loop SM slopes | |
| OK | 594-599 | CODATA muon mass | comparison only |
| OK | 205-428 | Weyl-state, anomaly and operator-singlet enumeration | exact integer arithmetic |

- Confidence: medium. A preregistration file exists; I did not find the Catalan coefficient or the k_H = 2 choice in it with a quick search, and I did not open the Lean theorem `row29_type_b_reflection_portal_and_euler_double_pole` to see whether 8G/3 is derived.

#### computations/standard_model/weinberg_dim5_rg_and_chiral_ckm_alpha_probe.py

- Witness: computations/standard_model/weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json; quantities: dimension-5 running factors (5 intervals), neutrino spectrum (8 arms), m_u/m_d, m_u(2 GeV), Q_KM (4 arms), CKM |V_ub|, |V_cb|, |V_us|, J_CP, alpha, beta, gamma (12 arms), quark masses at 2 GeV.
- Verdict: EMPIRICAL-INPUT — the measured pi0, K+ and K0 masses are inside the m_u/m_d model equation that feeds every "chiral" CKM arm, and the closing assertion takes |V_ub| from one arm and alpha from two others.

| class | line | what | quote |
|---|---|---|---|
| E | 1317-1319, 1330-1337, 1357-1358 | measured meson masses give m_u/m_d, then m_u(2 GeV) and the up-sector mixing angle | `mpi_0 = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mpi0_mev"])`, `mk_p = ...`, `mk_0 = ...`; `num_u = (mk_p ** 2) - (mk_0 ** 2) + ...`. The table is headed "NEVER used upstream in pure-q_0 model formulas" (L53) |
| S | 1814-1866 | assertion mixes arms: V_ub from an orthogonal-phase arm, alpha from two pentagon-phase arms, with windows typed around the PDG values | `mp.mpf("0.00360") < wo_orth_lo["v_ub"] < mp.mpf("0.00390")`, `mp.mpf("83") < wo_z5_tb["alpha_deg"] < mp.mpf("87")`. Witness: the V_ub arm has alpha = 96.7 deg (+2.4 sigma); the alpha arms have V_cb at -7.3 sigma and beta at about +5 sigma |
| S | 1440-1573 | 12 CKM arms from 4 mass-ratio options x 2 phases x 2 Cabibbo options x framed/unframed | no arm is within 2.5 sigma on all of V_ub, V_cb, alpha, beta, gamma |
| S | 1394-1412 | electromagnetic parameter chosen among 1, [3]/2, [2] | witness m_u/m_d pulls: +1.51, +0.75, +0.07, -0.23 |
| S | 1271-1313 | eight neutrino arms | witness Delta m^2_31: -17.5%, +1.6%, -17.6%, -52.7%, -41.8%, -27.8%, -78.2%, +277% |
| OK (useful) | 1293-1296 | the script's own RG-corrected version of the headline seesaw arm | Delta m^2_31 goes from +1.6% (tree) to -41.8% once the 1-loop running is applied; the seesaw producer asserts only the tree value |
| U | 1241 | neutrino hierarchy step differs from the seesaw producer (4 h^2 there) | `tbm_m2_over_m3 = one / (q3 + one)`; gives Delta m^2_21 +111% on the same arm that gave +4.2% there |
| U | 1310 | SO(10) scale differs from the seesaw producer (Lambda/[3] there) | `mu_lambda_ewb_gev / ((q2 * q3) ** 2)` |
| U | 1389, 1400, 1406 | chiral inputs | `s_nlo_qou = three * (q3 ** 2)`, `q3 / two`, `q2` |
| U | 1419-1420, 1450 | 2-3 mixing steps and the q_0 "framing" | `cu_common_tbm = mp.sqrt(mc_2gev_gev / (q3 * mt_2gev_gev)) / two`, `cd_common_tbm = mp.sqrt(ms_2gev_gev / mb_2gev_gev) / (two * q2 * q3)`, `mp.mpc(q0 * cd_common_tbm, zero)` |
| U | 854 | quartic taken as the mean of two candidates | `lam_h_log_mid = (lam_h_plancherel_ir + lam_h_uv_skein) / two` |
| U | 897-898 | thresholds 0.75 and 2.4 m_tau again | `mc_proxy_mev = (three / four) * m_tau_qou_mev` |
| S (inherited) | 926, 985, 1041-1044 | y_t(M_R) = g_U, k = 7, c_10 = [3]^2 carried in as fixed | comment "Charm quark ... from #13306 quadratic 10x10 lock (c_10 = [3]_{q_0}^2)". Here m_c(m_c) comes out 1.2481 GeV (-2.0%), against +0.21% in the heavy-quark witness for nominally the same recipe |
| L | 583-641, 1329-1350 | Weinberg (1977) quark-mass ratios, Dashen's theorem, Kaplan-Manohar ellipse; Babu-Leung-Pantaleone / Antusch et al. anomalous dimension; Georgi-Jarlskog; Fritzsch-type angles | |
| OK | 51, 791 | pion mass, proton/electron ratio | Cal_pi, Cal_q |

- Confidence: high.

---

#### Summary

1. Nine producers audited (eight from batch4.txt plus the producer of strong-coupling-upward-rg-audit); none is CLEAN: 4 EMPIRICAL-INPUT, 3 SELECTED-INGREDIENT, 2 HAS-UNEXPLAINED-LITERALS.
2. Measured numbers inside model equations: PDG m_c, m_b as thresholds (strong coupling, moves alpha_s(M_Z) by 2.3 sigma); PDG m_t (Higgs dressing and RG); muon/electron ratio, typed m_tau 1.77686 and PDG m_t (strong-CP "zero-fit" arm); neutron phase-space factor 1.6887 (tau_n); pi0, K+, K0 masses (m_u/m_d and CKM).
3. `selected = "none"` is false wherever an assertion reads one arm: sin^2 theta_W row is rank 1 of 96; m_t arm is 1 of 6 and uses the 1-loop value (2-loop is +19 sigma); k = 7, c_10 = [3]^2, sqrt(q_0) framing, 3 sqrt(m_e/m_mu) and the 2 pi/5 phase are each the best of their lists.
4. The exponent menu M_Z (q_0^2 - 1)^(-k) is used with k = 2, 6, 7, 8, 12, 14, 15, 17, 18, 20, 21 across these scripts; k = 14 is fixed by matching sin^2 theta_W and then propagates into the top, bottom, charm, neutrino and Higgs rows.
5. Recurrent uncited literals: thresholds 0.75 and 2.4 times m_tau, alpha_s as a 2-loop/4-loop midpoint, Lambda ratios 0.885 and 0.635, three mutually inconsistent "Type-B" muon formulas (one with 8·Catalan/3 that lands the muon mass at -1 ppb), and two different neutrino hierarchy steps (4 h^2 vs 1/([3]+1)).



