import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:commutator-lemma",
  title: "Lemma 6.2.6 (Commutators of ordered words)",
  proofs: ["prf:commutator-lemma"],
  tags: ["commutator", "bi-derivation", "ordered-words"],
  uses: ["prop:dist-presentation"],
  cites: ["leitner2005"],
});
