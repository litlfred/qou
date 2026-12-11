import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-lichnerowicz-argument",
  renamedFrom: ["prf:categorical-lichnerowicz"],
  title: "Where the two hypotheses of the conditional Lichnerowicz identity come from",
  interprets: "rem:categorical-lichnerowicz",
  uses: ["rem:categorical-lichnerowicz"],
  cites: ["lichnerowicz1963"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body: "Moved from the prose (voice-leak ratchet): the Lean theorem QOU.CategoricalLichnerowicz.categorical_lichnerowicz has the same shape as the remark (the Weitzenboeck identity and the cross-term identification are hypotheses; it proves both conclusions). The expansion of D^2 is dirac_sq, over any commutative ring. The prose links to conj:categorical-lichnerowicz and def:categorical-instanton were dropped as forward links.",
    },
  ],
});
