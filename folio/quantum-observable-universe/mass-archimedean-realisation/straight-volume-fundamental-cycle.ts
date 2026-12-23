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
  tags: ["simplicial-volume", "straightening", "fundamental-class", "local-degree", "hyperbolic-volume"],
});
