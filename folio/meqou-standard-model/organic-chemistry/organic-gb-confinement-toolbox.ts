import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:organic-gb-confinement-toolbox",
  lean: {
    ref: "qou:QOU.Molecular.OrganicConfinementAndToolbox.organic_confinement_and_toolbox_package",
    validation: "leanok",
  },
  title:
    "Four-strand Catalan Temperley--Lieb valence algebra, Gr\\\"obner--Shirshov inductive attenuation, edge-gauche alkane branching and chair zero-strain geometry, H\\\"uckel $4m+2$ versus $4m$ cyclic parity dichotomy, and Woodward--Hoffmann cycloaddition parity",
  uses: [
    "def:molecular-hopf-chain",
    "def:molecular-hopf-ring",
    "rem:carbon-valence",
    "rem:organic-chain-taxonomy",
  ],
  cites: [
    "temperley-lieb1971",
    "goodman-delaharpe-jones1989",
    "pauling1932",
    "baeyer1885",
    "sachse1890",
    "huckel1931",
    "woodward-hoffmann1969",
    "fukui1952",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/chemistry/organic_toolbox_95dps.py",
    witness: "computations/chemistry/organic-toolbox-95dps.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:organic-gb-confinement-toolbox"],
  tags: [
    "organic",
    "temperley-lieb",
    "groebner-shirshov",
    "alkane",
    "aromatic",
    "huckel",
    "woodward-hoffmann",
    "bond-order",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved at Stage T2 over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ`/`ℚ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `LinearMap`, `set_option autoImplicit false`) in `QOU/Molecular/OrganicConfinementAndToolbox.lean`: `linkState4_catalan14_bijection_and_closure`, `tl4_temperley_lieb_relations`, `cleared_jones_wenzl_f2_idem`, `cleared_jones_wenzl_f3_idem`, `carbon_hybridization_partition`, `bond_multiplicity_energy_concavity`, `lee_tl_gs_absorption_confluence`, `markov_alkyl_subtree_folding`, `jet_inductive_attenuation_bound`, `pre_archimedean_isodesmic_core_cancellation`, `alkane_methylene_asymptotic_linearity`, `alkane_branching_geminal_stabilization`, `cycloalkane_baeyer_puckering_relief`, `polyene_peierls_gap_pos_of_q_gt_one`, `huckel_4m_plus_2_vs_4m_cyclic_parity`, `carbonyl_polarization_and_n_pi_star`, `amide_peptide_planarity_barrier`, `woodward_hoffmann_cycloaddition_parity`, `OrganicConfinementToolboxClass`, and `organic_confinement_and_toolbox_package`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` chemical fit parameters, `selected = 'none'`) in `computations/chemistry/organic-toolbox-95dps.witness.json` (`OC-1..OC-6`).",
    },
  ],
});
