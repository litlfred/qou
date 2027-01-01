import { remark } from "../../schema/builders";

export default remark({
  label: "rem:one-loop-prefactor-provenance-context",
  title: "Provenance of the 1-loop prefactor law: literature, measurements, closed forms and what is open",
  interprets: "prop:one-loop-prefactor-provenance",
  uses: [
    "prop:one-loop-prefactor-provenance",
    "prop:two-bridge-one-loop-torsion",
    "prop:figure-eight-one-loop-asymptotics",
  ],
  cites: ["dimofte-garoufalidis-2013", "garoufalidis-yoon-2024", "benard2018", "dimofte-gukov-lenells-zagier-2009"],
  tags: ["volume-conjecture", "one-loop", "torsion", "provenance"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from prop:one-loop-prefactor-provenance by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 3). This text was the proposition's body; it records cited results, numerical agreements and open questions that no Lean backs. The proved structural claims are items 1-4 of the proposition.",
    },
  ],
});
