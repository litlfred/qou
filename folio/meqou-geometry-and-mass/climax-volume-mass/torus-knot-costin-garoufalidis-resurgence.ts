import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:torus-knot-costin-garoufalidis-resurgence",
  renamedFrom: ["thm:torus-knot-kashaev-resurgence"],
  title: "The conjecture of Costin and Garoufalidis for torus knots",
  lean: {
    ref: "qou:QOU.MassTheory.CrewPartialTheta.costin_garoufalidis_all_torus_knots",
    validation: "leanok",
  },
  uses: ["thm:knot-habiro-cyclotomic-expansion", "thm:torus-knot-n-dim-jones"],
  cites: ["crew2023"],
  proofs: ["prf:torus-knot-costin-garoufalidis-resurgence"],
  tags: ["resurgence", "median-resummation", "kashaev", "torus-knot", "partial-theta", "habiro-ring", "classical"],
});
