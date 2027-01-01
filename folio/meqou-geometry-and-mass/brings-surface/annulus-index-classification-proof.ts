import { proof } from "../../schema/builders";

export default proof({
  label: "prf:annulus-index-classification",
  title: "Proof of the classification by the orientation-annulus index",
  uses: ["prop:annulus-index-classification", "def:orientation-annulus-index", "meqou-foundations:prop:positive-braid-genus"],
});
