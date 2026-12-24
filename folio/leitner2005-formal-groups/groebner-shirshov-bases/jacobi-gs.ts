import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jacobi-gs",
  title: "Proposition 3.2.1",
  lean: { ref: "leitner2005:Leitner2005.Thesis.prop_3_2_1", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean (bean sfpq): `prop_3_2_1` in `Leitner2005/RingTheory/GroebnerShirshov/PBW.lean` proves both directions, over any commutative ring, for a basis indexed by any linearly ordered set, finite or infinite. The Gröbner–Shirshov property is stated as in the proof: the leading word of every nonzero element of the ideal contains a leading word $x_\\alpha x_\\beta$, $\\alpha > \\beta$. `prop_3_2_1_of_jacobi` is the earlier proof of one direction for a finite basis." },
  ],
  proofs: ["prf:jacobi-gs"],
  tags: ["groebner-shirshov", "jacobi-identity", "pbw"],
  uses: ["thm:buchberger-criterion", "rem:free-algebras"],
  cites: ["leitner2005"],
});
