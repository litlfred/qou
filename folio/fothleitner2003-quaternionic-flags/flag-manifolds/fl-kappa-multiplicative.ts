import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:fl-kappa-multiplicative",
  title: "Lemma 5.3 ($\\kappa$ is multiplicative)",
  proofs: ["prf:fl-kappa-multiplicative"],
  uses: ["fl-flag-lambda"],
  cites: ["fothleitner2003", "luweinstein1990", "korogodskisoibelman1998"],
});
