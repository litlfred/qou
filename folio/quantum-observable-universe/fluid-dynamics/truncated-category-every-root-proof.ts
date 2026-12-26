import { proof } from "../../schema/builders";

export default proof({
  label: "prf:truncated-category-every-root",
  of: "prop:truncated-category-every-root",
  title: "Proof of the fusion rules whenever $q^2$ has order $N$",
  uses: ["prop:truncated-category-every-root", "prop:observable-mtc-modular", "prop:observable-mtc-verlinde"],
});
