import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-knot-costin-garoufalidis-resurgence",
  renamedFrom: ["prf:torus-knot-kashaev-resurgence"],
  of: "thm:torus-knot-costin-garoufalidis-resurgence",
  title: "Proof of the conjecture of Costin and Garoufalidis for torus knots",
  uses: [
    "thm:torus-knot-costin-garoufalidis-resurgence",
    "thm:knot-habiro-cyclotomic-expansion",
    "thm:torus-knot-kashaev-volume-zero",
  ],
  lean: { ref: "qou:QOU.MassTheory.CrewPartialTheta.costin_garoufalidis_all_torus_knots" },
  cites: ["crew2023"],
});
