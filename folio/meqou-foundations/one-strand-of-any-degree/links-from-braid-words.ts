import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:links-from-braid-words",
  title: "The Bloch classes of three links come out of their braid words",
  lean: { ref: "qou:QOU.Archimedean.DiagramBlochClass.links_from_braid_words", validation: "leanok" },
  proofs: ["prf:links-from-braid-words"],
  uses: ["thm:region-equations-of-a-link-diagram", "prop:pre-archimedean-figure-eight-bloch-class", "prop:pre-archimedean-five-two-bloch-class", "meqou-geometry-and-mass:thm:whitehead-link-bloch-class"],
  tags: ["bloch-group", "figure-eight", "five-two", "whitehead-link", "braid-word"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Lean, sorry-free, standard axioms: `links_from_braid_words`, from `figureEight_regions`, `fiveTwo_regions`, `whitehead_regions`, `figureEight_diagramClass`, `fiveTwo_diagramClass`, `whitehead_diagramClass`. The equalities are exact; an earlier version had factors 2, 6 and 4. The term c cannot be dropped: in the group of the field with 19 elements -2[ω] differs from the class of 4_1 by an element of order 2, and with 11 elements 3[ε³] differs from that of 5_2 by one of order 6 (computed from all five-term relations, not in Lean). The five-term relations were found by integer programming; the proof does not depend on the search. The Lean files write the generators as σ₁, σ₂; the paper writes σ₀, σ₁. The lists of regions are `figureEight`, `fiveTwo`, `whitehead`; they were read off the closed braids by a script, which is not part of the proof." },
  ],
});
