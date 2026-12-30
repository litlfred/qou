import { proof } from "../../schema/builders";

export default proof({
  label: "prf:genus-from-hecke-completeness",
  title: "Proof of genus from Hecke completeness",
  lean: { ref: "qou:QOU.Archimedean.genus_from_hecke_every_item" },
  uses: ["lem:genus-from-hecke-completeness"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): See [the block-rank remark](#rem:torus-evaluation-block-rank)." },
  ],
});
