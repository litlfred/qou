import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sums-and-products-of-q-holonomic-sequences",
  title: "Sums and products of $q$-holonomic sequences",
  lean: { ref: "qou:QOU.BraidsAndKnots.ConnectedSumRecurrence.isQHolonomic_mul_order" },
  proofs: ["prf:sums-and-products-of-q-holonomic-sequences"],
  uses: ["prop:coloured-jones-q-holonomic", "meqou-standard-model:thm:coloured-jones-connected-sum-volume"],
  cites: ["garoufalidis-le-2005"],
  tags: ["q-holonomic", "q-difference", "coloured-jones", "connected-sum"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 7). Lean: (b) is isQHolonomic_mul_order in QOU/BraidsAndKnots/ConnectedSumRecurrence.lean. (a) is QOU.MassTheory.ColouredJonesQHolonomic.isQHolonomic_add in QOU/MassTheory/QHolonomicClosure.lean, without a bound on the order; shift_rep there is step 1. The remarks on roots of unity, on the order of a sum and on connected sums are not in these files." },
  ],
});
