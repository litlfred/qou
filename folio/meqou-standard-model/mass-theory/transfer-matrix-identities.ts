import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transfer-matrix-identities",
  lean: { ref: "qou:QOU.Confinement.RingFirst.transfer_matrix_identities", validation: "not_checked" },
  title: "Transfer matrix identities: $T_{pp}T_{nn} = I$ and $T_{pn}^2 = [2]_q^2/4 \\cdot I$",
  uses: [
    "prop:beta-decay-transfer-matrix",
    "meqou-foundations:prop:transfer-element-identities",
    "meqou-foundations:prop:hecke-transfer-matrix-identities",
    "def:typed-crossing-operator",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: `QOU.Confinement.RingFirst.transfer_matrix_identities` (sibling `.lean`) proves (i) and the cleared form of (ii) over any commutative ring with $q$ a unit, and the $T_{pn}^2$ form wherever $2$ has an inverse. The field version is `QOU.Confinement.transfer_matrix_identities`." },
  ],
  tags: [
    "transfer-matrix",
    "identity",
    "hecke-algebra",
    "inverse",
    "binding",
  ],
});
