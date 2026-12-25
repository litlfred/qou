import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-comultiplication-nakayama",
  title: "Proof: counit laws, the twisted Frobenius relation, and the dual-number example",
  uses: ["lem:frobenius-comultiplication-nakayama"],
});
