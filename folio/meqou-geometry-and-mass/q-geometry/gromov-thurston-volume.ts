import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:gromov-thurston-volume",
  title: "The volume of a closed hyperbolic 3-manifold is its simplicial volume times the regular ideal tetrahedron (Gromov, Thurston)",
  lean: {
    ref: "qou:QOU.HyperbolicVolume.exists_volume_eq_mul_simplicialVolume",
  },
  uses: ["prop:straight-volume-fundamental-cycle", "prop:smearing-simplicial-volume"],
  proofs: ["prf:gromov-thurston-volume"],
  cites: ["thurston1978", "gromov1982"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Not formalised in Lean: that every closed oriented hyperbolic 3-manifold has the form $\\Gamma \\backslash \\mathbb{H}^3$ of the theorem, with $\\Gamma$ the preimage of its fundamental group. The theorem itself, with the existence of the measure and of the orientation, is formalised. The inequality $\\lVert M \\rVert \\, v_3 \\le \\operatorname{Vol}(M)$ is `mul_simplicialVolume_le`, and the opposite one is `Hyperbolic.volume_le_simplicialVolume`.",
    },
  ],
  tags: ["simplicial-volume", "hyperbolic-volume", "smearing", "straightening", "regular-ideal-tetrahedron"],
});
