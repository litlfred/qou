import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-cartan-split",
  title: "Proof of the $(2,1)$-block photon identities",
  of: "prop:photon-cartan-split",
  uses: ["prop:photon-cartan-split"],
});
