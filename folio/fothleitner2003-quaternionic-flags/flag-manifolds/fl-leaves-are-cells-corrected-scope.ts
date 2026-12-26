import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fl-leaves-are-cells-corrected-scope",
  title: "What the corrected Theorem 5.7 does not say",
  interprets: "thm:fl-leaves-are-cells-corrected",
  uses: ["thm:fl-leaves-are-cells-corrected", "prop:fl-bruhat-quatrisson-flag"],
  cites: ["fothleitner2003"],
});
