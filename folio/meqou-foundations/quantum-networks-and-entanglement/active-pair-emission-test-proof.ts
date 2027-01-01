import { proof } from "../../schema/builders";

export default proof({
  label: "prf:active-pair-emission-test",
  of: "prop:active-pair-emission-test",
  title: "Proof: the emitting word passes the test on block characters",
  uses: ["prop:active-pair-emission-test"],
  lean: { ref: "qou:QOU.EmissionPositive.emission_test" },
});
