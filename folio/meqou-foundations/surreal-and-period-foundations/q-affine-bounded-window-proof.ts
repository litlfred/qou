import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-affine-bounded-window",
  renamedFrom: ["prf:laurent-bounded-window"],
  proves: "prop:q-affine-bounded-window",
});
