import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jacobi-gs",
  title: "Proposition 3.2.1",
  lean: { ref: "leitner2005:Leitner2005.Thesis.prop_3_2_1_of_jacobi", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc` and the cached ugb oleans; `#print axioms` shows no `sorryAx`): `prop_3_2_1_of_jacobi` in `Leitner2005/RingTheory/GroebnerShirshov/LiePBW.lean` proves the \"if\" direction (Jacobi implies Gröbner–Shirshov) for a finite basis with at least two ranks, under the rank graded-lexicographic order. The proof is the ugb package's splay route. The \"only if\" direction, whose proof in the thesis has a gap (erratum E3.7), is not formalised." },
  ],
  proofs: ["prf:jacobi-gs"],
  tags: ["groebner-shirshov", "jacobi-identity", "pbw"],
  uses: ["thm:buchberger-criterion", "rem:free-algebras"],
  cites: ["leitner2005"],
});
