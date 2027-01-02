import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jet-tower-uniform-delta-max",
  title: "Each term of the mass shrinks at least as fast as its argument",
  uses: ["prop:jet-tower-uniform-delta-max"],
});
