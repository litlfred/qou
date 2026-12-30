import { proof } from "../../schema/builders";

export default proof({
  label: "prf:binding-period-involution-statistic",
  title:
    "Proof that the balanced dimension sum is the $2\\,\\mathrm{maj} + \\mathrm{content} \\circ \\mathrm{RSK}$ involution generating function",
  uses: [
    "prop:binding-period-involution-statistic",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "The hook formula for the major index, the descent property and the symmetry of row insertion are proved in the text instead of cited, along the route of the Lean (MajFormula, SchenstedInvolutionMaj).",
    },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (issue #17303). Former wording: All three steps are checked in Lean." },
    { kind: "note", date: "2026-12-11", body: "Steps 4 and 5 (polynomiality, degree $n^2 - H_{\\min}(n)$, closed form of $H_{\\min}$) moved with their claims to rem:binding-period-involution-statistic-degree; the proof now covers the identity only (owner standing rule 2026-12-11, rule 3). The small-$n$ Lean instances belong to prop:binding-period-involution-statistic-small-n." },
    { kind: "note", date: "2026-12-07", body: "The Lean sibling decides the exponent multisets and proves the identity for $n = 3, 4$ from the computable RSK insertion (kernel-checked)." },
  ],
});
