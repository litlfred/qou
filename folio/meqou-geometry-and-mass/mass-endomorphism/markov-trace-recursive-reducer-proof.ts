import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-trace-recursive-reducer",
  title: "Proof of the recursive Markov-trace reducer and the disjoint-product property",
  uses: ["prop:markov-trace-recursive-reducer", "meqou-foundations:thm:jones-markov-trace"],
  cites: ["jones1987", "kassel1995"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "Existence is now proved in the text, by the explicit trace tr_z(x) = tau(x P_m) with P_m the product of 1 + z times the Jucys-Murphy elements. Lean proves existence by another route: it checks the axioms on the evaluator trWord. Both give the same trace, by uniqueness. The whole statement is markov_trace_recursive_reducer.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "Lean (sibling `markov-trace-recursive-reducer.lean`, sorry-free): `markovTrace_unique` (uniqueness on positive words), `markovTrace_disjointProduct` (shared-strand law via `HeckeRel.reduce`), `trWord_isMarkovTrace`, `exists_isMarkovTrace` and `isMarkovTrace_eq_trWord` (Ocneanu existence; every Markov trace equals the computable `trWord`), `markovTrace_shift` and `markovTrace_disjointProduct_split` (the split form). Not in Lean: the complexity bound.",
    },
  ],
});
