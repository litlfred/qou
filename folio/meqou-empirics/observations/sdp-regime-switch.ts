import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sdp-regime-switch",
  renamedFrom: ["prop:sdp-regime-switch"],
  title:
    "Discrete regime switches in SDP cross-channel couplings across isotopes",
  lean: { ref: "qou:QOU.Observations.SDPRegimeSwitch",
    validation: "leanok",
  },
  uses: [
    "meqou-standard-model:rem:unified-iterative-correction",
    "meqou-geometry-and-mass:prop:q-heat-kernel-peter-weyl",
    "meqou-standard-model:prop:wigner-2-coefficient",
  ],
  tags: [
    "sdp",
    "regime-switch",
    "cross-channel",
    "shell-closure",
    "isotope-scan",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Bean qsb4: the text said that the block drops from rank 2 to rank 1 when the coupling vanishes. A diagonal positive definite block has rank 2; the rank drops where the determinant vanishes. Also removed: an end-of-proof mark on a remark, and \"The SDP is solved numerically, with a scalar-LP fallback.\"" },
  ],
});
