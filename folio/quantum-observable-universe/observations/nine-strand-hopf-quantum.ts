import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:nine-strand-hopf-quantum",
  title: "C9-H: the electron's Hopf quantum is carried through",
  lean: { ref: "qou:QOU.Nuclear.NineStrandBetaAmplitude.NineStrandHopfQuantum" },
  tags: ["beta-decay", "nine-strand", "neutron"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: (owner ruling 2026-11-28)" },
  ],
});
