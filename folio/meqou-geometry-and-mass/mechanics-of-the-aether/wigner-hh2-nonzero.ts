import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wigner-hh2-nonzero",
  title: "The classical-limit obstruction of $\\mathcal{U}_q(\\mathfrak{sl}_2)$ is not zero",
  proofs: ["prf:wigner-hh2-nonzero"],
  lean: {
    ref: "qou:QOU.BringsSurface.WignerHH2.exp_sum_ne_affine",
    validation: "leanok",
  },
  uses: [
    "conj:wigner-axiom",
    "meqou-foundations:def:classical-limit-obstruction",
    "thm:whitehead-lemmas",
  ],
  cites: ["bergman1978", "gerstenhaber1964", "jantzen2003"],
  tags: ["hochschild-cohomology", "deformation", "quantum-group", "classical-limit", "obstruction", "wigner"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-02",
      body: "New block (owner card tap 2027-01-02 22:05:10Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMHZ83tibsKM3FtoTq5bQKMu, option 'Yes, all ten, four PRs'). It proves half of (E1) of conj:wigner-axiom: dim >= 1. The bound dim <= 1 stays open, so the conjecture keeps its wording. An independent reading of the proof found no gap (notes in the project files, ten-stalled-conjectures-2027-01-02/verdicts.md).",
    },
    {
      kind: "caveat",
      date: "2027-01-02",
      body: "The Lean covers step 3 of the proof, the only step that is a computation in a ring (an exponential sum is not a non-constant affine function on a window longer than its number of terms). Steps 1 and 2 (flatness by the diamond lemma; an isomorphism of deformations lifts the Casimir) are by hand, because Mathlib has no Hochschild cohomology and no U_q(sl_2).",
    },
  ],
});
