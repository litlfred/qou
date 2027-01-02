import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:confinement-sdp",
  label: "rem:confinement-sdp-multi-operator",
  title: "Which blocks carry the optimum",
  uses: ["prop:confinement-sdp"],
  tags: [
    "interpretation",
    "complementary-slackness",
    "wedderburn-blocks",
  ],
});
