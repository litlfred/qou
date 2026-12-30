import { remark } from "../../schema/builders";

export default remark({
  label: "rem:virtual-subword-remark",
  title: "Virtual subwords, cut entanglement and the Borromean connected part",
  interprets: "meqou-foundations:def:virtual-subword",
  tags: ["definition-commentary"],
  uses: [
    "meqou-foundations:def:virtual-subword",
  ],
  cites: ["jones1987"],
  lean: { ref: "qou:QOU.Transcendental.Observations.VirtualSubwordRemark.virtual_subword_remark_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxd. Lean: BraidKnotOctonion/VirtualSubwordEntanglement.lean (over every commutative ring) and QOU/Transcendental/Observations/VirtualSubwordRemark.lean. BraidKnotOctonion/BorromeanJonesValue.lean proves the Jones polynomial of the closure of the word over every commutative ring, from the skein rules and the reduced Burau trace, and the forms of y with u + 4 inverted. Corrected: delta is negative, so F(T) is the logarithm of the ratio G/delta^|T|, not a difference of two logarithms." },
    { kind: "note", date: "2026-12-23", body: "2026-12-23: corrected. The earlier text said the Borromean term is nonzero for every t > 0; the logarithm is only defined where u³ + 3u² < u + 4 (u = t + 1/t − 2). `O((log t)⁶)` is replaced by two-sided bounds. Lean: `QOU/BraidsAndKnots/BorromeanConnectedPart.lean` and `QOU/Transcendental/BraidKnotOctonion/BorromeanConnectedPartBounds.lean` (`log_connected_bounds`)." },
  ],
});
