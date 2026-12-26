import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-three-four-split-bundle",
  title: "Further readings of the kaon-to-pion core, and why q = 1 cannot select one",
  lean: {
    ref: "qou:QOU.EightfoldWay.MesonThreeByFourCharacterization.splitBundle_sym2_w3_tensor_v2_eq_3x4R",
  },
  uses: ["rem:meson-fusion-reading-not-selected"],
  tags: ["eightfold-way", "meson", "quantum-dimension", "kaon-pion"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 13). Covers MesonThreeByFourCharacterization. Its GMOR identity is the field form named in prop:strange-ratio-from-kaon-pion-core, and its Dashen ratio identity is the divided form of item 4 of thm:strange-fusion-pair-selection-and-dashen-shift (equal shifts); neither is restated. Sorry-free; CommRing with unit hypotheses." },
  ],
});
