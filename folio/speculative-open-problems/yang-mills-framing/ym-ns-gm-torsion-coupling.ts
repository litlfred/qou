import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ym-ns-gm-torsion-coupling",
  title: "Shared $\\mathbb{G}_m$-torsion and quantum-pressure coupling between Rung 3a gauge gaps and Rung 3b $q$-hydrodynamics",
  lean: {
    ref: "qou:QOU.MassTheory.MassGapGm",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Wires QOU.MassTheory.MassGapGm (§5 shared G_m-torsion locus coupling the local quantum-pressure crossing gap Delta_{q(x)} and the q-Navier-Stokes spectral cutoff J_max(q(x)) / kinematic viscosity nu_q = (q - 1)/(2q)).",
    },
  ],
  uses: [
    "rem:ym-quantum-pressure-and-bogomolny",
    "quantum-observable-universe:prop:discrete-quantum-pressure",
    "quantum-observable-universe:def:qns-unit-layers",
    "quantum-observable-universe:rem:aether-gm-torsion",
  ],
  tags: ["yang-mills", "navier-stokes", "gm-torsion", "quantum-pressure", "rung-3a", "rung-3b"],
});
