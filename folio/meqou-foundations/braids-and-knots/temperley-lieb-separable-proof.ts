import { proof } from "../../schema/builders";

export default proof({
  label: "prf:temperley-lieb-separable",
  of: "prop:temperley-lieb-separable",
  title: "Proof: When the Temperley–Lieb algebra is separable",
  uses: ["prop:temperley-lieb-separable", "thm:jones-markov-trace"],
  cites: ["wenzl1987-projections"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLSeparableAllN.tlFin_hasSep" },
});
