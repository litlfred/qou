import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-difference-rational-obstruction-and-hypertranscendence",
  title:
    "Algebraic rational-solution and differential-telescoping obstructions for first-order q-difference towers",
  lean: {
    ref: "qou:QOU.Core.QDifferenceHypertranscendence.q_difference_rational_obstruction_and_hypertranscendence",
    validation: "validated",
  },
  cites: ["hendriks-singer1999", "hardouin-singer2008"],
  uses: ["prop:binding-genfun-qdifference"],
  proofs: ["prf:q-difference-rational-obstruction-and-hypertranscendence"],
  tags: ["mass-theory", "q-difference", "difference-galois", "hypertranscendence"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-08",
      body:
        "Machine-checked in `QOU/Core/QDifferenceHypertranscendence.lean` (`0 sorry`, `0` custom axioms, `0` uses of `Real`, zero ACFA model theory) over generic `[CommRing R] [IsDomain R]` and located `AdelicStep` rational cuts over `Rat`.",
    },
  ],
});
