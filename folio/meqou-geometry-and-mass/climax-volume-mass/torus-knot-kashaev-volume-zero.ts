import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:torus-knot-kashaev-volume-zero",
  title: "Kashaev invariants of torus knots $T(s, t)$ and zero exponential volume growth",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.torus_knot_kashaev",
    validation: "leanok",
  },
  uses: ["prop:torus-link-simplicial-volume-zero"],
  proofs: ["prf:torus-knot-kashaev-volume-zero"],
  cites: ["kashaev-tirkkonen2014", "dubois-kashaev2007"],
  tags: ["volume-conjecture", "kashaev", "torus-knot", "partial-theta", "asymptotics"],
});
