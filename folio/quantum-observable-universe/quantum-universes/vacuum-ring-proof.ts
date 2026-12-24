import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vacuum-ring",
  title: "Proof of the vacuum ring corollary",
  uses: ["cor:vacuum-ring", "prop:vacuum-monoid"],
});
