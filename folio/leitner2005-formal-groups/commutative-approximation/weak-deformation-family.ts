import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-deformation-family",
  title: "Proposition 6.2.9 (The family $B_\\lambda$)",
  proofs: ["prf:weak-deformation-family"],
  tags: ["weak-deformation", "commutative-approximation"],
  uses: ["prop:skew-poisson-from-group", "def:weak-deformation", "prop:ug-first-order", "prop:dist-presentation"],
  cites: ["leitner2005"],
});
