import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transpositions-satisfy-infinitesimal-pure-braid",
  title: "Transpositions in the group algebra of the symmetric group satisfy the infinitesimal pure braid relations for every number of strands",
  lean: { ref: "qou:QOU.QFTMath.InfPureBraid.transposition_isInfPureBraid" },
  uses: ["conj:gauge-hecke-realization"],
  tags: ["pure-braid", "drinfeld-kohno", "symmetric-group", "kz"],
  proofs: ["prf:transpositions-satisfy-infinitesimal-pure-braid"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 1). Covers InfinitesimalPureBraid (namespace QOU.QFTMath.InfPureBraid). Any commutative ring. Kohno's theorem identifying the Drinfeld-Kohno algebra with the associated graded of the pure braid group is cited, not formalised. Sorry-free, no measured value." },
  ],
});
