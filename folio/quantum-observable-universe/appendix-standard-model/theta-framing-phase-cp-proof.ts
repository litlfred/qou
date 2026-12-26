import { proof } from "../../schema/builders";

export default proof({
  label: "prf:theta-framing-phase-cp",
  of: "prop:theta-framing-phase-cp",
  title: "Proof of a CP-even pure framing phase is ±1, so a CP-even colour sector puts θ in {0, π}",
  lean: { ref: "qou:QOU.StandardModel.ThetaQCDFraming.cpEven_qpow_iff" },
  uses: ["prop:theta-framing-phase-cp"],
});
