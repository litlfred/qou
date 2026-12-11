import { table } from "../../schema/builders";
export default table({
  label: "tbl:knot-particle-dictionary-table1-data",
  defines: ["gluon-octet", "borromean-step", "coxeter-step"],
  title: "Knot–particle dictionary: leptons, strong/gluonic operators, braid presentations, genera, and crossing counts",
  uses: ["rem:knot-particle-dictionary"],
  tags: ["extracted-table"],
});
