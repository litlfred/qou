import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fixed-occupation-no-hopping",
  of: "prop:fixed-occupation-no-hopping",
  title: "Proof: If one site has a fixed number of nucleons, a hop to it has no component between such states",
  uses: ["prop:fixed-occupation-no-hopping"],
  lean: { ref: "qou:QOU.Nuclear.PackedNetwork.fixed_occupation_every_item" },
});
