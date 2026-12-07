import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dilog-pentagon-is-associator",
  title: "Proof that the dilogarithm pentagon is the associator pentagon",
  uses: [
    "prop:dilog-pentagon-is-associator",
    "def:q-dilogarithm",
    "prop:q-dilogarithm-exists",
  ],
});
