import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:when-the-markov-trace-is-multiplicative",
  title: "When the Markov trace is multiplicative",
  lean: { ref: "qou:QOU.MathlibExt.RevisitClass.cyclicSquare_cross_term" },
  proofs: ["prf:when-the-markov-trace-is-multiplicative"],
  uses: ["thm:markov-trace-product", "prop:markov-trace-gram-determinant", "prop:markov-trace-positive-window", "meqou-foundations:thm:markov-trace-generator-ordered-factorisation"],
  cites: ["jones1987"],
  tags: ["markov-trace", "hecke-algebra", "factorisation"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 6). Lean: HeckeTemperleyLieb/RevisitClassCrossTerm.lean has cyclicSquare_cross_term (part 1, as z^2 - h z - 1), oneStepRevisit_eq_monotone and twoStepClimbRevisit_eq_monotone (part 2), for a trace on a tower of algebras with the Markov property. The quadratic, braid and commutation relations that each one needs are hypotheses there, and they hold in the Hecke tower. Generators and levels are numbered from 0. Part 3 is proved on this page only. The example is markovDefect_convD in MarkovTraceInterleavedCrossTerm.lean, without denominators." },
  ],
});
