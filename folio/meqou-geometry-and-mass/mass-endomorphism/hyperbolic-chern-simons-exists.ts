import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hyperbolic-chern-simons-exists",
  title: "Existence and uniqueness modulo $\\pi^2$ of the Chern--Simons invariant for finite-volume hyperbolic 3-manifolds",
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.exists_isChernSimons" },
  uses: [],
  cites: ["culler1986"],
  tags: ["hyperbolic-volume", "chern-simons", "frame-field", "cusp"],
});
