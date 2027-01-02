import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-operator-transition",
  title: "Proof of the dominant normal-form terms and knot types of the nucleon-addition operators",
  uses: [
    "prop:knot-operator-transition",
    "meqou-foundations:def:hecke-normal-form",
    "meqou-foundations:prop:markov-theorem",
  ],
  cites: ["geckpfeiffer2000", "markov1936", "birman1974"],
});
