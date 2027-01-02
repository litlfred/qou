import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skew-symmetrised-advection",
  of: "prop:skew-symmetrised-advection",
  title: "Proof: The skew-symmetrised advection conserves energy and isolates the defect",
  uses: ["prop:skew-symmetrised-advection"],
  lean: { ref: "qou:QOU.FluidDynamics.SkewAdvection.skew_symmetrised_advection" },
});
