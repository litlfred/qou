import { remark } from "../../schema/builders";

export default remark({
  label: "rem:glossary-surreal-number",
  lean: { ref: "qou:QOU.AppendixSurreals.SurrealField", validation: "not_checked" },
  title: "Surreal number",
  tags: ["glossary", "number-theory"],
  uses: [],
  defines: ["surreal-number"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): Mathlib does not provide $\\mathbf{No}$ as a field; this paper axiomatises a surreal-coefficient field by its birthday function and Conway's simplicity axiom." },
  ],
});
