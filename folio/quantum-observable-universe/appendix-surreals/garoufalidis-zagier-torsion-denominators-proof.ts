import { proof } from "../../schema/builders";

export default proof({
  label: "prf:garoufalidis-zagier-torsion-denominators",
  of: "thm:garoufalidis-zagier-torsion-denominators",
  title: "Proof of the torsion rescaling and the 4^k$ denominator law for _1$",
  uses: ["thm:garoufalidis-zagier-torsion-denominators", "thm:all-orders-saddle-and-knot-cut-separation"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): The Lean module proves each finite identity without `sorry`, with the exponential bridge also stated over an arbitrary commutative ring with divided powers." },
  ],
});
