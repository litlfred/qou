import { proof } from "../../schema/builders";

export default proof({
  label: "prf:su2-level-four-conformal-embedding",
  title: "Proof: why level four: the conformal embedding into SU(3) at level one",
  uses: ["prop:su2-level-four-conformal-embedding", "meqou-geometry-and-mass:prop:commutative-algebras-away-from-roots"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Lean, FlavourLevelFourConformal.lean: dynkin_half_and_one and dynkin_three_dim compute the indices, conformal_iff_level_one and central_charge_two the level-one comparison, index_one_never_conformal excludes index one; twist_sq_gt_one, dim_L4_gt_five and no_real_D4_condensation are the real-q part over any strictly ordered commutative ring. The statement on algebras at real q: isIso_one_generic with isUnit_pow_sub_one_of_one_lt in HeckeTemperleyLieb/TLGenericCommAlgebra.lean." },
  ],
});
