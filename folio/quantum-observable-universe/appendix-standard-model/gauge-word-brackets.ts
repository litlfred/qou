import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gauge-word-brackets",
  title: "Brackets of single-pair gauge words are scalar multiples of the generator bracket, and a cyclic trace kills the triple vertex when the outer word commutes with an inner one",
  lean: { ref: "qou:QOU.StandardModel.GaugeSelfCouplingBracket.bracket_pow" },
  uses: ["rem:hecke-image-of-braid-words"],
  tags: ["gauge-self-coupling", "hecke-algebra", "lie-bracket", "cyclic-trace"],
  proofs: ["prf:gauge-word-brackets"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers GaugeSelfCouplingBracket. The value of the generator triple is in GaugeSelfCouplingValue (not this block). The particle-word assignments are the corpus reading, not proved here. . Sorry-free, no measured value." },
  ],
});
