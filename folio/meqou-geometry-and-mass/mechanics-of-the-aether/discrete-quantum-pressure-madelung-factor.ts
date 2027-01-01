import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:discrete-quantum-pressure",
  label: "rem:discrete-quantum-pressure-madelung-factor",
  title: "The bulk pressure $-q\\,\\hbar_q^2$ as the Madelung factor $\\hbar^2$",
  uses: ["prop:discrete-quantum-pressure", "rem:madelung-fluid", "prop:tower-quantum-pressure"],
  cites: ["madelung1927", "bohm1952"],
  tags: ["madelung", "quantum-pressure", "classical-formula", "fluid-dynamics"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [the intra-level force](#prop:tower-quantum-pressure)" },
    {
      kind: "note",
      date: "2026-12-04",
      body:
        "Owner-approved remark (2026-12-04, thread on issue #11300). Lean: " +
        "`QOU.FluidDynamics.QuantumPressureStability.two_sub_qtwo_eq_neg_q_hbar_sq`, " +
        "`bulk_force_eq_zero`, `boundary_force_eq_one`, `qp_smul_weights` (generic field). " +
        "Stability audit: `docs/audits/2026-12-04-quantum-pressure-stability.md`.",
    },
  ],
});
