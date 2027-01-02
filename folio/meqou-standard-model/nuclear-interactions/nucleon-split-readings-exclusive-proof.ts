import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nucleon-split-readings-exclusive",
  of: "prop:nucleon-split-readings-exclusive",
  title: "Proof that the two readings of the decay scale exclude each other",
  uses: ["prop:nucleon-split-readings-exclusive"],
});
