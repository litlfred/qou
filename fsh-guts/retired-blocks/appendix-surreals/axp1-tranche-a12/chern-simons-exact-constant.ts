import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chern-simons-exact-constant",
  title: "The constant in Neumann's formula for a triangulation with ordered vertices",
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.complexVolume_eq_rogers_exact", validation: "not_checked" },
  proofs: ["prf:chern-simons-exact-constant"],
  uses: ["meqou-geometry-and-mass:prop:neumann-exact-constant", "thm:complex-volume-rogers"],
  cites: ["neumann2004"],
  tags: ["hyperbolic-volume", "ideal-tetrahedron", "chern-simons", "bloch-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Proved in Lean with no hypothesis left (bean qou-f8cs). The order is `VertexOrder`, the number $c$ is the sum of `orderNumber`, a system of signs is `Signs`, and the number $e$ is `Signs.number`." },
  ],
});
