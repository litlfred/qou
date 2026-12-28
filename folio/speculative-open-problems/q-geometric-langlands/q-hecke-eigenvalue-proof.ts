import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-hecke-eigenvalue",
  renamedFrom: ["prf:q-hecke-eigenvalue-sketch", "rem:q-hecke-eigenvalue-sketch"],
  title: "Proof that an eigensheaf determines its eigenvalue",
  uses: ["prop:q-hecke-eigenvalue"],
  tags: ["geometric-langlands"],
});
