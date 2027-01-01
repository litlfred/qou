import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weighted-repulsion-global-minimum",
  title: "Proof of The symmetric domain geometries are global minima",
  uses: [
    "prop:weighted-repulsion-global-minimum",
    "rem:domain-weight-vsepr-angles",
  ],
});
