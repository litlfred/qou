import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hyperbolic-volume-form-rank-arithmetic",
  title: "A degree-three form on a real three-manifold is not a complex rank-three object: the arithmetic",
  lean: { ref: "qou:QOU.Eightfold.HyperbolicVolumeFormType.degree_three_but_real_rank_three" },
  uses: ["prop:contact-distribution-rank-arithmetic"],
  tags: ["q-geometry", "hyperbolic-volume", "volume-form", "no-go", "arithmetic"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 7). Covers HyperbolicVolumeFormType. The geometry is in the definitions (`realRank_of_complexRank n = 2n`, `extPowerDim m k = choose m k`); the theorems are `decide`/`omega` facts. Hyperbolicity of the knot complement, non-hyperbolicity of S^3, Mostow rigidity and Vol(4_1) are not in Lean. Sorry-free; base ring: none, arithmetic in ℕ." },
  ],
});
