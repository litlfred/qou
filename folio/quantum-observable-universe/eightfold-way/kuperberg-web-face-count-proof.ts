import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kuperberg-web-face-count",
  of: "prop:kuperberg-web-face-count",
  title: "Proof: face counting for $A_2$ webs",
  lean: { ref: "qou:QOU.EightfoldWay.KuperbergWebFaceCount.web_curvature_sum" },
  uses: ["prop:kuperberg-web-face-count"],
});
