import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cascade-termination-light-cone",
  title: "Proof: cascades of improving moves terminate under a potential, and synchronous local updates have a light cone",
  uses: ["prop:cascade-termination-light-cone"],
});
