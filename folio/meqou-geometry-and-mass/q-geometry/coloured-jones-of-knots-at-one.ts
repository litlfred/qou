import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coloured-jones-of-knots-at-one",
  title: "At $q = 1$ the coloured Jones polynomial does not see the knot",
  lean: { ref: "qou:QOU.Mass.QuantumSl2.ColouredJones.hasRes_colouredJones_of_isKnotClosure" },
  proofs: ["prf:coloured-jones-of-knots-at-one"],
  uses: ["prop:coloured-jones-q-holonomic"],
  cites: ["turaev1988", "kassel1995"],
  tags: ["coloured-jones", "knot-invariant", "classical"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 2). Theorem: the constant term in hbar of [N]^-1 theta^(-writhe) <D>_N is 1, over the Laurent series in hbar with coefficients in a commutative Q-algebra, for every diagram that is Reidemeister equivalent to the closure of a braid word whose permutation is one cycle. The statement on links with c components is not in Lean in this form; Lean has the constant term as a count of labellings (hasRes_colouredJones). Classical." },
  ],
});
