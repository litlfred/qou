import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:bring-cone-tetraplectic-structure",
  label: "rem:bring-cone-tetraplectic-structure-remark",
  title: "The tetraplectic structure at $m = 1$ and the isotypic decomposition",
  uses: ["def:bring-cone-tetraplectic-structure", "meqou-foundations:def:brings-surface"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-16 deep F1/F4/F2 generic-genus and generic-rank pullback (#22066): added strictly particle-free Vol 2 summary of Koszul screening sign s = -1 (N_v < T iff s = -1 iff 1 < T alpha) and symplectic Weyl order |W(C_g)| = 2^g g! (F1), rank-invariant classical BPS threshold lambda_0 = 1/8 with monotone lift for q > 1 (F4), and > 256x (344.9x at q_0) per-genus ladder separation uniquely locking k(g) = 2(2g - 1) = 14 iff g = 4 (F2). Certified by 120/115/85-dps dual-engine witness (maxRelDiff 1.36e-114, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave16-track2-generic-genus.md",
    },
  ],
});
