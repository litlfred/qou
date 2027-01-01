import { proof } from "../../schema/builders";

export default proof({
  label: "prf:left-trace-equals-right-trace",
  title: "Proof that a loop has one value",
  uses: ["prop:left-trace-equals-right-trace"],
});
