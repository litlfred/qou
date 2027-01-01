import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:thm:torus-knot-kashaev-invariants",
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
  uses: ["meqou-standard-model:thm:torus-knot-kashaev-invariants", "prop:torus-link-simplicial-volume-zero"],
  cites: ["murakami2004a"],
});
