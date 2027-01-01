import { proof } from "../../schema/builders";

export default proof({
  label: "prf:s3-commutant-trace-free-degeneracy",
  title: "Proof of the $S_3$ commutant and trace-free degeneracy on $R^3$",
  of: "prop:s3-commutant-trace-free-degeneracy",
  uses: ["prop:s3-commutant-trace-free-degeneracy"],
  lean: { ref: "qou:QOU.EightfoldWay.BringThreeGenAndPmnsOverlapBridge.s3_commutant_characterization" },
});
