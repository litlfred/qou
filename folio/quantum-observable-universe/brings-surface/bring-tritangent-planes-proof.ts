import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-tritangent-planes",
  title: "Proof: a list of 120 planes, and at most 120 odd theta characteristics",
  uses: ["prop:bring-tritangent-planes"],
  lean: { ref: "qou:BringTritangentPlanes.tritangent_every_item" },
});
