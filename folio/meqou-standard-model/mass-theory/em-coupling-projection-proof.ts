import { proof } from "../../schema/builders";

export default proof({
  label: "prf:em-coupling-projection",
  title:
    "Proof of electromagnetic coupling from the antisymmetric braiding and the torus knots of genus $4$",
  uses: [
    "prop:em-coupling-projection",
    "thm:em-spectral-completeness",
    "meqou-geometry-and-mass:prop:torus-knot-generators",
  ],
  cites: ["murasugi1996"],
  lean: {
    ref: "qou:QOU.Archimedean.isEmCoupling_iff",
    validation: "not_checked",
  },
  citedSteps: [{ cite: "murasugi1996" }],
});
