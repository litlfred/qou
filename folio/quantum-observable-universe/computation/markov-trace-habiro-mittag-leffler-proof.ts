import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-trace-habiro-mittag-leffler",
  title: "Proof that the cyclotomic and partial-fraction expansions agree",
  of: "prop:markov-trace-habiro-mittag-leffler",
  uses: ["prop:markov-trace-habiro-mittag-leffler", "prop:gb-residue-spectral-sum"],
  cites: ["habiro2004", "jones1987"],
  lean: { ref: "qou:QOU.MassTheory.MarkovTracePoleStructure.habiro_residue_sum_equivalence" },
});
