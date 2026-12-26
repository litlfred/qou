import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qvalue-derivation-chain",
  title:
    "Q-value derivation chain: from $q$ to $\\beta$-decay predictions",
  tags: [
    "q-value",
    "beta-decay",
    "transfer-matrix",
    "derivation-chain",
    "zero-parameters",
  ],
  interprets: "prop:beta-decay-transfer-matrix",
  uses: [
    "def:stable-nucleus",
    "def:mass-identity",
    "prop:shell-closure-normal-form",
    "prop:rj-canonical-inner-product",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/spectral_decomposition_qvalue_d.py",
    witness: "computations/spectral-decomposition-qvalue-d.witness.json",
    status: "verified",
  },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-26",
      body: "Moved to convention D, matching the Q-value table (owner card 2026-12-26, 'A: show convention D, bin C'; convention C retired 2026-12-06). The convention-C text (q-weighted channels, MAE 4.4 %, F_shell 0.5904, the F_I10 pairing factor) is in fsh-guts at retired-blocks/appendix-mass-binding-algorithms/ (b3a95ef2de). The D producer has no pairing factor, so F_I10 is not restated.",
    },
  ],
});
