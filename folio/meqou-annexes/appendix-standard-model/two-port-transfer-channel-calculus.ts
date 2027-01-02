import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-port-transfer-channel-calculus",
  lean: {
    ref: "qou:QOU.StandardModel.TransferChannelCalculus.two_port_transfer_channel_package",
    validation: "leanok",
  },
  title:
    "Two-port transfer-channel calculus: commutator gyrator of reciprocal steps, Kirchhoff-preserving Kron elimination, $K_4$ star--mesh elimination, and the non-reciprocal elimination term",
  uses: [
    "meqou-foundations:prop:hecke-transfer-matrix-identities",
    "meqou-foundations:prop:kron-reduction",
  ],
  proofs: ["prf:two-port-transfer-channel-calculus"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/ntable_n64_su2_jpsi_fluxtube_probe.py",
    witness:
      "computations/standard_model/ntable-n64-su2-jpsi-fluxtube.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "appendix",
    "standard-model",
    "transfer-matrix",
    "kron-reduction",
    "tellegen-gyrator",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-10",
      body:
        "Proved over `[CommRing R]` (no `sorry`, no custom axioms, no `Matrix`, no fractions) in `QOU/StandardModel/TransferChannelAndQuantumPressureCalculus.lean`: `sym_product_skew_and_commutator`, `sym_commute_iff`, `kron_elim_kirchhoff`, `star_mesh_K4`, `kron_elim_skew`, bundled as `two_port_transfer_channel_package`. Compiled single-threaded against the Mathlib oleans of the lock (2026-12-10). Owner card 2026-12-10 (PR #13366): row-to-channel assignment moved to `rem:gqou-row-channel-dictionary`, which cites this proposition.",
    },
  ],
});
