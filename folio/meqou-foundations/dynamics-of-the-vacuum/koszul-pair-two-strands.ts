import { remark } from "../../schema/builders";

export default remark({
  label: "rem:koszul-pair-two-strands",
  title: "Two strands",
  tags: ["koszul", "example"],
  interprets: "prop:koszul-dirac",
  uses: ["prop:koszul-dirac", "def:koszul-pair"],
});
