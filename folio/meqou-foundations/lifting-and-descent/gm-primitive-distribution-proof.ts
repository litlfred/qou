import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gm-primitive-distribution",
  title: "Proof that the primitive distribution acts as the invariant derivation",
  uses: ["prop:gm-primitive-distribution"],
});
