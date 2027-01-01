import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-affine-balanced-holonomy",
  renamedFrom: ["prf:balanced-holonomy-exclusion"],
  proves: "prop:q-affine-balanced-holonomy",
});
