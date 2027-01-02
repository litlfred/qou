import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jones-prime-power-level",
  renamedFrom: ["conj:quantum-computational-universality"],
  title: "The Jones polynomial is not zero at odd prime power levels",
  proofs: ["prf:jones-prime-power-level"],
  lean: {
    ref: "qou:QOU.LinkCarrier.jones_prime_power_level",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:prop:flw-jones-wenzl-density"],
  cites: ["jones1985", "mroczkowski2021"],
  tags: ["jones-polynomial", "root-of-unity", "cyclotomic", "braid-closure"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Replaces `conj:quantum-computational-universality` (owner card tap 2026-12-28T22:32:30Z, \"Replace it, merge when checks pass\"). Part 1 of the conjecture asked for one admissible level at which the invariant of a computation braid is not zero; it is proved here at every odd prime power level. Part 2, compilation, is items 2 to 4 of `prop:flw-jones-wenzl-density`. Part 3 split an algebra into a subspace and a complement, which claims nothing. Old page and Lean file in fsh-guts under retired-blocks/quantum-computational-universality. Literature: Mroczkowski 2021 (arXiv:2102.10364), Theorem 4, has the statement for knots; no source was found for links.",
    },
  ],
});
