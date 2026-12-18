import { proof } from "../../schema/builders";

export default proof({
  label: "prf:per-nucleon-shift-additive-linearity",
  title: "Proof of the per-nucleon additivity of the pole order",
  uses: ["prop:per-nucleon-shift-additive-linearity"],
  cites: ["jones1987"],
});
