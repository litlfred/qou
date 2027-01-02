import { proof } from "../../schema/builders";

export default proof({
  label: "prf:little-q-legendre-norm-recurrence",
  of: "prop:little-q-legendre-norm-recurrence",
  title: "Proof: Haar norms, recurrence and raising coupling of the little q-Legendre modes",
  uses: ["prop:little-q-legendre-norm-recurrence", "prop:weight-block-ladder-q-laplacian"],
  lean: { ref: "qou:QOU.FluidDynamics.QLegendreRecurrence.little_q_legendre_norm_recurrence" },
});
