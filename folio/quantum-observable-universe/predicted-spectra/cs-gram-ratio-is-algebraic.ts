import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cs-gram-ratio-is-algebraic",
  title: "The Chern-Simons Gram ratio is pi-free: it equals 605/972 divided by a rational function of the quantum integers",
  lean: { ref: "qou:QOU.StandardModel.CSGramKappa.kappa_eq" },
  uses: ["def:cs-gram-determinant-ratio"],
  tags: ["chern-simons", "gram-determinant", "algebraic", "torus-knots"],
  proofs: ["prf:cs-gram-ratio-is-algebraic"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers CSGramKappaAlgebraic (namespace QOU.StandardModel.CSGramKappa; bean qou-wkgp). Commutative ring with 2, 3, 5 units and p a unit. The entry formulas are the corpus torus-knot Chern-Simons pairing; def:cs-gram-determinant-ratio defines only the ratio. Sorry-free, no measured value." },
  ],
});
