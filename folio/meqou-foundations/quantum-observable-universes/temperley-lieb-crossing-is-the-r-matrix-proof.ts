import { proof } from "../../schema/builders";

export default proof({
  label: "prf:temperley-lieb-crossing-is-the-r-matrix",
  of: "prop:temperley-lieb-crossing-is-the-r-matrix",
  title: "Proof: The Temperley--Lieb crossing is the R-matrix of quantum SU(2)",
  uses: ["prop:temperley-lieb-crossing-is-the-r-matrix", "prop:temperley-lieb-comodule-maps"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLRectFibre.rhoS_braiding" },
});
