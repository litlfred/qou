import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gram-distance-euclidean",
  title: "Proof: the distance read off a Gram matrix is the Euclidean distance of the realising vectors",
  lean: { ref: "qou:QOU.Optimization.GramNearness.gram_distance_euclidean" },
  uses: ["prop:gram-distance-euclidean"],
});
