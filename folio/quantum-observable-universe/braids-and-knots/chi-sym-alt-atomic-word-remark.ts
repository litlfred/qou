import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:chi-sym-alt-closed-form",
  label: "rem:chi-sym-alt-atomic-word",
  title: "The closed form on the canonical atomic word",
  uses: ["prop:chi-sym-alt-closed-form"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from the statement of prop:chi-sym-alt-closed-form (owner standing rule 2026-12-11, rule 3): the letter counts n_ud = 2A and |P| = 1 of the word built by atom_braid_word_3A, and the p-n offset d = -H_A(1/2 - delta/4), are facts about the compute code, not proved in Lean (the block's own .lean models a word with these counts, canonicalAtomicColourWord_counts, but not the compute code's word).",
    },
  ],
  tags: ["hecke-character", "atomic-braid-word", "colour-weighting"],
});
