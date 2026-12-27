import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:active-pair-emission-test",
  title: "The emitting word passes the test on block characters",
  lean: { ref: "qou:QOU.EmissionPositive.emission_test", validation: "not_checked" },
  uses: ["def:fixed-strand-q-ilp", "def:confined-particle", "prop:active-pair-crossings"],
  proofs: ["prf:active-pair-emission-test"],
  tags: ["block-character", "positivity", "emission", "inactive-pair"],
});
