import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:power-counting-cut-is-finiteness",
  title: "For a graded coupling ring without zero divisors, the power-counting cut, finitely many coupled operator degrees, and no negative-degree coupling are equivalent",
  lean: { ref: "qou:QOU.StandardModel.N63CouplingCutFiniteness.cut_tfae_ring" },
  uses: ["def:mass-identity"],
  tags: ["power-counting", "renormalisability", "grading", "named-choice"],
  proofs: ["prf:power-counting-cut-is-finiteness"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers N63CouplingCutFiniteness. Ring with no zero divisors; integers for the degree sets. Sorry-free, no measured value." },
  ],
});
