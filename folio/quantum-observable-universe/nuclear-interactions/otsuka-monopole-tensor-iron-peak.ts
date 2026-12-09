import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:otsuka-monopole-tensor-iron-peak",
  lean: {
    ref: "qou:QOU.Nuclear.OtsukaMonopoleTensor.otsuka_monopole_tensor_iron_peak_package",
    validation: "leanok",
  },
  title:
    "Pre-fibre Otsuka monopole tensor spin-saturation cancellation, $2 \\times 2$ doublet matrix factorisation, and cleared Wigner $T = 0$ quasideuteron pair decomposition across $A = 17\\dots 56$",
  uses: [
    "conj:wigner-su4-from-spin-isospin",
    "prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb",
    "prop:jucys-murphy-four-row-wigner-cusp",
  ],
  cites: [
    "otsuka2005",
    "teichmann-wigner1952",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/otsuka_monopole_tensor_pf_probe.py",
    witness: "computations/nuclear/otsuka-monopole-tensor-pf.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:otsuka-monopole-tensor-iron-peak"],
  tags: [
    "otsuka-tensor-force",
    "monopole-shift",
    "spin-saturation",
    "iron-peak",
    "pf-shell",
    "quasideuteron-pairing",
    "wigner-casimir",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked at Stage T2 over arbitrary commutative rings and strict ordered commutative rings (0 sorry, 0 custom axioms, 0 Matrix, 0 ModuleCat, 0 [Field], 0 field_simp, 0 classical, 0 R/C imports, outside boundary: 0) in QOU/Nuclear/OtsukaMonopoleTensor.lean: otsukaSpinPol_empty_zero, otsukaSpinPol_spin_saturated_zero, otsukaSpinPol_jj_closed_peak, otsukaSpinPol_s_wave_zero, otsukaSpinPol_particle_hole_antisymm, otsuka_degeneracy_weighted_sum_zero, otsuka_zero_sum_doublet_factors_through_spinPol, otsuka_interaction_vanishes_on_LS_closed_partner, otsuka_two_shell_monopole_matrix_identity, otsuka_spin_flip_minus_monopole_square, wigner_quasideuteron_T0_T1_pair_decomposition, quasideuteron_maximal_at_N_eq_Z, cumulativeOtsukaSpinPol_closed_LS_and_iron_peak, and bundled package otsuka_monopole_tensor_iron_peak_package. Certified at 85 decimal places (q0Anchor = 'proton', 0 float64) in computations/nuclear/otsuka-monopole-tensor-pf.witness.json for bean qou-w5n3.",
    },
  ],
});
