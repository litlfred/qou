import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nuclear-spin-parity",
  title: "Proof of Nuclear spin is integral for even $A$ and half-integral for odd $A$",
  uses: ["prop:nuclear-spin-parity"],
});
