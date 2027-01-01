import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-transfer-matrix-identities",
  renamedFrom: ["prf:transfer-matrix-identities"],
  of: "prop:hecke-transfer-matrix-identities",
  title: "Proof: ring-first Hecke transfer-matrix identities",
  uses: [
    "prop:hecke-transfer-matrix-identities",
    "def:hecke-transfer-matrix-operator",
    "prop:transfer-element-identities",
  ],
});
