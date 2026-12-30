import { proof } from "../../schema/builders";

export default proof({
  label: "prf:exchange-from-trace-action",
  title: "Proof that one factor for like pairs means equal weights",
  uses: ["prop:exchange-from-trace-action"],
});
