import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cut-of-markov-trace-through-cable",
  title: "The Markov trace cut through a cable of strands",
  lean: { ref: "qou:QOU.MassTheory.MTower.CableTransferCut.transfer_cut" },
  proofs: ["prf:cut-of-markov-trace-through-cable"],
  uses: ["meqou-foundations:thm:jones-markov-trace", "meqou-foundations:thm:markov-trace-ring-level", "prop:three-strand-mixed-cable-recoupling-defect"],
  tags: ["markov-trace", "cable", "hecke-algebra", "matrix-units"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 3). Lean: transfer_cut is the formula, for every Markov trace on a braided tower that has a conditional expectation (Lean has the expectation for the Hecke tower in OcneanuExpectationHecke). jm_shape_cable_cut in CableJMShapeCut builds the units for the shape of a tableau when q^(2m) - 1 is a unit for m not 0, with shape_paths for the exchanges. CableCut is the case d = 1, CableOctetCut, CableH4Shape22 and CableH4Shape31 are the shapes (2,1), (2,2) and (3,1) without division: there the formula is proved after multiplication by a power of a constant, so it follows when that constant is not a zero divisor. In Lean d is the number of lists of contents of a shape. The remark on a = e_10 and b = e_01 and the matrix product for chains are direct calculations and are not in Lean in this form; scalar_cut_fails_mixed has the remark for 2 x 2 matrices." },
  ],
});
