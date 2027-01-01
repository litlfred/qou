import { remark } from "../../schema/builders";

export default remark({
  interprets: "thm:descartes",
  label: "rem:descent-to-zero",
  title: "Descent to dimension zero",
  uses: ["meqou-foundations:prop:jet-prolongation", "meqou-foundations:def:aether-parameter"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Section](#sec:quantum-brings))" },
  ],
});
