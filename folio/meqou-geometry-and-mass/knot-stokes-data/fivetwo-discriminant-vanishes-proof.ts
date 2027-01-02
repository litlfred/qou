import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fivetwo-discriminant-vanishes",
  renamedFrom: ["meqou-annexes:prf:fivetwo-discriminant-vanishes"],
  title: "Proof that the GGM curve's discriminant vanishes on the unit circle",
  uses: ["prop:fivetwo-discriminant-vanishes", "prop:fivetwo-trace-field"],
  tags: ["five-two", "discriminant", "palindromic", "intermediate-value-theorem"],
});
