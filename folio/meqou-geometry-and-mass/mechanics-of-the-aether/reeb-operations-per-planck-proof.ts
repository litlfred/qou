import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reeb-operations-per-planck",
  title: "Proof of Discrete iterations per Reeb circuit",
  lean: { ref: "qou:QOU.QCalculus.ReebStepCount.reeb_operations_every_item" },
  uses: ["prop:reeb-operations-per-planck"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([operational entropy](#def:operational-entropy))" },
  ],
});
