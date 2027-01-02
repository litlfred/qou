import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:isobaric-perturbation-wigner-and-atomic-rearrangement",
  lean: {
    ref: "qou:QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement.isobaric_perturbation_wigner_and_atomic_rearrangement_package",
    validation: "leanok",
  },
  title:
    "Pre-Archimedean shared-$A$ isobaric core cancellation, Wigner $\\mathrm{SU}(4)$ supermultiplet $\\alpha$-invariance and $\\beta^-$ linear kink, Racah--Lipkin--Nogami deformed gap bounds, and neutral-atom Thomas--Fermi--Scott $Q_{\\beta^-}$ boundary lift",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:categorical-lagrangian",
    "meqou-foundations:def:aether-parameter",
    "prop:framing-spin-orbit-belt-scale",
    "prop:demand-stability",
    "thm:nilsson-deformed-shell-and-oddodd-pairing",
  ],
  cites: [
    "wigner1937",
    "nilsson1955",
    "strutinsky1967",
    "bohr-mottelson-pines1958",
    "racah1943",
    "scott1952",
    "moller1995",
    "thomas1927-tf",
    "lipkin1960", "nogami1964"
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/isobaric_qbeta_wigner_tfs_probe.py",
    witness: "computations/nuclear/isobaric-qbeta-wigner-tfs.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:isobaric-perturbation-wigner-and-atomic-rearrangement"],
  tags: [
    "beta-decay",
    "alpha-decay",
    "wigner-su4",
    "nilsson-model",
    "pairing",
    "thomas-fermi",
    "isobaric-perturbation",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved at Stage T2 over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ`, `0` `Float`, `0` division `/`) in `QOU/Nuclear/IsobaricPerturbationWignerAndAtomicRearrangement.lean` (`isobaric_mass_number_preserved`, `isobaric_shared_core_cancellation`, `hellmann_feynman_midpoint_quadratic_relaxation`, `wignerSU4Casimir_decomp_and_alpha_invariance`, `wignerSU4Casimir_isobaric_beta_step`, `wignerSU4Casimir_step_strictly_exceeds_parabola`, `racah_lipkin_nogami_three_point_gap_eq`, `lipkinNogamiDeformedCleared2_bounds`, `neutral_atomic_qbeta_boundary_eq`, `cube_root_atomic_charge_bounds`, `tfs_atomic_rearrangement_pos_and_lifts_qbeta`, and `isobaric_perturbation_wigner_and_atomic_rearrangement_package`). Certified at 85 dps (`0` float64, `0` fitted parameters, `selected = none`) across `1,009` composite AME2020 `Q_{beta^-}` transitions, `2,542` bindings, and `1,051` `Q_alpha` emitters in `computations/nuclear/isobaric-qbeta-wigner-tfs.witness.json` for bean `qou-w7a5`.",
    },
  ],
});
