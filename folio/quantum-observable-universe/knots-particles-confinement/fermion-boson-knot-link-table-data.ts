import { table } from "../../schema/builders";
export default table({
  label: "tbl:fermion-boson-knot-link-table-data",
  title: "Component parity, spin-statistics classification, and particle assignments for $T(2,n)$ closures",
  uses: ["prop:fermion-boson-knot-link", "conj:fermion-boson-weight"],
  tags: ["extracted-table"],
});
