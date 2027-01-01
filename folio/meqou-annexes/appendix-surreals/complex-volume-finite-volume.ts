import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:complex-volume-finite-volume",
  title: "The complex volume of every hyperbolic manifold of finite volume is a value of the Rogers dilogarithm",
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.exists_rogers_eq_complexVolume", validation: "not_checked" },
  proofs: ["prf:complex-volume-finite-volume"],
  uses: ["meqou-geometry-and-mass:thm:finite-volume-rogers-complex-volume", "thm:complex-volume-rogers", "thm:chern-simons-exists"],
  cites: ["neumann2004"],
  tags: ["hyperbolic-volume", "ideal-tetrahedron", "chern-simons", "bloch-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Proved in Lean with no hypothesis left (beans qou-cvng and qou-cvcl). In Lean the group acts freely with a fundamental domain of finite volume." },
  ],
});
