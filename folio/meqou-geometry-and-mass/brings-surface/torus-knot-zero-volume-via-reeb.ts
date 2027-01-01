import { remark } from "../../schema/builders";

export default remark({
  interprets: "thm:torus-knot-kashaev-volume-zero",
  label: "rem:torus-knot-zero-volume-via-reeb",
  title: "Torus-knot trajectories have zero hyperbolic volume via Reeb",
  tags: [
    "torus-knot",
    "hyperbolic-volume",
    "jsj-decomposition",
    "seifert-fibered",
    "3-cycle",
    "reeb-flow",
  ],
  uses: ["thm:torus-knot-kashaev-volume-zero", "prop:torus-link-simplicial-volume-zero"],
  cites: ["murakami2004a"],
});
