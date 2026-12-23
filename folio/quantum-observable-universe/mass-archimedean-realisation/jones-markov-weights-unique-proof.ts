import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-markov-weights-unique",
  title: "Proof that the Jones--Markov weights are unique",
  uses: ["prop:jones-markov-weights-unique", "prop:hoefsmit-seminormal-form"],
  cites: ["geckpfeiffer2000", "ram1991"],
  lean: { ref: "qou:QOU.SchurWeyl.markov_eq_sum_iff" },
});
