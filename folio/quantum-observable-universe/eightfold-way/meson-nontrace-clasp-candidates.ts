import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-nontrace-clasp-candidates",
  title: "Monodromy trace, determinant and dilatation of the meson clasp words",
  lean: { ref: "qou:QOU.EightfoldWay.NonTraceMesonMassCandidates.dilatation_ratio_ne" },
  uses: ["def:mass-identity", "prop:meson-trace-reading-powers-of-two"],
  tags: ["eightfold-way", "meson", "kaon-pion", "sl2z", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 2). Covers NonTraceMesonMassCandidates. Explored, nothing adopted: def:mass-identity stays the trace. Inputs flagged: the clasp words and their SL2(Z) images are definitions; reading |2 - tr M| as the link determinant of the closure is not formalised; the Alexander and Burau checks are in a Python probe, not Lean. Sorry-free; Z for items 1-3, strict ordered commutative ring for item 4." },
  ],
});
