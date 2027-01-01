import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:torus-knot-costin-garoufalidis-resurgence",
  title: "Costin--Garoufalidis resurgence and median resummation for all torus knots $T(s, t)$",
  lean: {
    ref: "qou:QOU.MassTheory.CrewPartialTheta.costin_garoufalidis_all_torus_knots",
    validation: "leanok",
  },
  uses: ["def:habiro-ring", "thm:torus-knot-kashaev-volume-zero"],
  proofs: ["prf:torus-knot-costin-garoufalidis-resurgence"],
  cites: ["crew2023"],
  tags: ["resurgence", "median-resummation", "kashaev", "torus-knot", "partial-theta", "habiro-ring"],
});
