import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skew-poisson-from-group",
  title: "Proposition 6.2.5 (The skew Poisson structure $\\pi_<$ on $C_x$)",
  proofs: ["prf:skew-poisson-from-group"],
  tags: ["skew-poisson", "commutative-approximation"],
  uses: ["prop:commutative-model", "def:skew-poisson", "rem:dist-quotient-setup"],
  cites: ["leitner2005"],
});
