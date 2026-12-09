import { remark } from "../../schema/builders";

export default remark({
  label: "rem:recursive-atom-knot-atlas-open-problems",
  title: "Open problems for the recursive atom-knot atlas",
  interprets: "def:recursive-atom-knot-atlas",
  uses: [
    "def:recursive-atom-knot-atlas",
    "def:confined-particle",
  ],
  tags: [
    "atlas",
    "open-problems",
    "appendix",
  ],
});
