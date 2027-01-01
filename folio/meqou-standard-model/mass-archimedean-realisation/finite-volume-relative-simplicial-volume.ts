import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:finite-volume-relative-simplicial-volume",
  title: "Hyperbolic 3-manifolds of finite volume that are not compact: cusps, and the relative simplicial volume (Gromov, Thurston)",
  lean: {
    ref: "qou:QOU.HyperbolicVolume.exists_relative_simplicialVolume_of_finite",
  },
  uses: ["meqou-geometry-and-mass:thm:cusped-ideal-simplicial-norm", "meqou-geometry-and-mass:prop:straight-volume-fundamental-cycle"],
  proofs: ["prf:finite-volume-relative-simplicial-volume"],
  cites: ["thurston1978", "gromov1982", "culler1986"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Not formalised in Lean: that every complete orientable hyperbolic 3-manifold has the form $\\Gamma \\backslash \\mathbb{H}^3$ of the theorem, where the lift to $\\mathrm{SL}_2(\\mathbb{C})$ is cited. The theorem itself is formalised, with the existence of the measure, of the orientation and of the relative fundamental cycles. The existence of the horoballs is `Kleinian.exists_cuspSystem`, and the volume formula for a given system of cusps is `CuspSystem.exists_relative_simplicialVolume`.",
    },
  ],
  tags: ["simplicial-volume", "hyperbolic-volume", "cusps", "thick-thin-decomposition", "amenable-groups", "regular-ideal-tetrahedron"],
});
