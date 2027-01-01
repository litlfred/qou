import { proof } from "../../schema/builders";

export default proof({
  label: "prf:standard-part-qou-universe",
  title: "Proof of standard-part behaviour for surreal weight universes",
  of: "prop:standard-part-qou-universe",
  uses: ["prop:standard-part-qou-universe"],
});
