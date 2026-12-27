import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dimensional-anomaly-sign-and-underdetermination",
  of: "prop:dimensional-anomaly-sign-and-underdetermination",
  title: "Proof: The dimensional anomaly is negative, and the classical limit does not force it",
  uses: ["prop:dimensional-anomaly-sign-and-underdetermination"],
  lean: { ref: "qou:QOU.EightfoldWay.zeqN_rho_anomaly_satisfiable_and_refutable" },
});
