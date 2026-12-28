import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vortex-lines-move-with-the-fluid",
  title: "Vortex lines move with an ideal fluid",
  lean: {
    ref: "qou:QOU.FluidDynamics.FrozenVortex.vortex_lines_move",
  },
  cites: ["helmholtz1858"],
  tags: ["fluid-dynamics", "vortex", "conservation"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.FrozenVortex.vortex_lines_move. Axioms propext, Classical.choice, Quot.sound at most. Issue #21150." },
    { kind: "status", date: "2026-12-27", body: "Issue #20717, bean qou-vrtx. Modules under QOU.Transcendental.FluidDynamics.FrozenVortex and QOU.FluidDynamics.FrozenVorticityAlgebra. Item 1: vorticity_flow. Item 2: vortexLine_flow. Item 3: link_isotopy, from ambient_isotopy, bounded_flow, solution_exists and solution_unique, in every dimension. Item 4: particles_distinct, in every dimension; the derivative is invertible by mass_flow, applied to the three coordinate vectors. Last statement: vform_flow, with hasDerivAt_space for the exchange of derivatives. Algebra over a commutative ring: form_eq, triple_deriv, triple_smul. The existence of the flow for all times in the interval is a hypothesis. Sorry-free." },
  ],
});
