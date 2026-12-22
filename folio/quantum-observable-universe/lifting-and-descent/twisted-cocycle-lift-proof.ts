import { proof } from "../../schema/builders";

export default proof({
  label: "prf:twisted-cocycle-lift",
  title: "Proof of Twisted cocycles lift to the iterated tangent groups",
  uses: ["prop:twisted-cocycle-lift", "prop:tangent-cosimplicial-group"],
});
