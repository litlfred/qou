import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exponent-sum-not-hecke-grading",
  title: "In any graded ring a homogeneous element satisfying the Hecke quadratic has degree zero, so the exponent sum of braid words is not a grading of the Hecke algebra",
  lean: { ref: "qou:QOU.StandardModel.NeutralLineNotHecke.degree_eq_zero_of_quadratic" },
  uses: ["prop:cup-cap-is-fermi-channel-projector"],
  tags: ["hecke-algebra", "grading", "neutral-line"],
  proofs: ["prf:exponent-sum-not-hecke-grading"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers NeutralLineNotHecke. Graded ring over a cancellative commutative monoid; a commutative domain for part 3. Sorry-free, no measured value." },
  ],
});
