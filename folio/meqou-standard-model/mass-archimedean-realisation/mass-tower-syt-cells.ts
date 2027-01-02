import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mass-tower-syt-cells",
  uses: ["ident:mass-endomorphism-tower", "meqou-foundations:thm:markov-trace-generator-ordered-factorisation"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): Implementation is stubbed in the\n[multi-level jet sum simulator](#sim:multi-level-jet-sum)." },
  ],
  title: "SYT / Jucys\u2013Murphy reindexing of the mass tower pair set",
  interprets: "rem:mass-endomorphism-jet-tower",
  tags: ["mass-tower", "jucys-murphy", "syt", "audit"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/mass-tower-syt-cells-0.svg", blockIndex: 0, hash: "46a144211fbc" },
  ],

});
