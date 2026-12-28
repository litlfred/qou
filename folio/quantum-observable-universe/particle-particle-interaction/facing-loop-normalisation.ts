import { remark } from "../../schema/builders";

export default remark({
  label: "rem:facing-loop-normalisation",
  title: "The factor carried by a crossing",
  interprets: "prop:facing-loop-reading",
  uses: ["prop:facing-loop-reading", "prop:colourless-particle-blind"],
  tags: ["framing", "loop"],
});
