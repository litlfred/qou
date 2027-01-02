import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bring-cone-over-pair-plane",
  title: "The cone as a covering of the plane of pair coordinates",
  interprets: "prop:bring-cone-colour-roots",
  uses: ["prop:bring-cone-colour-roots", "meqou-geometry-and-mass:prop:color-elliptic", "meqou-geometry-and-mass:rem:bring-and-exceptional-divisor"],
  tags: ["brings-surface", "blow-up", "covering", "interpretation"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "The first two paragraphs are proved in the text from the proposition and not in Lean; the last is a reading. Longer version: docs/audits/2026-12-31-solitons-by-sector.md, section 8." },
  ],
});
