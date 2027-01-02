import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tensor-powers-split-into-jones-wenzl-summands",
  of: "prop:tensor-powers-split-into-jones-wenzl-summands",
  title: "Proof: Tensor powers of a doublet split into Jones--Wenzl summands when the quantum integers are units",
  uses: ["prop:tensor-powers-split-into-jones-wenzl-summands", "prop:temperley-lieb-comodule-maps", "prop:oq-su2-cosemisimple-averaging", "prop:oq-su2-haar-bi-invariance"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.KaroubiTLDecomp.decompT_mult" },
});
