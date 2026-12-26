import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tait-cap-upper-bound",
  title: "Proof: the Tait bond cap bounds every properly three-edge-coloured simple graph",
  uses: ["prop:tait-cap-upper-bound", "prop:collision-fusion-bond-gaps"],
});
