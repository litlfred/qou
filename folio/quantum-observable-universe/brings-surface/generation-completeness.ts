import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:generation-completeness",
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
  lean: { ref: "qou:QOU.MassTheory.Archimedean.generation_completeness",
    validation: "not_checked",
  },
});
