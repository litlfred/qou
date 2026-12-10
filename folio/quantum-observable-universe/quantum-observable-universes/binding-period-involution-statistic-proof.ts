import { proof } from "../../schema/builders";

export default proof({
  label: "prf:binding-period-involution-statistic",
  title:
    "Proof that the balanced dimension sum is the $2\\,\\mathrm{maj} + \\mathrm{content} \\circ \\mathrm{RSK}$ involution generating function",
  uses: [
    "prop:binding-period-involution-statistic",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "The Lean sibling decides the exponent multisets and proves the identity for $n = 3, 4$ from the computable RSK insertion (kernel-checked)." },
  ],
});
