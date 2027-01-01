import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:finite-volume-rogers-complex-volume",
  renamedFrom: ["thm:complex-volume-finite-volume"],
  title: "Rogers-dilogarithm representation of complex volume for every finite-volume hyperbolic 3-manifold",
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.exists_rogers_eq_complexVolume", validation: "not_checked" },
  proofs: ["prf:finite-volume-rogers-complex-volume"],
  uses: ["thm:hyperbolic-complex-volume-rogers", "thm:hyperbolic-chern-simons-exists"],
  cites: ["neumann2004"],
  tags: ["hyperbolic-volume", "ideal-tetrahedron", "chern-simons", "bloch-group"],
});
