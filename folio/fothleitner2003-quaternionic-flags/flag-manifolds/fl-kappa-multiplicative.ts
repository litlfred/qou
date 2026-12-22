import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:fl-kappa-multiplicative",
  title: "Lemma 5.3 ($\\kappa$ is multiplicative)",
  proofs: ["prf:fl-kappa-multiplicative"],
  lean: { ref: "fothleitner2003:FothLeitner2003.lemma_5_3", validation: "leanok" },
  uses: ["fl-flag-lambda"],
  cites: ["fothleitner2003", "luweinstein1990", "korogodskisoibelman1998"],
});
