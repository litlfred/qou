import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:temperley-lieb-crossing-is-the-r-matrix",
  title: "The Temperley--Lieb crossing is the R-matrix of quantum SU(2)",
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLRectFibre.rhoS_braiding" },
  proofs: ["prf:temperley-lieb-crossing-is-the-r-matrix"],
  uses: ["prop:temperley-lieb-comodule-maps", "prop:tl-braiding-quadratic"],
  cites: ["kauffman1987", "faddeev-reshetikhin-takhtajan1988", "kauffman-lins1994", "turaev1994", "kassel1995", "costantino-le2019"],
  tags: ["temperley-lieb", "r-matrix", "braiding", "comodule"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 5). Lean: rhoS_braiding (HeckeTemperleyLieb/TLRectFibreBraided.lean); the braiding on the comodules is tpBraided, rhoSBraided is the braided functor and karoubiTLEquivComodBraided the statement for idempotent completions. The form r is rForm with rForm_generators, rForm_mul_left and rForm_mul_right (CompactQuantumMetrics/OqSU2RForm.lean). The uniqueness of r is proved on this page only. A script checked the matrix of one crossing at s = 3/2." },
  ],
});
