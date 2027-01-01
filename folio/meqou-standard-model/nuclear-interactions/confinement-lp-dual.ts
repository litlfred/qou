import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-lp-dual",
  interprets: "prop:confinement-lp",
  title: "The dual of the confinement linear program",
  uses: ["meqou-foundations:thm:lp-duality-ordered-ring", "prop:confinement-lp", "meqou-geometry-and-mass:prop:frobenius-gram-matrix"],
  tags: ["linear-programming", "lp-duality", "confinement", "frobenius-dual"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"Neither step is formalised for this program\"." },
  ],
});
