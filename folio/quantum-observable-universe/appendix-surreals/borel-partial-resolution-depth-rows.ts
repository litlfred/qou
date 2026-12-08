import { remark } from "../../schema/builders";

export default remark({
  label: "rem:borel-partial-resolution-depth-rows",
  title: "What Borel's dimensions give at the depth-2 and depth-3 rows",
  interprets: "prop:borel-partial-resolution",
  uses: [
    "prop:borel-partial-resolution",
    "conj:depth-2-identification-bloch-suslin",
  ],
  cites: ["suslin1991", "bloch2000", "thurston1978", "milnor1982"],
  tags: [
    "borel-theorem",
    "k-theory",
    "bloch-suslin",
    "beilinson-conjecture",
    "graded-mikusinski",
  ],
});
