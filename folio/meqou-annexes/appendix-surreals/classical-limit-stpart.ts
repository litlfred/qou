import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:classical-limit-stpart",
  renamedFrom: ["conj:classical-limit-stpart"],
  title:
    "The standard part of a rational structure constant at $q = 1 + \\varepsilon$ is its value at $q = 1$",
  tags: [
    "surreal-numbers",
    "classical-limit",
    "standard-part",
    "nonstandard-analysis",
  ],
  foreshadows: ["meqou-foundations:def:surreal-standard-part-functor"],
  uses: [
    "meqou-foundations:def:classical-limit-functor",
    "meqou-foundations:def:aether-parameter",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a known or proved fact plus a reading becomes a proposition with the reading in a remark; a reading or an undefined statement becomes a remark marked as a reading. The previous conjecture text is in the Recycle Bin at `fsh-guts/retired-blocks/appendix-surreals/2027-01-01-one-rule-restatements/`. Lean: `QOU.AppendixSurreals.standardPart_rational_at_one_add_epsilon` in `QOU/Observations/RationalStandardPartAtOne.lean`, compiled file by file on 2027-01-01 (no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`); the polynomial case is `standardPart_polySubstrateEval`. The class `QOU.Observations.ClassicalLimitStpart`, cited before, has three free fields and is satisfied by any choice of them; it is no longer cited." },
  ],
  cites: ["robinson1966"],
  lean: {
    ref: "qou:QOU.AppendixSurreals.standardPart_rational_at_one_add_epsilon",
    validation: "not_checked",
  },
});
