import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:shared-cluster-octupole-alpha-and-spin-projected-beta",
  lean: {
    ref: "qou:QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBeta.shared_cluster_octupole_alpha_and_spin_projected_beta_package",
    validation: "leanok",
  },
  title:
    "Pre-Archimedean shared-$(A - 4)$ discrete $\\alpha$-peel core cancellation, equilibrium virial deformation stabilization, lower-branch $2 \\times 2$ parity-projected octupole fixed points, cleared $P_4$ hexadecapole identities, and Land\\'e--Nordheim spin-projected Gallagher--Moszkowski $Q_{\\beta^-}$ narrowing",
  uses: [
    "thm:isobaric-perturbation-wigner-and-atomic-rearrangement",
    "thm:radial-star-self-consistent-qalpha-and-prolate-wkb",
  ],
  cites: [
    "bohr-wheeler1939",
    "mayer1949",
    "nilsson1955",
    "bohr-mottelson-pines1958",
    "gallagher-moszkowski1958",
    "moller1995",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/shared_alpha_octupole_and_gm_spin_qbeta_probe.py",
    witness:
      "computations/nuclear/shared-alpha-octupole-and-gm-spin-qbeta.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:shared-cluster-octupole-alpha-and-spin-projected-beta"],
  tags: [
    "alpha-decay",
    "beta-decay",
    "octupole-deformation",
    "hexadecapole",
    "gallagher-moszkowski",
    "nilsson-model",
    "pairing",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved at Stage T2 over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ`, `0` `Float`, `0` division `/`) in `QOU/Nuclear/SharedClusterOctupoleAlphaAndSpinProjectedBeta.lean` (`alpha_cluster_core_mass_split`, `shared_a_minus_four_core_cancellation`, `alpha_peel_isospin_and_coulomb_identities`, `alpha_peel_symmetry_cleared_step_pos`, `virial_multipole_equilibrium_stabilization`, `octupole_parity_doublet_secular_from_trace_det`, `octupole_lower_branch_stabilization`, `octupole_rising_slope_lowers_qalpha`, `legendreP4Cleared8_identities`, `lande_clebsch_gordan_and_nordheim_dichotomy`, `gm_spin_attenuation_narrows_ee_oo_asymmetry`, and `shared_cluster_octupole_alpha_and_spin_projected_beta_package`). Certified at 85 dps (`0` float64, `0` fitted parameters, `selected = none`) in `computations/nuclear/shared-alpha-octupole-and-gm-spin-qbeta.witness.json` for bean `qou-w8a1`.",
    },
  ],
});
