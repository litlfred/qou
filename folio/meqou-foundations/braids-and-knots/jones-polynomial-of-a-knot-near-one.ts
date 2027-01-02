import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jones-polynomial-of-a-knot-near-one",
  title: "The Jones polynomial of a knot is one modulo $(1-t)(1-t^3)$",
  lean: { ref: "qou:QOU.LinkCarrier.existsUnique_jonesW" },
  proofs: ["prf:jones-polynomial-of-a-knot-near-one"],
  uses: ["prop:markov-theorem"],
  cites: ["jones1985"],
  tags: ["jones-polynomial", "linking-number", "closed-braid"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-xlfx, group 1). Jones 1985, Theorem 16 and Definition 17. Lean (HeckeTemperleyLieb/JonesClosedBraidDerivative.lean): existsUnique_jonesW is the displayed formula for knots; jones_derivOne is the derivative for links, with twice the derivative and twice the linking number; jones_coeff_eq_zero (JonesClosedBraidValues.lean) is the parity; existsUnique_isJones (JonesClosedBraid.lean) is existence and uniqueness of V over every commutative ring. Lean proves the divisibility with s and -s and no roots of unity. A script checked the examples and the derivative for four links." },
  ],
});
