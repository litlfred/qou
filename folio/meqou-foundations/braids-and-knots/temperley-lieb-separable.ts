import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:temperley-lieb-separable",
  title: "When the Temperley–Lieb algebra is separable",
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLSeparableAllN.tlFin_hasSep" },
  proofs: ["prf:temperley-lieb-separable"],
  uses: ["prop:tl-loop-weight-cocycle", "prop:hecke-separable-quantum-integers", "thm:jones-markov-trace"],
  cites: ["jones1983", "goodman-delaharpe-jones1989", "grahamlehrer1996"],
  tags: ["temperley-lieb", "separable-algebra", "hochschild-cohomology", "jones-wenzl-projector"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 6). Lean: HeckeTemperleyLieb/TLSeparableAllN.lean has tlFin_hasSep (part 1) and tl_isCoboundary_of_units (the loop-weight cocycle). Part 2 is SepFamily.hh1_bimod and SepFamily.hh2_bimod in KaroubiTLRigidity.lean, for an algebra with a separability family; tl_hh1_bimod_eq_zero and tl_hh2_bimod_eq_zero apply them to the Temperley-Lieb algebra when all [k], k >= 1, are units. The same for [2], ..., [n] only is a combination made on this page. For part 4, tl2_zero_hh2_ne_zero there is about the bimodule K[eps] through the map e -> eps; that this map is an isomorphism, and the sentence on deformations, are on this page only. Part 3: TLSeparableCoboundary.lean and TLFourStrandSeparable.lean have that [3], respectively [3][4], a unit gives a separability element in coordinates for three and four strands (tl3_sepCoord, tl4_sepCoord), and the converse only when 2 is a unit (tl3_separable_iff, tl4_separable_iff). The converse without that assumption, and the converse for two strands, are proved on this page only." },
  ],
});
