import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-transfer-matrix-identities",
  renamedFrom: ["prop:transfer-matrix-identities"],
  title: "Ring-first Hecke transfer-matrix identities: $T_+ T_- = I$ and $(2T_0)^2 = [2]_q^2 I$",
  lean: {
    ref: "qou:QOU.Confinement.RingFirst.transfer_matrix_identities",
    validation: "not_checked",
  },
  uses: [
    "def:hecke-transfer-matrix-operator",
    "prop:transfer-element-identities",
  ],
  proofs: ["prf:hecke-transfer-matrix-identities"],
  tags: [
    "transfer-matrix",
    "hecke-algebra",
    "identity",
    "inverse",
    "ring-first",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Lean: `QOU.Confinement.RingFirst.transfer_matrix_identities` (sibling `.lean`) proves item 1 (`Tpp_mul_Tnn`, `Tnn_mul_Tpp`) and the cleared form of item 2 (`Tpn2_sq`) over any commutative ring with `q` a unit, and item 3 (`Tpn_sq`) wherever `2` has an inverse `ι` (`2 * ι = 1`). The field version is `QOU.Confinement.transfer_matrix_identities`.",
    },
  ],
});
