import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:r-matrix-braiding-structure",
  label: "rem:r-matrix-braiding",
  title: "$R$-matrix and braiding",
  cites: ["mcguire1964", "yang1967", "baxter1972"],
  tags: ["r-matrix", "yang-baxter", "quantum-group"],
  uses: ["prop:r-matrix-braiding-structure"],
});
