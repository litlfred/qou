import { proof } from "../../schema/builders";

export default proof({
  label: "prf:inner-gamma-w-radiative-box-beta-shift",
  of: "prop:inner-gamma-w-radiative-box-beta-shift",
  title:
    "Proof of pre-fibre radiative-dressed beta-decay factorization, Kinoshita--Lee--Nauenberg outer double-logarithm cancellation, $\\mathrm{SU}(6)$ constituent Born axial dressing positivity, and opposite-sign atomic electron-binding boundary shifts",
  uses: [
    "prop:inner-gamma-w-radiative-box-beta-shift",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "prop:fcc-gamow-teller-selection",
    "prop:borromean-diquark-quadrupole-split",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift.inner_radiative_box_and_atomic_beta_shift_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Proved item-by-item at Stage T2 over `[CommRing R]` and `[IsStrictOrderedRing R]` (`0` `sorry`, `0` `Matrix`, `0` `[Module]`, `0` `[Field]`, standard axioms only) in `QOU/Nuclear/InnerRadiativeBoxAndAtomicBetaShift.lean`: Item 1 via `axialDressedFactor_sub_vector`, `cleared_neutron_superallowed_rate_ratio`, `superallowed_ft_lt_tree_of_pos_inner`, `neutronRadKernel_lt_of_pos_inner`, and `neutronRadKernel_lt_of_pos_axial`; Item 2 via `innerBox_axialCoeff_of_determinant`, `sirlin1967_kln_double_log_cancels`, and `sirlin1967_relativistic_outer_moments_exact`; Item 3 via `constituent_sachs_magnetic_moments_exact`, `axialMinusVectorBornSym3Cleared_eq_pos_poly`, and `axialMinusVectorBornSym3Cleared_pos`; Item 4 via `atomic_beta_opposite_sign_shifts`, `betaPlus_atomic_shift_lowers_endpoint_and_sargent5`, and `thomasFermi_z7_strict_mono_and_convex`.",
    },
  ],
});
