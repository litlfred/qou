import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gram-distance-euclidean",
  title: "Proof: the distance read off a Gram matrix is the Euclidean distance of the realising vectors",
  uses: ["prop:gram-distance-euclidean"],
});
