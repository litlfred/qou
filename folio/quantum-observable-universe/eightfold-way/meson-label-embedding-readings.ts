import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-label-embedding-readings",
  title: "Readings of the kaon-to-pion core with classical ratio other than 12",
  lean: { ref: "qou:QOU.EightfoldWay.MesonLabelEmbeddings.classical_ratio_ne_p34" },
  uses: ["rem:meson-fusion-reading-not-selected", "thm:strange-fusion-pair-selection-and-dashen-shift"],
  tags: ["eightfold-way", "meson", "kaon-pion", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 2). Covers MesonLabelEmbeddings. Inputs flagged: pion labels (3,3) and kaon labels (3,5) and the generation labels {3,5,7} are definitions; the four embeddings are the ones tested, not all definitions. Sorry-free; field K for item 1, Q and N for the numerical items." },
  ],
});
