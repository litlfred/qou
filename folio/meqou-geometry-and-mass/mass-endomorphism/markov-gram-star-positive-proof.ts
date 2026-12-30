import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-gram-star-positive",
  cites: ["grcar2011"],
  title: "Proof that the Markov–Gram star form is positive semidefinite",
  uses: [
    "prop:markov-gram-star-positive",
    "prop:frobenius-gram-matrix",
    "prop:h3-markov-wenzl-weights",
    "meqou-foundations:prop:hoefsmit-seminormal-form",
  ],
  lean: { ref: "qou:QOU.BraidKnot.ThreeStrandGram.star_form_every_item" },
});
