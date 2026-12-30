import { proof } from "../../schema/builders";

export default proof({
  label: "prf:em-coupling-projection",
  title:
    "Proof of electromagnetic coupling from the antisymmetric braiding and force-carrier crossings",
  uses: [
    "prop:em-coupling-projection",
    "thm:em-spectral-completeness",
    "prop:force-carrier-bring-uniqueness",
  ],
  cites: ["murasugi1996"],
  lean: {
    ref: "qou:QOU.Archimedean.isEmCoupling_iff",
    validation: "not_checked",
  },
  citedSteps: [{ cite: "murasugi1996" }],
});
