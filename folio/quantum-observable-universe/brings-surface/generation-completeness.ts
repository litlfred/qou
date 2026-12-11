import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:generation-completeness",
  authorNotes: [
    { kind: "caveat", date: "2026-12-11", body: "The Lean declaration generation_completeness reverses an unknotting sequence, as the narrative proof does; the finiteness of the unknotting number enters as the cited field unknotting_finite of the generation scheme (Lickorish, Ch. 1), not derived from knot diagrams in Lean. Bean qou-76q6." },
    { kind: "status", date: "2026-12-11", body: "Fix round after independent review (2026-12-11): the lean field (formerly `QOU.Archimedean.generation_completeness`) is dropped. That declaration does not formalise the cited result (see the caveat or status note), so it could not serve as the Lean proof of the statement; the block is case (c), proved by the citation in provedIn, and its Lean formalisation is tracked by bean qou-76q6. The sibling .lean file is kept as a partial model." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, citation as proof): the statement now says what the proof shows, reachability of every knot from the unknot, with the genus-4 case as a special case; finite unknotting number is cited (provedIn lickorish1997). The Lean declaration takes the descent property as a structure field (caveat above); a Lean model of knot diagrams and crossing changes is tracked by bean qou-76q6." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration generation_completeness proves reachability of every genus-$\\le 4$ knot for an abstract generation scheme whose fields assume that each nontrivial such knot admits a complexity-decreasing crossing change; that Skein crossing changes on actual knots have this descent property is not formalised." },
  ],
  uses: ["prop:torus-embeddable-complete", "prop:torus-knot-generators"],
  cites: ["lickorish1997"],
  provedIn: { cite: "lickorish1997", locator: "Ch. 1: every knot diagram becomes a diagram of the unknot after changing some crossings (finite unknotting number); the reversal argument is in prf:generation-completeness" },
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
});
