import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vortex-lines-move-with-the-fluid",
  title: "Vortex lines move with an ideal fluid",
  lean: {
    ref: "qou:QOU.FluidDynamics.FrozenVortex.vortexLine_flow",
  },
  cites: ["helmholtz1858"],
  tags: ["fluid-dynamics", "vortex", "conservation"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Issue #20717, bean qou-vrtx. Modules under QOU.Transcendental.FluidDynamics.FrozenVortex and QOU.FluidDynamics.FrozenVorticityAlgebra. Item 1: vorticity_flow. Item 2: vortexLine_flow. Item 3: flow_injective (every finite-dimensional space), particles_distinct; the derivative is invertible by mass_flow, applied to the three coordinate vectors. Last statement: vform_flow, with hasDerivAt_space for the exchange of derivatives. Algebra over a commutative ring: form_eq, triple_deriv, triple_smul. The existence of the flow for all times in the interval is a hypothesis. Item 4 is argued on the proof page from items 2 and 3, by cutting off the velocity field; the ambient isotopy itself is not formalised. Sorry-free." },
  ],
});
