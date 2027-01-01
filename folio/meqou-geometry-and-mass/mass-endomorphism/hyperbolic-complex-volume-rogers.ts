import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hyperbolic-complex-volume-rogers",
  renamedFrom: ["thm:complex-volume-rogers"],
  title: "Neumann's formula expressing hyperbolic complex volume via the Rogers dilogarithm",
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.complexVolume_eq_rogers", validation: "not_checked" },
  proofs: ["prf:hyperbolic-complex-volume-rogers"],
  uses: ["thm:hyperbolic-chern-simons-exists"],
  cites: ["neumann2004", "neumann-cspaper"],
  tags: ["hyperbolic-volume", "ideal-tetrahedron", "chern-simons", "bloch-group"],
});
