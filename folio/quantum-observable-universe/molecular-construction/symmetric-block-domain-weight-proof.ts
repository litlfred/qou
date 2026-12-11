import { proof } from "../../schema/builders";

export default proof({
  label: "prf:symmetric-block-domain-weight",
  title: "Proof of Symmetric-block domain weight: lone/bond $= q^2$",
  uses: [
    "prop:symmetric-block-domain-weight",
    "rem:h2o-c2v-from-projector",
    "def:h2o-molecular-braid",
  ],
});
