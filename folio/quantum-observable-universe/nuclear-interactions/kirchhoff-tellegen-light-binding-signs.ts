import { remark } from "../../schema/builders";

export default remark({
  label: "rem:kirchhoff-tellegen-light-binding-signs",
  interprets: "prop:kirchhoff-tellegen-ckm-light-binding",
  title: "Conditional light-binding signs",
  uses: [
    "prop:kirchhoff-tellegen-ckm-light-binding",
    "conj:kirchhoff-tellegen-port-reduction-hypothesis",
    "def:aether-parameter",
  ],
  cites: ["ame2020"],
  tags: ["nuclear-binding", "dineutron", "deuteron", "triton", "three-body-force"],
});
