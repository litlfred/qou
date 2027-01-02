import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-observation-four-terms",
  title: "An observation has four terms and sees one number of a simple particle",
  tags: ["photon", "observation", "pairing"],
  lean: { ref: "qou:MathlibExt.CategoricalPairing.observation_fourTerm", validation: "not_checked" },
  uses: ["def:photon-observation", "def:photon", "meqou-foundations:prop:categorical-pairing-forms", "meqou-foundations:prop:categorical-interaction-calculus"],
  proofs: ["prf:photon-observation-four-terms"],
});
