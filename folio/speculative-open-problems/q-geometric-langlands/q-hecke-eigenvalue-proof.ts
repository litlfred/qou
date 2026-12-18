import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-hecke-eigenvalue-sketch",
  sketch: true,
  of: "conj:q-hecke-eigenvalue",
  renamedFrom: ["prf:q-hecke-eigenvalue", "rem:q-hecke-eigenvalue-sketch"],
  title: "$q$-Hecke eigenvalue determination",
  uses: ["conj:q-hecke-eigenvalue"],
  tags: ["geometric-langlands", "proof-sketch"],
});
