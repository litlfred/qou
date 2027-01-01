import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bond-layer-and-point-response",
  of: "prop:bond-layer-and-point-response",
  title: "Proof of the response summed over a layer of the lattice",
  uses: ["prop:bond-layer-and-point-response", "prop:bond-fall-off-along-a-line"],
});
