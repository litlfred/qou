import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:torus-knot-kashaev-volume-zero",
  renamedFrom: ["thm:torus-knot-kashaev-invariants"],
  title: "The Kashaev invariants of a torus knot and the volume conjecture for torus knots",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.torus_knot_kashaev",
    validation: "leanok",
  },
  uses: ["thm:torus-knot-n-dim-jones", "prop:torus-link-simplicial-volume-zero"],
  cites: ["kashaev-tirkkonen2014", "dubois-kashaev2007"],
  proofs: ["prf:torus-knot-kashaev-volume-zero"],
  tags: ["volume-conjecture", "kashaev", "torus-knot", "partial-theta", "asymptotics", "classical"],
});
