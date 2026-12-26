import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:z-coupling-generation-trace-identities",
  title: "Over one generation the vector, axial and chiral Z couplings sum to zero for every value of the mixing parameter, with explicit electromagnetic and width sum rules",
  lean: { ref: "qou:QOU.StandardModel.NeutralCurrentVertexRow34EulerAndMirrorExclusion.ffz_mixed_em_z_and_quadratic_width_sum_rules" },
  uses: ["prop:dirac-trace-identities"],
  tags: ["z-boson", "neutral-current", "sum-rule"],
  proofs: ["prf:z-coupling-generation-trace-identities"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers NeutralCurrentVertexRow34EulerAndMirrorExclusion (Section 1 trace identities only; the Row-34 Euler profile and the mirror and vector-like sections are not part of this block). Commutative ring, symbolic s_W^2. Sorry-free, no measured value." },
  ],
});
