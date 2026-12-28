import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-oper-hecke",
  renamedFrom: ["prf:q-oper-hecke-sketch", "rem:q-oper-hecke-sketch"],
  title: "Proof that points give simple eigensheaves",
  uses: ["prop:q-oper-hecke"],
  tags: ["geometric-langlands"],
});
