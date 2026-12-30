import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:inner-gamma-w-radiative-box-beta-shift",
  lean: {
    ref: "qou:QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift.inner_radiative_box_and_atomic_beta_shift_package",
    validation: "leanok",
  },
  title:
    "Pre-fibre radiative-dressed beta-decay factorization, Kinoshita--Lee--Nauenberg outer double-logarithm cancellation, $\\mathrm{SU}(6)$ constituent Born axial dressing positivity, and opposite-sign atomic electron-binding boundary shifts",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "prop:fcc-gamow-teller-selection",
    "prop:borromean-diquark-quadrupole-split",
  ],
  cites: [
    "sirlin1967",
    "sirlin1978",
    "marciano-sirlin2006",
    "wilkinson1982",
    "cirigliano-et-al2022",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/inner_gamma_w_radiative_box_beta_probe.py",
    witness:
      "computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:inner-gamma-w-radiative-box-beta-shift"],
  tags: [
    "beta-decay",
    "radiative-corrections",
    "electroweak",
    "neutron-lifetime",
    "superallowed-fermi",
    "atomic-binding",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Proved at Stage T2 over `[CommRing R]` and `[IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `[Module]`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`, `outside boundary: 0`) in `QOU/Nuclear/InnerRadiativeBoxAndAtomicBetaShift.lean` (`axialDressedFactor_sub_vector`, `cleared_neutron_superallowed_rate_ratio`, `cleared_rate_ratio_indep_cabibbo_and_inner`, `superallowed_ft_lt_tree_of_pos_inner`, `neutronRadKernel_lt_of_pos_inner`, `neutronRadKernel_lt_of_pos_axial`, `cleared_lifetime_strict_decrease`, `innerBox_axialCoeff_of_determinant`, `uv_ir_nucleon_mass_log_cancels`, `sirlin1967_kln_double_log_cancels`, `sirlin1967_relativistic_outer_moments_exact`, `constituent_sachs_magnetic_moments_exact`, `axialMinusVectorBornSym3Cleared_eq_pos_poly`, `axialMinusVectorBornSym3Cleared_pos`, `atomic_beta_opposite_sign_shifts`, `betaPlus_atomic_shift_lowers_endpoint_and_sargent5`, `thomasFermi_z7_strict_mono_and_convex`, `plancherel_mz_sub_mw_and_innerBracket_scale`, and bundled package `inner_radiative_box_and_atomic_beta_shift_package`). Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64) in `computations/probes/inner-gamma-w-radiative-box-beta-probe.witness.json` for bean `qou-ac1r`.",
    },
  ],
});
