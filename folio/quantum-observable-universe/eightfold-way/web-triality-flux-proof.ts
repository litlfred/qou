import { proof } from "../../schema/builders";

export default proof({
  label: "prf:web-triality-flux",
  of: "prop:web-triality-flux",
  title: "Proof: webs conserve quark number only modulo three",
  lean: { ref: "qou:QOU.Eightfold.WebTrialityFlux.conserved_charge_three_torsion" },
  uses: ["prop:web-triality-flux"],
});
