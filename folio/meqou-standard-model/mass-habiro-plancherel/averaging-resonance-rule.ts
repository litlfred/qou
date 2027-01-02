import { definition } from "../../schema/builders";

export default definition({
  label: "def:averaging-resonance-rule",
  renamedFrom: ["conj:averaging-resonance-rule"],
  tracking: ["qou-0744"],
  title:
    "The averaging rung: $k_{\\mathrm{res}} = \\lfloor n_{\\mathrm{total}}/2 \\rfloor + \\mathbb{1}_{\\mathrm{wrap}}$",
  lean: {
    ref: "qou:QOU.BraidKnot.AveragingResonanceRule.kRes",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:def:bar-involution",
    "prop:pn-averaging-uniqueness",
  ],
  tags: [
    "averaging-resonance",
    "rung-selection",
    "bar-invariant",
    "level-selection-rule",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Relabelled conj:averaging-resonance-rule -> def:averaging-resonance-rule under the owner's one-rule card of 2027-01-01 (relayed by swarm manager #2, verbatim option: \"A Yes, one rule (Recommended)\"); `renamedFrom` kept; the earlier text is in the Recycle Bin at fsh-guts/retired-readings/conjecture-relabel-2027-01-01/. The block defines the rung and evaluates it; the two unproved heuristics moved to rem:averaging-resonance-rule-heuristics. Lean: `kRes` and its three evaluations stay; the class `AveragingResonanceRule`, which indexed the wrap indicator by the strand count alone and so could not hold the tritium case, is retired with the earlier file. The cites wenzl1988 and jones1987 supplied the Markov trace, not this rule, and are dropped. Bean qou-cjl3; evidence docs/audits/2027-01-01-conjecture-lot-ntable-worker.md." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-0744. The Lean averaging-resonance-rule.lean defines kRes n w := n/2 + w and proves it by rfl, with the wrap indicator a free parameter; it encodes the arithmetic of the formula, not the resonance, cancellation, uniqueness or magnitude claims. The cites (wenzl1988, jones1987) supply the Markov trace, not this rule.",
    },
  ],
});
