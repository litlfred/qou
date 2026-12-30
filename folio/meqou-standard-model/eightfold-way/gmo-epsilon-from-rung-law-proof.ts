import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gmo-epsilon-from-rung-law",
  of: "prop:gmo-epsilon-from-rung-law",
  title: "Proof that a rung law fixes the sign of the second difference",
  uses: ["prop:gmo-epsilon-from-rung-law"],
  lean: { ref: "qou:QOU.EightfoldWay.GmoEpsilonFromRungLaw.gmo_epsilon_every_item" },
});
