import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-map-euler-characteristic",
  title: "Proof of the Euler characteristic of the Bring map",
  lean: { ref: "qou:QOU.BringsSurface.BringMapChain.bring_map_every_item" },
  uses: ["lem:bring-map-euler-characteristic"],
});
