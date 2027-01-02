import { remark } from "../../schema/builders";

/**
 * Moved out of prop:isospin-singlet-binds-more on 2026-11-15 under the owner's ruling that data,
 * fits and comparisons with measurement go in remarks, not statements.
 */
export default remark({
  label: "rem:isospin-singlet-binds-more-two-nucleon-reading",
  title: "Two-nucleon channel selection under isospin-singlet ordering",
  interprets: "prop:isospin-singlet-binds-more",
  uses: ["prop:isospin-singlet-binds-more", "meqou-geometry-and-mass:def:mass-identity"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-15",
      body: "Moved verbatim from `prop:isospin-singlet-binds-more` (owner ruling 2026-11-15: data, fits and comparisons with measurement go in remarks, not statements).",
    },
  ],
  tags: ["isospin", "two-nucleon", "comparison-with-measurement"],
});
