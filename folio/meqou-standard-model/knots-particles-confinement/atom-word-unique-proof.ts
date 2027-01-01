import { proof } from "../../schema/builders";

export default proof({
  label: "prf:atom-word-unique",
  title: "Proof that braids with equal Hecke image have equal Markov trace",
  uses: ["prop:atom-word-unique"],
  lean: { ref: "qou:QOU.BraidKnot.AtomWordUnique.atom_word_unique_markov" },
});
