import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lepton-mass-rule-loop-form",
  title: "Proof of the loop form of the lepton mass rule",
  of: "prop:lepton-mass-rule-loop-form",
  uses: ["prop:lepton-mass-rule-loop-form", "prop:muon-cone-bloch-mass"],
  lean: { ref: "qou:QOU.MassTheory.MuonRelation.q_mul_hbarQ_sq_of_loop" },
});
