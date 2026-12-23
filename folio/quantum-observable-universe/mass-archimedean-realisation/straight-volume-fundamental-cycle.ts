import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:straight-volume-fundamental-cycle",
  title: "The signed volumes of the straightened simplices of a fundamental cycle sum to the volume",
  lean: {
    ref: "qou:MathlibExt.StraightDegree.Geom.Quot.exists_fundamental_volume",
  },
  uses: [],
  proofs: ["prf:straight-volume-fundamental-cycle"],
  cites: ["thurston1978", "gromov1982"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Not formalised in Lean: the hyperbolic example, the bound $v_3$ for the simplices of $\\mathbb{H}^3$, and the last inequality $\\lVert M \\rVert \\ge \\operatorname{Vol}(M)/v_3$, which is cited. The Euclidean example is formalised (`StraightDegree/Euclidean`). The Lean proves more than item 2: the orientation exists and is unique over every commutative ring (`Geom.Cover.exists_orientation`). That $M$ is a manifold is `Geom.Full.exists_chart_quot`, and that the integral of the degree is the signed volume is `Geom.svol_univ`.",
    },
  ],
  tags: ["simplicial-volume", "straightening", "fundamental-class", "local-degree", "hyperbolic-volume"],
});
