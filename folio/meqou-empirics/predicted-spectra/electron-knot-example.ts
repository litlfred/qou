import { example } from "../../schema/builders";

export default example({
  label: "ex:electron-knot-concrete",
  title: "The electron as the Hopf link on $\\Sigma_4$",
  interprets: "meqou-standard-model:def:electron-knot",
  uses: ["meqou-standard-model:def:electron-knot", "meqou-geometry-and-mass:ex:brings-surface-concrete"],
  tags: ["electron", "hopf-link", "link", "example"],
});
