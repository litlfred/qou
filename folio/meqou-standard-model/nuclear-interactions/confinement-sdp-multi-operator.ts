import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:confinement-sdp",
  label: "rem:confinement-sdp-multi-operator",
  title: "Which blocks carry the optimum",
  uses: ["meqou-geometry-and-mass:prop:confinement-sdp"],
  tags: [
    "interpretation",
    "complementary-slackness",
    "wedderburn-blocks",
  ],
});
