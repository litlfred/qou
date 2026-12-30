import { remark } from "../../schema/builders";

export default remark({
  label: "rem:virtual-subword-remark",
  title: "Virtual subwords, cut entanglement and the Borromean connected part",
  interprets: "meqou-foundations:def:virtual-subword",
  tags: ["definition-commentary"],
  uses: [
    "meqou-foundations:def:virtual-subword",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "2026-12-23: corrected. The earlier text said the Borromean term is nonzero for every t > 0; the logarithm is only defined where u³ + 3u² < u + 4 (u = t + 1/t − 2). `O((log t)⁶)` is replaced by two-sided bounds. Lean: `QOU/BraidsAndKnots/BorromeanConnectedPart.lean` and `QOU/Transcendental/BraidKnotOctonion/BorromeanConnectedPartBounds.lean` (`log_connected_bounds`)." },
  ],
});
