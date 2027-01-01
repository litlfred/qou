# Rows of the accuracy page that take the Pathway A1 neutron–proton split as an input

Date: 2026-12-31. Main after PR #22297 (Pathway A1 rows Selected; owner card "A Selected, with a way back").
Rule applied: owner ruling 2026-12-10, "one selected ingredient makes the estimate selected".

## 1. How the trace was made

A script listed the scorecard's input witnesses whose producer refers to Pathway A1 (24 of 301), then the
generator rows that print values from each. For each row the keys the generator prints were read, and for
the nuclear producers the lines where the A1 neutron mass or the A1 decay energy enters. A producer that
only quotes A1 beside its own value is not counted. No number was recomputed.

## 2. Relabelled in this pull request (1 row)

| Row | What it takes from A1 | Old | New |
|---|---|---|---|
| Table 3.4a "Unified free-neutron lifetime τ_n (Pathway A1 phase space …)" and its Key-results line | the endpoint `Pathway_A1_Q_n_keV` and phase space `Pathway_A1_f_sym`; printed value `Pathway_A1_endpoint_weinberg_va_ln3` | Conditional | Selected |

This row shows one observable and its printed value is the A1 arm, so the rule applies without a further
choice.

## 3. Rows that take A1 but were NOT relabelled, with the reason

### 3a. Rows already labelled External formula (two questions for the owner)

| Row (generator line on this branch) | What it takes from A1 (printed key) | Label now |
|---|---|---|
| Primordial helium fraction Y_p (3255) | `dm_A1_MeV` and `tau_A1_s`; printed arm `post_swarm_A1_ReebCoester_Bd_N3` | External formula |
| Reactor inverse-β threshold, in the neutrino-scattering row (4576) | `E_th_Pathway_A1_MeV`; the CEvNS and CHARM-II figures in the same row do not use A1 | External formula |
| Muon capture and radiative neutron decay (5464) | the radiative branching ratio is computed at the A1 split (`BR_BGO_Pathway_A1_vs_R2_collapse_factor`); the capture rate does not use it | External formula |
| Neutron β-decay correlations (5476) | printed arm `qou_full_zero_fit_CB_gA_mu_A1` | External formula |
| Superallowed Ft and solar pp fusion (5416) | printed arm `pathway_A1_PDG_gA_KB_Lambda_Stage3A` (which also uses the PDG axial coupling) | External formula |
| Tritium half-life and mirror decays (5428) | printed arm `qou_D_plus_Delta1232_MEC_hq_CloudyBag_PathwayA1_f` | External formula |
| Isobaric analog states (2670) | the producer reads the A1 split (`dm_np_qou`) for the neutron–hydrogen mass difference | External formula |

Open questions: (i) when a row is both an external formula and built on a selected ingredient, which word
does it carry? The glossary lists Selected first, which would make these Selected and lose the word that
says the formula is imported. (ii) Rows 4576 and 5464 hold several observables of which only one uses A1;
relabelling the whole row would mislabel the others, and splitting the row changes the table.

### 3b. Nuclear mass models that use the A1 neutron

These producers build every nuclear rest mass as `Z * m_p + N * m_n_pred_a1 - B` and the composite
β-decay energy as `q_n_a1 + ΔB + …`:

| Producer | Lines | Scorecard rows fed |
|---|---|---|
| `target5_actinide_octupole_alpha_cluster_probe.py` ("Mission 8") | 1474, 1511 | the Mission 8 rest-mass and β⁻ rows, including Key results and the section 2 summary |
| `target5_tv_n44_light_heavy_closure_probe.py` | 752, 783 | the Turaev–Viro N44 rows |
| `target5_heavy_a_n44_hinge_exchange_synthesis_probe.py` | 720, 751 | the Target 5 synthesis rows |
| `wave2_cm_recoil_bohr_wheeler_2548_probe.py` | 425, 426 (`use_a1_mn` switch), 497, 532 | the Wave-2 rows, in the arms where the switch is on |

In these models the **rest-mass** and **β⁻ decay-energy** figures use the A1 neutron; the **binding** figures
do not (the binding is computed before the neutron mass enters), and the **α-decay** figures do not (the
neutron masses cancel). Many of the rows print binding, rest mass and decay energies in one line, and
several are headline rows. They were not relabelled here: applying the rule would move the Mission 8
rest-mass and β⁻ headlines to Selected, which the owner should see first, and the per-cell reading of each
combined row has not been done.

### 3c. Producers that only quote A1 (no relabel)

`lipkin_nogami_shared_core_qbeta_qalpha_probe.py`, `dn2m_stage20_ln_fixed_point_probe.py`,
`dn2m_stage8_species_d_scored_probe.py`, `unified_2548_nuclide_topological_atlas_weld_probe.py`,
`surface_symmetry_skin_and_alpha_quartet_probe.py` and `coupled_qou_beyond_sm_predictive_probe.py` read
`q_n_a1_MeV` from the 2026-12-09 Cottingham witness as `q_n_cott`. By the owner's ruling of 2026-12-14 the
production arm scores with the other neutron and keeps this one for comparison only. Whether each of the six
uses `q_n_cott` in a printed figure was not checked line by line; `isobaric_qbeta_wigner_tfs_probe.py` and
`shared_alpha_octupole_and_gm_spin_qbeta_probe.py` compute their own A1 neutron and their rows were already
relabelled Selected on 2026-12-17.

## 4. Limits

The trace is by key name and by the producer lines quoted; it is not a recomputation with A1 replaced. Rows
that use the measured split were not found among those listed, but the six producers of 3c were not read in
full.

## 5. Literature

None needed: this is a dependency trace inside the repository.

## 6. Owner answer and what was then marked, 2026-12-31 / 2027-01-01

Owner card tap (relayed), verbatim: *"A Only figures that use it (Recommended)"* — *"Each such figure is
marked 'Selected input'; imported formulas keep that label too. Binding and alpha energies stay as they are.
The neutron-lifetime row becomes Selected. No number moves."*

Applied in this pull request. Each row below keeps its status word and gains the note "Selected input: …"
naming the figure that uses the Pathway A1 split. No number changed.

| Row | Figure marked | Status word (unchanged) |
|---|---|---|
| Unified free-neutron lifetime τ_n | whole row | Conditional → **Selected** (section 2) |
| Primordial helium fraction Y_p | the helium fraction | External formula |
| Neutrino scattering row | the reactor threshold only (not CEvNS, not CHARM-II) | External formula |
| Muon capture and radiative neutron decay | the radiative branching figure only (not the capture rate) | External formula |
| Neutron β-decay correlations | the arm shown | External formula |
| Superallowed Ft and solar pp fusion | the arm shown | External formula |
| Tritium half-life and mirror decays | the arm shown | External formula |
| Isobaric analog states | the neutron–hydrogen mass difference | External formula |
| Wave-2 model, rest-mass table row | rest-mass figures (not binding) | Conditional |
| Target 5 synthesis, rest-mass table row | rest-mass figures (not binding) | Conditional |
| Turaev–Viro N44, rest-mass table row | rest-mass figures (not binding) | Conditional |
| Mission 8, rest-mass table row | rest-mass figure (not binding) | External formula |
| Wave-2 / Target 5 / Turaev–Viro, "full 2,548-nuclide" rows (3 rows) | the β⁻ figure (not binding, not α) | Conditional |
| Wave-2 / Target 5 / Turaev–Viro / Mission 8, β⁻ table rows (4 rows) | the β⁻ figures | Conditional; Mission 8 External formula |
| Hartree–Thomas–Fermi–Scott composite Q_β⁻ (`coupled_qou_beyond_sm`) | the composite decay energy | Selected (already) |
| Key results: Mission 8 rest masses; Mission 8 β⁻ decay energy | the headline figure | External formula; Selected input |
| Section 2 summary: "1. Mass", "4. Weak β-decay" | as above | Conditional (text) |
| Dashboard block of the introduction: Mission 8 rest masses; β⁻ decays | as above | conditional (its own label) |

Not marked, as the owner's answer says: every binding figure and every α-decay figure of these models (in
the two-mass α-decay energy the neutron masses cancel).

**`coupled_qou_beyond_sm_predictive_probe.py`, read line by line for the split.** It reads `q_n_a1_MeV`
from the 2026-12-09 Cottingham witness as `q_n_cott` (line 794) and uses it once, at line 1122:
`q_bare_nuc = q_n_cott + d_sym + d_coul + d_sh_hf + (p_dau - p_par)`, the bare composite β⁻ energy of each
of the 1,009 transitions. So its composite Q_β⁻ figures use the A1 split; nothing else in the file does. Its
row was already Selected and is now also marked.

**The other producers that read `q_n_cott`.** `unified_2548_nuclide_topological_atlas_weld_probe.py`
(lines 743, 826) and `surface_symmetry_skin_and_alpha_quartet_probe.py` (lines 923, 1060) also use it in
their composite β⁻ energy; their β⁻ rows were relabelled Selected on 2026-12-17 and are not marked again.
`lipkin_nogami_shared_core_qbeta_qalpha_probe.py`, `dn2m_stage20_ln_fixed_point_probe.py` and
`dn2m_stage8_species_d_scored_probe.py` only read and report it; no figure of theirs uses it.

**A mismatch left as found.** The dashboard block of the introduction labels the Mission 8 rows
"conditional", while the accuracy page labels them External formula. The dashboard has its own label
mechanism; it was not changed here beyond the note.
