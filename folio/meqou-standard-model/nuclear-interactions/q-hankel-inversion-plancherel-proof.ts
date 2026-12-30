import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-hankel-inversion-plancherel",
  of: "prop:q-hankel-inversion-plancherel",
  title: "Proof: Inversion and Plancherel formula of the q-Hankel transform",
  uses: ["prop:q-hankel-inversion-plancherel"],
  lean: { ref: "qou:QOU.Core.QHankelInversionCut.q_hankel_inversion_plancherel_every_item" },
});
