import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sign-sequence-of-braid-invariant",
  title:
    "The sign-sequence functor as a transfinite refinement of the crossing number",
  interprets: "meqou-foundations:def:braid-hecke-sign-sequence",
  tags: [
    "surreal-numbers",
    "braid-group",
    "hecke-algebra",
    "sign-sequence",
    "knot-invariant",
  ],
  uses: [
    "meqou-foundations:def:braid-hecke-sign-sequence",
    "meqou-foundations:prop:hoefsmit-seminormal-form",
    "meqou-foundations:def:surreal-birthday-grading",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): It refines the Jones polynomial ([birthday grading of a tableau sum](#prop:tableau-birthday-grading); 2026-12-24: the grading has one degree, so it is not a strict refinement) and places knot complexity on a transfinite scale." },
  ],
});
