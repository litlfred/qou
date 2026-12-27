import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:complex-volume-cusped",
  title: "The complex volume of every hyperbolic manifold with cusps is a value of the Rogers dilogarithm",
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.exists_rogers_eq_complexVolume", validation: "not_checked" },
  proofs: ["prf:complex-volume-cusped"],
  uses: ["thm:complex-volume-rogers", "thm:chern-simons-exists"],
  cites: ["neumann2004"],
  tags: ["hyperbolic-volume", "ideal-tetrahedron", "chern-simons", "bloch-group", "cusp"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Proved in Lean with no hypothesis left (bean qou-cvng). In Lean the group acts freely with a fundamental domain of finite volume, and no compact set meets every orbit. The case of a compact manifold is not covered." },
  ],
});
