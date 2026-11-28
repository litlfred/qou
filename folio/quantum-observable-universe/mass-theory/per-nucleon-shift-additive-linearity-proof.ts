import { proof } from "../../schema/builders";

export default proof({
  label: "prf:per-nucleon-shift-additive-linearity",
  title: "Proof of Per-new-nucleon additive linearity: $\\mathrm{shift}(Z, N) = 18Z + 21N + 1$ on canonical pppnnn ordering",
  uses: ["prop:per-nucleon-shift-additive-linearity"],
});
