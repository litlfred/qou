import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-pair-and-beta-words-separate-on-isospin-half",
  title: "On the isospin-half Hecke block the photon-pair word and every full-twist shift of the beta word differ by an operator with positive determinant",
  lean: { ref: "qou:QOU.StandardModel.BetaWordTraceSeparation.ker_wGammaGamma_sub_twist_wBeta_trivial" },
  uses: ["prop:dual-weights-leave-trace-unchanged"],
  tags: ["hecke-algebra", "beta-decay", "photon", "isospin"],
  proofs: ["prf:photon-pair-and-beta-words-separate-on-isospin-half"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers BetaWordTraceSeparation. Commutative ring with q * q^{-1} = 1 for the identities; ordered commutative ring for positivity. Cites jones1987 in the module. Sorry-free, no measured value." },
  ],
});
