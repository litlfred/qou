import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-trace-recursive-reducer",
  title: "Proof of the recursive Markov-trace reducer and the disjoint-product property",
  uses: ["prop:markov-trace-recursive-reducer", "thm:jones-markov-trace"],
  cites: ["jones1987", "kassel1995"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Lean (sibling `markov-trace-recursive-reducer.lean`, sorry-free): `markovTrace_unique` (uniqueness on " +
        "positive words), `markovTrace_disjointProduct` (shared-strand law via `HeckeRel.reduce`). Not in Lean: " +
        "existence of a trace for generic z (Ocneanu; cited from Jones 1987), that the computable `trWord` " +
        "satisfies the strip/cyclic/Hecke/braid/far-commutation axioms, and the shift invariance used for the " +
        "split form. The statement block also carries an inline algorithm, correctness sketch and a numerical " +
        "table; this block is the narrative proof.",
    },
  ],
});
