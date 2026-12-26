import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:complex-volume-sign-fixes-only-product",
  title: "The sign of the Chern–Simons term fixes only the product of the mirror bit and the square-root-of-minus-one bit, not either bit alone",
  lean: { ref: "qou:QOU.StandardModel.ComplexVolumeSign.no_readout_recovers_conj" },
  uses: ["prop:complex-volume-sign-placement"],
  tags: ["complex-volume", "chern-simons", "mirror", "sign-bit"],
  proofs: ["prf:complex-volume-sign-fixes-only-product"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers ComplexVolumeMirrorConjugation. Abstract ordered additive group; no analytic value. . Sorry-free, no measured value." },
  ],
});
