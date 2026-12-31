import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-transfer-matrix-identities",
  title: "Ring-first Hecke transfer-matrix identities: $T_+ T_- = I$ and $(2T_0)^2 = [2]_q^2 I$",
  lean: {
    ref: "qou:QOU.Confinement.RingFirst.transfer_matrix_identities",
    validation: "leanok",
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
      date: "2026-12-31",
      body: "Promoted to Volume 0 (`qou-axp1` Tranche A6b-prep) as the particle-free `[CommRing R]` form of `QOU.Confinement.RingFirst.transfer_matrix_identities` (`Tpp`, `Tnn`, `Tpn2`, `Tpn` correspond to $T_+$, $T_-$, $2T_0$, $T_0$). Volume 2 `meqou-standard-model:prop:transfer-matrix-identities` specializes this result to nuclear crossing labels.",
    },
  ],
});
