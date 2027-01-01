import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:neumann-exact-constant",
  title: "Exact vertex-order and sign-system constant modulo $\\pi^2$ in Neumann's complex-volume formula",
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.complexVolume_eq_rogers_exact" },
  uses: ["thm:hyperbolic-complex-volume-rogers"],
  cites: ["neumann2004"],
  tags: ["hyperbolic-volume", "ideal-tetrahedron", "chern-simons", "bloch-group"],
});
