# Where compute and Lean use a Dirac operator other than the twisted categorical one

Date: 2026-12-19. Read-only audit: nothing in `computations/` or the Lean tree is
changed. Requested by the owner on 2026-12-19 (15:04Z, thread "Dirac cone / Kubo"):

> "Go. Also have an audit run to check if other places in compute or lean are not using
> twisted categorical Dirac, but are using something else."

after ruling, 14:51Z, "Use full categorical twisted dirac" for the Dirac-cone Kubo step
(PR 15975).

## 1. What "the full twisted categorical Dirac" is taken to mean

No single declaration in the corpus carries that name. This audit reads it as the family
below, all over a generic commutative ring before any transcription functor, with no
dagger and no gauge group (owner ruling 2026-12-10).

| piece | content block | Lean |
|---|---|---|
| odd Dirac of an odd pair `x₊ : V₀ → V₁`, `x₋ : V₁ → V₀`; `D = [[0, x₋], [x₊, 0]]` on the biproduct, grading `γ` | `def:odd-dirac-operator` | `MathlibExt/CategoryTheory/OddDirac.lean:40` `oddDirac`, `oddDirac_sq` |
| braiding twist: the odd pair `(β_{X,Y}, β_{Y,X})`; `D_β²` is the monodromy, i.e. the twist defect `θ_{X⊗Y}(θ_X⁻¹ ⊗ θ_Y⁻¹)` | `prop:braiding-dirac-twist-defect` | `QOU/PreTranscription/T2OddDirac.lean:90` `braidDirac_sq`, `:108` `braidDirac_sq_twist` |
| two-term operator `𝒟_∇ = q⁻¹ N + (1 − q⁻¹) P`, `P` the Reeb term, the even Laplacian of the odd pair `(∇, (A ◁ ι) ≫ μ)` | `def:categorical-dirac-operator` | content sibling `dynamics-of-the-vacuum/categorical-dirac-operator.lean`; library copy `QOU/Core/QDifferentialGeometry.lean:43` `CategoricalDiracOperator`, `:70` `…WithContraction` |
| cellular realisation `B = [d₀ᵀ; d₁]`, `D = [[0,B],[Bᵀ,0]]`, `D²` = Hodge Laplacian | `prop:cellular-dirac-bridge` | `MathlibExt/Electrical/CellDiracBridge.lean:255` `cell_dirac_bridge`, `CellDiracDuality.lean:40` `diracB` |

**Other reading, flagged.** "Twisted" could instead mean the twisted derivations or
twisted spectral triple on the Podleś spinor module
(`2026-12-07-spinor-module-categorical-dirac.md` §5). Under that reading the spinor-module
rows of §3.2 move from "rebasable" to "reference". The owner should say which is meant
(§6, decision D0).

## 2. Method and its limits

- On `main` `4a2154ef5`, excluding `fsh-guts/`: 90 Python files under `computations/` and
  `tools/`, and 134 `.lean` files under `folio/`, contain "dirac" (case-insensitive). Each
  was opened and classified by hand.
- **Name-blind.** The scan finds operators that are *called* Dirac. An odd operator built
  under another name (a "chirality pair", a block matrix `[[0,B],[Bᵀ,0]]` with no Dirac in
  its name) is not found. The negative result "no other site" is therefore scoped to
  named sites.
- "Rebasable" means: the site's operator could be stated as an instance of a §1 piece
  without changing what the site computes. "Possible" means it needs a derivation that is
  not on record. "No" means the site is about a different object, or is comparison-layer
  physics.

## 3. Lean

Paths below are relative to `folio/quantum-observable-universe/lean/` unless they start
with `../`.

### 3.1 Uses the reference (no action)

`OddDirac.lean`, `T2OddDirac.lean`, `CellDiracBridge.lean`, `CellDiracDuality.lean`,
`QDifferentialGeometry.lean`, `../dynamics-of-the-vacuum/categorical-dirac-operator(-exists).lean`,
`../quantum-observable-universes/categorical-dirac-operator-unique.lean`,
`QOU/Core/CategoricalLagrangianTwoTermBridge.lean:87` (`dirac_sq_three_term_expansion`),
`QOU/PreTranscription/T2DiracVaryingParameter.lean:45`, `T2BraidedPreFibre.lean:188`,
`QOU/LiftingDescent/ChenMultiplicativeIntegralBridge.lean:1614` (`substrateDirac`, a
concrete `CategoricalDiracOperator` on matrices), `QOU/Core/CategoricalHamiltonianLegendre.lean:325–336`,
`QOU/MassTheory/TwoTermMatterOwnSector.lean`, `WeightedTwoTermBridge.lean`.

### 3.2 The main question: is `DiracPowerExpansion` tied to the odd Dirac?

**No.** `QOU/Core/DiracPowerExpansion.lean` imports Mathlib only. Its operator is
`twoTerm a b X Y = a • X + b • Y` in an arbitrary ring `M`; the docstring says it is read
as `𝒟 = q⁻¹∇ + ℏ_q ι_ξ∇`, and no lemma connects `twoTerm` to `CategoricalDiracOperator`,
to `oddDirac`, or to the braiding twist. Its one importer is
`QOU/MassTheory/MTower/FilteredLocality.lean:76` (`dirac_eq_jet`).

The only proved link between the two-term operator and the odd Dirac is
`CategoricalDirac.reebTerm_eq_even_laplacian`
(`../dynamics-of-the-vacuum/categorical-dirac-operator-exists.lean:77`): `P` is the even
Laplacian of the odd pair `(∇, (A ◁ ι) ≫ μ)`. The `-exists` sibling imports the library
`QDifferentialGeometry.lean`, so the lemma is about the library structure, but it lives in
a content-block sibling, which no library file can import. (Corrected 2026-12-19: an
earlier version of this paragraph said the lemma was about the content-block copy.)

**What that reaches.** `QOU/MassTheory/FramingSpinOrbitDiracScale.lean` imports the
library copy through `CategoricalLagrangianTwoTermBridge` and reads the spin-orbit weights
`q⁻², q⁻¹(1−q⁻¹), (1−q⁻¹)²` (lines 75–87) off its square. Those weights feed the
spin-orbit scale rows (ACCURACY.md item A4 `ShellTerm`, and the "Framing Thomas–Dirac
spin–orbit magic closures" row). So the chain from those rows to the odd Dirac has one
unproved link: library `CategoricalDiracOperator` ↔ content `CategoricalDirac` ↔ odd pair.
The weights are polynomial identities in `q` and do not depend on that link; what does
depend on it is the claim that they are the odd/twisted Dirac's weights.

**Rebase: yes, mechanical.** Move `reebTerm_eq_even_laplacian` (or a copy) into an
importable library file next to `QDifferentialGeometry.lean`, and state
`DiracPowerExpansion.twoTerm` as the endomorphism image of that operator. No number
changes. Owner card needed (Lean change).

### 3.3 Own copies of an operator that §1 already defines (rebasable)

| site | what it defines | rebase |
|---|---|---|
| `QOU/Lichnerowicz/DolbeaultDiracSquare.lean:56` `dirac A A'` | odd pair on `V₀ × V₁` as a `LinearMap` | yes: it is `oddDirac` in `ModuleCat` |
| `QOU/QuantumGroup/PodlesSpinorDirac.lean:231` `dirac` | Dąbrowski–Sitarz odd pair (raise, lower) | yes, as an `oddDirac` instance |
| `QOU/MassTheory/LagrangianKZIdentification.lean:171` `dirac := reweight q⁻¹ (1−q⁻¹)` | the two weights only, on linear maps `T →ₗ F` (not a ring, no structure) | no: weights only, see §3.4; nothing to tie |
| `QOU/QuantumGroup/PodlesSpinorModule.lean:79` `corpusDirac` | `q⁻¹ D + c L` on spinors | possible: waits on the spinor lift (q-Levi-Civita) ruling of 2026-12-07 |
| `QOU/QuantumGroup/PodlesSpinorQReeb.lean:143` `qDirac` | `q⁻¹ dirac + b qchir` | possible, same wait |
| `QOU/QuantumGroup/Woronowicz3DKostantSpinor.lean:457, 604, 914, 986` | doubled corpus, Berger, q-Kostant, two-q-Levi-Civita 3D Dirac | possible, same wait |
| `QOU/Core/DiracHorizontalVerticalWeights.lean:66, 69` `coneDiracH`, `coneDiracJ` | cone extensions restricting to `𝒟_∇` | yes: state the restriction as a lemma |
| `MathlibExt/Electrical/KahlerDiracLattice.lean:49`, `KahlerDiracSpin.lean` | staggered Kähler–Dirac on a cubical lattice; its own docstring says equality with the odd Dirac is not shown | yes: it is `cell_dirac_bridge` on the cubical complex |

### 3.4 Weights only (use `q⁻¹`, `ℏ_q` as scalars; no operator)

`QOU/Nuclear/LinearSpectralMeasureReduction.lean:197` (`diracModeWeight`,
`diracSpectralMeasure`; this is ACCURACY item A2), `Nuclear/ColorTubeExtensiveChannelAndSpectralPairWeight.lean`,
`Nuclear/NeutronPressureUnit.lean:30`, `Nuclear/NeutronQInvTwo.lean:83`,
`Nuclear/GramSignature.lean:354`, `CompactQuantumMetrics/FiniteRieffelQuantumMetric.lean:300`,
`Core/ReebLengthTimeAndLightConeEntropy.lean:296`, `Core/HeckeDiracCovarianceObstructions.lean:176`,
`Core/KinematicInertiaDispersion.lean:330`, `StandardModel/HadronBondMassTowerAndDiracSquareBridges.lean:719`,
`BringsSurface/TorusTwistsAndBringRulings.lean:499`,
`Nuclear/FramingSpinOrbitShellAndYukawaMirrorCoulomb.lean:211` (`IsFramingThomasDiracRatio`).

These are honest as weights. Each says "Dirac" because the weight is read off `𝒟`; none
proves it. Rebase: possible, by deriving each weight from `CategoricalDiracOperator`
the way `FramingSpinOrbitDiracScale` does. Low priority.

### 3.5 Premise, not derivation

- `QOU/MassTheory/FramingSpinOrbitDiracScale.lean:285` class
  `RadialSpinOrbitReductionHypothesis`, field `h_so_dirac : spinOrbitCoupling = -(q - 1)`
  (line 292). The spin-orbit coefficient is assumed, not derived from `𝒟²` on a radial
  module. This is the premise behind the production shell term (§4.1). Open in beans
  `qou-nk50`, `qou-frso`; it also waits on the spinor-lift ruling.
- `../mass-theory/phi-q-wkb-greens-function.lean:22, 65` `diracLogDet : ℝ → ℝ` is an
  opaque placeholder for `−½ log det 𝒟_∇`. It is tied to nothing. Flag for the vacuity
  ledger.

### 3.6 A different Dirac (rebase: no)

Comparison-layer or external operators, correctly not categorical:
`Nuclear/CompositeBetaShapeAndBenchmarkUpgrade.lean:103` (radial Dirac in a uniform
sphere, Behrens–Bühring), `Nuclear/ReebTensorSpinOrbitReading.lean:17`,
`StandardModel/ExtensivitySpinOrbitClassAndDiracG2.lean:232` (Foldy–Wouthuysen),
`Nuclear/ReebBondSpinOrbitD3ProfileN43.lean:454` (Pauli–Dirac 2×2),
`StandardModel/ReebDomainWallGinspargWilsonChiralN66N32.lean:416` (Neuberger overlap
`1 + Γ H`) and its slab variant `slabOverlapDirac:99`,
`ComptonHelicityTrace.lean`, `CliffordTraces.lean` (basis-free Cl(1,3), owner ruling
2026-12-15), `OneOrderingSignBits.lean:157`, `Nuclear/SShellDiracCasimirShell.lean:20`
(Kostant cubic Dirac), `PreTranscription/MolecularHybridizationAndBlochB3Jet.lean:694`,
and PR 15975's `MathlibExt/Electrical/DiracConeAbsorbance.lean` (class `DiracConeKubo`,
no instance) and `HoneycombGapless.lean`, which the sibling is now rebasing on the
cellular Dirac.

The overlap operator is the one row here worth a second look: `1 + Γ H` is an odd-pair
construction in disguise, and the domain-wall reading could be stated through `oddDirac`.
Not proposed here.

### 3.7 Name only

"Dirac fermion" versus "Majorana" in channel counts and seesaw files
(`NeutrinoUnknotSweedlerMassLift.lean:269`, `NeutralVLineSearch.lean:103`,
`NeutralCurrentVertexRow34…:236`, `MajoranaCondensateScale`, `BringA4Seesaw*`) and many
single-mention docstrings. No operator.

## 4. Compute

### 4.1 Production

**`computations/nuclear_shell_term.py`.** The one production use. It solves a
finite-difference Schrödinger well and adds `c_ls · ħω · ⟨l·s⟩` with
`c_ls = −(q₀ − 1)` (line 68; applied lines 121–123). The coefficient is the premise
`h_so_dirac` of §3.5; the operator is the textbook `l·s`, not `𝒟²` on the well's module.
Scorecard row A4 `ShellTerm` (`scorecard_epistemic_status.py:659`) cites it.
**Rebase: possible**, by deriving `l·s` as the cross term of `𝒟²` on the radial module.
That derivation is open and waits on the spinor-lift ruling; it is the substantive item
in this audit.

### 4.2 Comparison layer (rebase: no)

The Dirac–Coulomb Fermi function `f_C` (Behrens–Bühring) in the scorecard rows
`tau_n_coulomb` (`scorecard_epistemic_status.py:474`), `t_half_3h_mirror` (`:493`) and
`alpha_form_b` (`:853, 857`). It is the relativistic electron in a nuclear Coulomb field,
a measured-physics comparison. Implementations:
`composite_beta_halflives_and_benchmark_qbeta_probe.py:308` `dirac_fermi_f0_pt`,
`fcc_gamow_teller_halflife_selection_probe.py:480`, `nuclear/triton_axial_mec_and_zerofit_h2o_lvap_probe.py:960`,
`nuclear/shared_alpha_octupole_and_gm_spin_qbeta_probe.py:1394`,
`weak_kms_passivity_couplings_and_tau_n_probe.py:300`, `neutron_phase_space_factor_probe.py`.
Staying classical is right: a categorical version would only be its transcription image.

The Clifford γ-matrix counts in the SM vertex probe
(`standard_model/ntable_hadron_tower_gravity_probe.py:~408`, which uses corpus weights on
textbook γ's) are the same kind: fine to stay classical, though the weights could cite
`CliffordTraces.lean`.

### 4.3 A different object with the same name

"q-Dirac curvature" `D_q²(λ) = [c_λ]_q²`, a content-based scalar per partition:
`crystal_lattice_geometry.py:128`, `atomic_chirality_residue.py`,
`h2s_chirality_residue_s3_holonomy.py`, `q_dirac_linking_weight_probe_50dps.py`,
`q_dirac_linking_weight_extended_50dps.py`, `q_dirac_h5_lift_and_refinements_50dps.py`,
`dirac_yekutieli_combinations_50dps.py`, `q_dirac_vs_empirical_dominant_lambda.py`.
**Rebase: possible.** Twists act on `V_λ` by a power of `q` set by the content, so this
scalar may be the braiding twist defect of §1 restricted to an isotypic block. Not shown.

### 4.4 Probes that use the corpus operator or its weights (no action)

`hecke_dirac_datum/*` (all route tests negative), `boost_covariance_substrate_dirac`,
`weitzenbock_orbit_term`, `inter_alpha_dirac_split/*`, `edge_energy_unit`,
`framing_spin_orbit_dirac_scale_probe.py`, `framing_spin_orbit_belt_scale_probe.py`,
`categorical_hamiltonian_legendre_recoil_probe.py:304`,
`color_tube_extensive_channel_binding_mass_probe.py:187`, `neutron_qinv2_9b/probe.py:86`,
`alpha_em_kappa_alexander_variable_probe`, `alpha_em_seifert_kappa_pairing_probe`,
`n43_half_derivation/half_candidates.py`, `shell_coulomb_attribution/dirac_point_probe.py:27`,
`shell_sign_test/tensor_arm.py`, `ka_b4_pauli_wigner_saturation_probe.py:237`.

One caveat: `spin_orbit_from_twist/dirac_edge_words_probe.py:118` builds a "letterwise
Dirac" `Dw = c^{len w} M` with the scalar `c = q⁻¹ + (1 − q⁻¹)Θ`. It uses the weights as a
scalar, not the operator; a probe of the twist reading should use `braidDirac`.

### 4.5 Textbook or geometric Dirac in probes (rebase: no)

Explicit γ-matrices: `ntable_wave3_n66_n32_reeb_domain_wall_gw_probe.py:114`,
`ntable_wave4b_a4star_slab_overlap_t35_probe.py:113`,
`breit_wheeler_qed_linear_polarization_probe.py:9`, `anomalous_moment_dgdh/dgdh_stage2_exact.py`,
`gen_compton_trace_lean.py`. Geometric: `molecular_lvap_h2s_and_bloch_b3_probe.py`
(Woronowicz 3D), `mixed_degree_dirac/dirac_s3_worked_example.py` (`D = 2σ·J + 3/2` on S³),
`dirac_induced_characters` (Kostant cubic), `bring_flat_twisted_dirac/*` (Dolbeault–Dirac
on Bring twisted by flat bundles, the transcription image; consistent with the 2026-12-07
ruling). Relativistic nuclear reductions: `nuclear/ntable_wave4_n43_d3_yukawa_dirac_spinorbit_probe.py:117`,
`nuclear/ntable_wave4c_reeb_bond_d3_profile_n43_probe.py:480`, `n43_lorentz_channel`,
`thomas_half_dirac`, `dirac_ls_reduction_factor`, `two_field_dirac_ls`,
`hlike_ie_ladder_probe.py`, `confinement_layer_mulliken_stoichiometry_probe.py:752`.

### 4.6 Name only

Thomas–Fermi–Dirac exchange, "Thomas–Dirac" scale names, Dirac pairing, Dirac moments,
Dirac vs Majorana neutrinos, a `tools/pyhecke/sdp.py:455` comment, the Quillen chiral
Dirac determinant. No operator.

## 5. Summary

| class | Lean | compute | rebase |
|---|---|---|---|
| uses the reference | 15 files | ~16 probes | none needed |
| own copy of a §1 operator | 8 sites | — | yes (4), waits on spinor lift (4) |
| unproved link to the odd Dirac | `DiracPowerExpansion`, library `CategoricalDiracOperator` | — | yes, mechanical |
| weights only | 12 files | — | possible, low priority |
| premise / placeholder | `h_so_dirac`, `diracLogDet` | `nuclear_shell_term.py` (production) | possible, open derivation |
| same name, other object | — | q-Dirac curvature (8 files) | possible, not shown |
| comparison / textbook / geometric | 11 files | f_C rows, γ-matrix probes, geometric probes | no |

Only one production path uses something other than the categorical operator: the
shell term's `l·s` with an assumed coefficient. Everything else that reaches a scorecard
row is either comparison-layer physics (correctly classical) or a weight that depends on
the one unproved Lean link in §3.2.

## 6. Owner decisions

**Ruled 2026-12-19:** the owner chose "D1 + D2: also restate copies" on the card, then
wrote "All" (read as D1–D4). Recorded in `docs/coordination/owner-rulings.md`.

- **D1 done.** `QOU/Core/CategoricalDiracOddPair.lean` (importable, sorry-free) holds
  `CategoricalDirac.reebTerm_eq_even_laplacian` (moved from the `-exists` sibling, which
  now imports it), `CategoricalDiracOperatorWithContraction.reeb_eq_even_laplacian`,
  `CategoricalDiracOperator.dirac_eq_twoTerm` and `CategoricalDiracOperator.dirac_sq`.
  So the spin-orbit weights of §3.2 are now proved to be the square of the operator whose
  Reeb part is the even Laplacian of the odd pair.
- **D2 done for the mechanical rows.** `QOU/Core/DiracOperatorBridges.lean`
  (sorry-free): a generic lemma `eq_oddDirac_of_offDiagonal` (an off-diagonal
  endomorphism of a biproduct is `oddDirac`); Dolbeault `dirac A A'` is `oddDirac` on the
  product bicone in `ModuleCat`, with `grading = id × (−id)`; Podleś `dirac` and
  chirality are the same instance, and `corpusDirac` is `twoTerm`; the cone extensions
  `coneDiracH`, `coneDiracJ` at zero extension are `CategoricalDiracOperator.dirac`; the
  Kähler lattice `kd` is `oddDirac` for the even/odd form-degree bicone and anticommutes
  with the grade. Not covered: Woronowicz 3D and the spinor Reeb lift (wait on the
  spinor-lift ruling), and `LagrangianKZ.dirac` (weights only).
- **D4 done (probe).** Preregistered in
  `computations/probes/PREREGISTRATION_q_dirac_curvature_twist_defect.md` before the first run;
  `computations/probes/q_dirac_curvature_twist_defect_probe.py`, exact arithmetic, all three
  hypotheses pass. The full twist `Δ²` (the twist defect of `V^{⊗n}`) acts on the λ block of
  `H_n(q)` by `t_λ = q^{2c_λ}` (n ≤ 5, q = 2 and 3/2; kernel dimensions `Σ (f^μ)²`), so
  `[c_λ]_q² = (t_λ + t_λ⁻¹ − 2)/(q − q⁻¹)²`. **The compute scalar is a function of the twist
  defect, not the twist defect itself.** It vanishes exactly on the blocks where the defect is the
  identity, which matches `braidDirac_sq_eq_id_iff` (transparent pairs). The block scalar is the
  classical Jucys–Murphy result (Dipper–James; Ram 1997); what is new here is only the stated
  relation to the compute scalar. No compute row changes.
- **D3 not started: blocked.** Deriving `l·s` as the `𝒟²` cross term needs the spinor lift of
  `ι_ξ` (multiplier `m` in `C = −(q−1)m`, register N43(a)). Under the 2026-12-07 ruling, the
  lift is derived from a q-Levi-Civita spin connection. That construction is still open (item 3
  of `docs/audits/2026-12-07-spinor-module-categorical-dirac.md` §9, the q-Clifford action on
  `SU_q(2)` spinors), and the 2026-12-18 ruling found that no bicovariant torsion-free
  connection with `∇g = 0` exists. `dirac_sq` (D1) gives the cross-term weight
  `q⁻¹(1−q⁻¹)`, whose ratio to the kinetic weight is `q − 1`. That is the premise's number,
  but the operator identity `{∇, ι_ξ∇} ∝ l·s` on the radial module is not shown.
- **D3 update, same day (owner card "Build the q-Clifford spin lift first").** PR 16062
  (`docs/audits/2026-12-19-q-clifford-spin-lift-hs-levi-civita.md`) builds the lift on the
  ruled 4D calculus. With Heckenberger's q-Clifford algebra, the Heckenberger–Schmüdgen
  Levi-Civita connection has exactly one Clifford-compatible spinor connection, the inner
  one. That fixes `m = 1`, the orbital value, so N43(a) is derived (conditional on PR 16062)
  and agrees with production. A Clifford algebra built from `σ_∇` is still open. Consequence
  for D3: the spin lift cannot supply a factor ½, so it is not the source of the ½ from
  PR 12145. What D3 still lacks is not the multiplier: it is the radial realisation of the
  Reeb term `ι_ξ∇` as the Dirac-oscillator coupling with the well's length scale, which
  register N43(b)/(c) records as named choices
  (`computations/probes/two_field_dirac_ls/PREREGISTRATION.md`). D3 is therefore reduced to
  those choices and is not closed.

Original options:

- **D0.** Which reading of "twisted" (§1): braiding twist defect (this audit), or twisted
  spectral triple on spinors.
- **D1.** Move `reebTerm_eq_even_laplacian` into the library and tie
  `DiracPowerExpansion.twoTerm` to it (§3.2). Lean only, no number moves. Recommended
  first.
- **D2.** Restate the four mechanical copies in §3.3 as instances of `oddDirac` /
  `CategoricalDiracOperator` / `cell_dirac_bridge`. Lean only.
- **D3.** Attempt the shell-term derivation (`l·s` as the `𝒟²` cross term, §4.1). Waits
  on the spinor-lift ruling; would change a production row.
- **D4.** Test whether the q-Dirac curvature `[c_λ]_q²` is the twist defect on a block
  (§4.3). Probe only.

Default if unanswered: nothing changes.

## 7. Literature

Odd Dirac and Hodge square: Connes 1994 (`connes1994`). Dirac–Coulomb `f_C`:
Behrens–Bühring. Spinor Dirac on the Podleś sphere: Dąbrowski–Sitarz. Overlap operator:
Neuberger 1998. These are cited at the sites; this audit adds no new source.
