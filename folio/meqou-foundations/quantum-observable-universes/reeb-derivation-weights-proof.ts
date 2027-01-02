import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reeb-derivation-weights",
  title: "Proof: the Reeb derivation at an infinitesimal step",
  uses: ["prop:reeb-derivation-weights"],
  lean: { ref: "qou:QOU.AlgebraicSubstrate.ReebEpsilon.derivation_weights" },
});
