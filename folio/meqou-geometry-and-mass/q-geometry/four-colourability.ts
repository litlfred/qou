import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:brings-surface",
  label: "rem:four-colourability",
  title: "Colourings of the Bring map",
  lean: { ref: "qou:QOU.Brings.MapColourings.faces_two_colourable" },
  uses: ["meqou-foundations:def:brings-surface"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): Both colouring statements on the regular map {5,4} of Bring's surface are checked in Lean on the vertex graph of the map." },
  ],
});
