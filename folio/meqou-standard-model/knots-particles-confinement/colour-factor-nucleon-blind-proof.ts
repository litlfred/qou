import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-factor-nucleon-blind",
  title: "Proof that a colour factor does not separate the nucleons",
  uses: ["prop:colour-factor-nucleon-blind"],
  lean: { ref: "qou:QOU.Confinement.colour_factor_nucleon_blind" },
});
