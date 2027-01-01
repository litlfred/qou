import { proof } from "../../schema/builders";

export default proof({
  label: "prf:averaged-crossing-is-not-a-braid",
  of: "prop:averaged-crossing-is-not-a-braid",
  title: "Proof: The mean of a crossing and its inverse is not a braid",
  uses: ["prop:averaged-crossing-is-not-a-braid"],
  lean: { ref: "qou:QOU.Nuclear.EpCanonicalB3HeckeObstruction.no_hom_maps_averaged_to_braid_image" },
});
