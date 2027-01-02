import { remark } from "../../schema/builders";

export default remark({
  label: "rem:unimodular-td-cometric-viscosity-reconciliation",
  interprets: "thm:equatorial-polar-kinetic-and-simplicial-hodge",
  title:
    "Unimodular Reeb volume normalization, $T_d$ tetrahedral cometric isotropy, and root-free quantum-stress base change",
  uses: [
    "meqou-geometry-and-mass:thm:spacetime-aw3-unimodular-td-pachner",
    "thm:equatorial-polar-kinetic-and-simplicial-hodge",
    "meqou-geometry-and-mass:rem:q-metric-contact-deformation",
  ],
  cites: [
    "madelung1927",
    "podles1987",
    "cardona2021",
  ],
  tags: [
    "fluid-dynamics",
    "reeb-metric",
    "kinematic-viscosity",
    "tetrahedral-homogenization",
    "quantum-pressure",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-09",
      body:
        "Closes `open:uniaxial-viscosity-reconciliation` (`RT-07`, `qou-w4s4`), backed by `QOU/Spacetime/OpenInterfaceClosures.lean` (`td_unimodular_cometric_cancels_linear_drift`, `td_unimodular_vs_raw_linear_drift_contrast`, `polynomial_quantum_stress_separation`) and 85-dps witness `computations/spacetime/pachner-2-3-regge-cocycle.witness.json`. Reconciles the 3D uniaxial Reeb cometric `diag(1, 1, q^2)` with the scalar equatorial polar diffusivity `nu_{q_0}/nu_1 = 1.00453674` via unimodular Reeb volume rescaling `diag(q^{-2/3}, q^{-2/3}, q^{4/3})` (`1.00495685`, `0.0418%`; bar-dual metric `1.00473219`, `0.0195%`; bar-symmetrized `1.00484452`, `0.0306%`), eliminating the `+7.25%` unnormalized `O(h)` linear-drift artifact.",
    },
  ],
  computation: {
    engine: "mpmath",
    script: "computations/spacetime/pachner_2_3_regge_cocycle_probe.py",
    witness: "computations/spacetime/pachner-2-3-regge-cocycle.witness.json",
    status: "experimental",
  },
});
