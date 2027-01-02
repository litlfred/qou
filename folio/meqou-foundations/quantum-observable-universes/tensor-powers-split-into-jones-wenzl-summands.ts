import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tensor-powers-split-into-jones-wenzl-summands",
  title: "Tensor powers of a doublet split into Jones--Wenzl summands when the quantum integers are units",
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.KaroubiTLDecomp.decompT_mult" },
  proofs: ["prf:tensor-powers-split-into-jones-wenzl-summands"],
  uses: ["prop:temperley-lieb-comodule-maps", "prop:oq-su2-cosemisimple-averaging", "prop:oq-su2-haar-bi-invariance", "prop:fusion-rule-semisimple"],
  cites: ["woronowicz1987-twisted-su2", "jones1983", "wenzl1987-projections", "kauffman-lins1994", "kassel1995"],
  tags: ["temperley-lieb", "jones-wenzl", "comodule", "clebsch-gordan"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 5). Lean (HeckeTemperleyLieb): parts 2 and 3 are proved in the idempotent completion of the Temperley-Lieb category: decompT_mult with isoBiproduct and tlMult_ballot (part 3), hom_S_eq_zero (different summands) in KaroubiTLDecomp.lean, endJWRectEquiv (endomorphisms, for at least one strand) in KaroubiTLSemisimple.lean; karoubiTLEquivComod carries them to comodules. TLRectFibreTrace.lean has the ingredients of part 1 (rhoTL_jw_symVec, rank_one, trace_weight) and the quantum trace (qtrace_jw). exists_tl_idempotent (KaroubiTLCosemisimple.lean) is part 4 for tensor powers. The passage from tensor powers to the V_N, the sentence on fields and the example over a ring are on this page only. A script checked the formulas for up to 4 strands at q = 4/9." },
  ],
});
