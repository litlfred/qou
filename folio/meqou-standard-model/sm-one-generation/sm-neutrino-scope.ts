import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sm-neutrino-scope",
  title: "What the axioms leave open about the neutrino",
  tags: ["neutrino", "majorana", "dirac", "scope"],
  uses: ["def:sm-neutrino", "prop:sm-neutrino-self-dual", "prop:sm-no-hidden-label", "def:neutrino-knot", "meqou-annexes:prop:majorana-exponent-free", "meqou-annexes:prop:even-strand-generation"],
});
