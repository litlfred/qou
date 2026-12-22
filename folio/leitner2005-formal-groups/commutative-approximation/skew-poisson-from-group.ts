import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skew-poisson-from-group",
  title: "Proposition 6.2.5 (The skew Poisson structure $\\pi_<$ on $C_x$)",
  proofs: ["prf:skew-poisson-from-group"],
  tags: ["skew-poisson", "commutative-approximation"],
  uses: ["prop:commutative-model", "def:skew-poisson", "rem:dist-quotient-setup"],
  provedIn: { cite: "leitner2005", locator: "§6.2, Prop. 6.2.5" },
  tracking: ["qou-l625", "qou-y5ov"],
  cites: ["leitner2005"],
});
