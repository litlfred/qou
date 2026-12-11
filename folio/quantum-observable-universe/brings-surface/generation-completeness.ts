import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:generation-completeness",
  authorNotes: [
    { kind: "caveat", date: "2026-12-11", body: "The Lean declaration generation_completeness reverses an unknotting sequence, as the narrative proof does; the finiteness of the unknotting number enters as the cited field unknotting_finite of the generation scheme (Lickorish, Ch. 1), not derived from knot diagrams in Lean. Bean qou-76q6." },
  ],
  uses: ["prop:torus-embeddable-complete"],
  title:
    "Generation completeness: all embeddable knots are reachable",
  tags: [
    "completeness",
    "skein",
    "unknotting",
    "genus",
    "generation",
    "spectral-filter",
    "embeddability",
  ],
  lean: { ref: "qou:QOU.Archimedean.generation_completeness",
    validation: "not_checked",
  },
});
