import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electroweak-slot-position-invisible-to-traces",
  title: "Class functions of products of powers of the far commuting crossings one three and five are symmetric in the exponents, and the bar even weight of a slot decreases with its framing",
  lean: { ref: "qou:QOU.StandardModel.ElectroweakSectorCanonicalCriteriaN12.trace_slot_symmetric_13" },
  uses: ["ident:electroweak-higgs-torus-link-triplet"],
  tags: ["braid-group", "class-function", "slot", "riemann-hurwitz"],
  proofs: ["prf:electroweak-slot-position-invisible-to-traces"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 1). Covers ElectroweakSectorCanonicalCriteriaN12. Any group with the braid relations; ordered ring for the ratio. Sorry-free, no measured value." },
  ],
});
