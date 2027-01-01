import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:casimir-epsilon-vacuum",
  renamedFrom: ["conj:casimir-epsilon-vacuum"],
  title: "The mode half-sum across a gap of $L$ steps, and its Casimir term",
  lean: {
    ref: "qou:QOU.Transcendental.Core.CasimirGapBounds.casimir_gap_bounds",
    validation: "not_checked",
  },
  uses: [
    "meqou-geometry-and-mass:conj:root-of-unity-truncation",
    "meqou-geometry-and-mass:prop:discrete-quantum-pressure",
  ],
  cites: ["casimir1948"],
  tags: ["casimir", "root-of-unity", "mode-sum"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a known or proved fact plus a reading becomes a proposition with the reading in a remark; a reading or an undefined statement becomes a remark marked as a reading. The previous conjecture text is in the Recycle Bin at `fsh-guts/retired-blocks/appendix-surreals/2027-01-01-one-rule-restatements/`. Lean: the two-sided bound on the remainder of the closed form is `QOU.Transcendental.Core.CasimirGapBounds.casimir_gap_bounds`. The summation identity $\\sum_{k=1}^{L-1} 2\\sin(k\\pi/2L) = \\cot(\\pi/4L) - 1$ is the classical sine sum and is proved in the narrative only; no Lean statement of it was found. The class `QOU.AppendixSurreals.CasimirEpsilonVacuum` (a free function with the field `energyPerArea d = -p^2/(720 d^3)`) assumed the value and is no longer cited." },
  ],
});
