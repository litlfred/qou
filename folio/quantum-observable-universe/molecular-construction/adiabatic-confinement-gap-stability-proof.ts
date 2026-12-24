import { proof } from "../../schema/builders";

export default proof({
  label: "prf:adiabatic-confinement-gap-stability",
  title:
    "Proof of Reduced-cost fiber invariance, adiabatic gap stability, and cross-layer deconfinement flip",
  uses: [
    "thm:adiabatic-confinement-gap-stability",
    "def:iterated-confinement-layer",
  ],
  cites: ["bertsimas1997"],
});
