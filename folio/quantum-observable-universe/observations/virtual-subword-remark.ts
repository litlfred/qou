import { remark } from "../../schema/builders";

export default remark({
  label: "rem:virtual-subword-remark",
  title: "Virtual subwords, cut entanglement and the Borromean connected part",
  interprets: "def:virtual-subword",
  tags: ["definition-commentary"],
  uses: [
    "def:virtual-subword",
  ],
  lean: { ref: "qou:QOU.Transcendental.Observations.VirtualSubwordRemark.virtual_subword_remark_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxd. Lean: BraidKnotOctonion/VirtualSubwordEntanglement.lean (over every commutative ring) and QOU/Transcendental/Observations/VirtualSubwordRemark.lean. The Jones value of the Borromean rings is computed as t + 1/t + the trace of the reduced Burau action of the word, which is the value of Jones for a closed three-strand braid of writhe zero. Corrected: delta is negative, so F(T) is the logarithm of the ratio G/delta^|T|, not a difference of two logarithms." },
    { kind: "note", date: "2026-12-23", body: "2026-12-23: corrected. The earlier text said the Borromean term is nonzero for every t > 0; the logarithm is only defined where u³ + 3u² < u + 4 (u = t + 1/t − 2). `O((log t)⁶)` is replaced by two-sided bounds. Lean: `QOU/BraidsAndKnots/BorromeanConnectedPart.lean` and `QOU/Transcendental/BraidKnotOctonion/BorromeanConnectedPartBounds.lean` (`log_connected_bounds`)." },
  ],
});
