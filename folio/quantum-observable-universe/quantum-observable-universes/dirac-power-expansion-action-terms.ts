import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:dirac-power-expansion",
  label: "rem:dirac-power-expansion-action-terms",
  title: "What the powers of the Dirac operator say about the action terms",
  tags: ["dirac", "action", "curvature", "gravity", "yang-mills", "frobenius-pairing"],
  uses: [
    "prop:dirac-power-expansion",
    "prop:qou-canonical-action",
    "prop:variational-equations",
    "sec:introduction-named-choices",
  ],
});
