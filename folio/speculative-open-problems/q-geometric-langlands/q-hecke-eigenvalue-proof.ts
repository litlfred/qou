import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:q-hecke-eigenvalue",
  label: "rem:q-hecke-eigenvalue-sketch",
  renamedFrom: ["prf:q-hecke-eigenvalue"],
  title: "Proof sketch for $q$-Hecke eigenvalue determination",
  uses: ["conj:q-hecke-eigenvalue"],
  tags: ["geometric-langlands", "proof-sketch"],
});
