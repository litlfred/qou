import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-dimension-with-a-long-first-row",
  title: "The $q$-dimension of a shape with a long first row",
  lean: { ref: "qou:QOU.Mass.PaddedShapeLevelRational.qDim_cons_level_rational" },
  proofs: ["prf:q-dimension-with-a-long-first-row"],
  uses: ["prop:q-hook-product-divides-q-factorial"],
  cites: ["deligne2007-st"],
  tags: ["q-dimension", "hook-length", "partition", "stable-range"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 5). Lean: qDim_cons_level_rational is the first formula, with the quotient written as multiplication by Ring.inverse. It is more general: the number B in place of b = mu_1 can be any bound for the parts of mu, mu need not be sorted, and it asks only that the factorial of the tail [n - m - B]! is a unit. It keeps the first b factors as hook lengths; hookLength_cons_zero gives n - c_j. In Lean [k] is (q^k - q^(-k)) times Ring.inverse (q - q^(-1)), which is the quantum integer of this page only if q - q^(-1) is a unit. For other q, such as q = 1, hookWeight_level is the same identity without division, for any function in place of [k]. The short form, the cancellation and the examples are proved on this page and are not in Lean." },
  ],
});
