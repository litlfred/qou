import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:chern-simons-exists",
  title: "The Chern–Simons invariant of a hyperbolic manifold of finite volume exists",
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.exists_isChernSimons", validation: "not_checked" },
  proofs: ["prf:chern-simons-exists"],
  uses: ["meqou-geometry-and-mass:thm:hyperbolic-chern-simons-exists", "def:special-singular-frame-field"],
  cites: ["culler1986"],
  tags: ["hyperbolic-volume", "chern-simons", "frame-field", "cusp"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Proved in Lean with no hypothesis left (bean qou-ffex). Discreteness is the hypothesis that $1$ is isolated in $\\Gamma$. The manifolds of the theorem on the Rogers dilogarithm: `Surgery.exists_isChernSimons`. The figure-eight knot: `figureEight_exists_chernSimons`. The lift from $\\mathrm{PSL}(2, \\mathbb{C})$ is a citation and is not used in the proof." },
  ],
});
