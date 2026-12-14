import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-operator-selection-topological",
  interprets: "prop:confinement-operator-selection",
  title: "Topological selection of the confinement operator",
  uses: [
    "prop:confinement-operator-selection",
    "prop:brunnian-property-of-borromean",
    "prop:frobenius-gram-matrix",
    "rem:confinement-operator-selection-interpretation",
  ],
  cites: ["kawauchi1996", "rolfsen"],
  tags: ["confinement", "borromean", "brunnian", "topological-selection", "gram-matrix"],
});
