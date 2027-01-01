import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperbolic-surface-harmonic-area-ratio",
  title: "Proof of prop:hyperbolic-surface-harmonic-area-ratio",
  proves: "prop:hyperbolic-surface-harmonic-area-ratio",
  tags: ["hyperbolic-surface", "gauss-bonnet", "brings-surface", "harmonic-forms"],
  cites: ["martelli2016", "farkas-kra1992"],
  uses: ["prop:hyperbolic-surface-harmonic-area-ratio"],
});
