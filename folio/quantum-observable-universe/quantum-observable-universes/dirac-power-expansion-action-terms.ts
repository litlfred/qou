import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:dirac-power-expansion",
  label: "rem:dirac-power-expansion-action-terms",
  title: "Action terms from powers of the Dirac operator",
  tags: ["dirac", "action", "curvature", "gravity", "yang-mills", "frobenius-pairing"],
  uses: [
    "prop:dirac-power-expansion",
    "prop:qou-canonical-action",
    "prop:variational-equations",
    "sec:introduction-named-choices",
  ],
});
