import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:fl-kappa-multiplicative",
  title: "Lemma 5.3 ($\\kappa$ is multiplicative)",
  provedIn: { cite: "fothleitner2003", locator: "§5, Lemma 5.3" },
  uses: ["fl-flag-lambda"],
  cites: ["fothleitner2003", "luweinstein1990", "korogodskisoibelman1998"],
});
