import { remark } from "../../schema/builders";

export default remark({
  label: "rem:transfer-matrix-identities-context",
  title: "Corollaries: nuclear binding from mixed crossings and scalar pairing",
  interprets: "meqou-foundations:prop:hecke-transfer-matrix-identities",
  tags: ["transfer-matrix", "binding", "mixed-crossings", "pn"],
  uses: [
    "meqou-foundations:prop:hecke-transfer-matrix-identities",
    "def:transfer-matrix-operator",
  ],
});
