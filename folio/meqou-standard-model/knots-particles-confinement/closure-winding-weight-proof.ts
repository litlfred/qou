import { proof } from "../../schema/builders";

export default proof({
  label: "prf:closure-winding-weight",
  title: "Proof of the torus weight of a closed braid",
  uses: ["prop:closure-winding-weight"],
});
