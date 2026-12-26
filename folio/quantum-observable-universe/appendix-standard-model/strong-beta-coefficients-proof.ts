import { proof } from "../../schema/builders";

export default proof({
  label: "prf:strong-beta-coefficients",
  of: "prop:strong-beta-coefficients",
  title: "Proof of one- and two-loop strong beta coefficients from the colour group data, and the asymptotic-freedom window",
  lean: { ref: "qou:QOU.StandardModel.StrongBetaCoefficients.b0x3_casimir" },
  uses: ["prop:strong-beta-coefficients"],
});
