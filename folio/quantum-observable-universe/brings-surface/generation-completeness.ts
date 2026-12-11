import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:generation-completeness",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration generation_completeness proves reachability of every genus-$\\le 4$ knot for an abstract generation scheme whose fields assume that each nontrivial such knot admits a complexity-decreasing crossing change; that Skein crossing changes on actual knots have this descent property is not formalised." },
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
