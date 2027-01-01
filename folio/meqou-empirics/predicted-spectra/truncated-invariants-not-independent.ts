import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:truncated-invariants-not-independent",
  title: "Truncated knot invariants are never algebraically independent",
  tags: ["habiro-ring", "algebraic-independence", "knot-invariants"],
  uses: ["meqou-geometry-and-mass:prop:truncated-habiro-quotient-algebraic-dependence", "meqou-geometry-and-mass:def:habiro-ring"],
  lean: { ref: "qou:QOU.Audit.ChunkC.truncatedHabiro_not_algebraicIndependent" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Replaces the former conj:three-knot-jet-order-independence (algebraic independence of the truncated expansions for 4_1, 5_2 and the Borromean rings). Lean: truncatedHabiro_not_algebraicIndependent for three elements, from not_algebraicIndependent_of_surjective for any nonempty family. Literature: elementary.",
    },
  ],
});
