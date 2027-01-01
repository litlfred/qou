import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:yekutieli-lifting-condition",
  label: "rem:yekutieli-archimedean-band",
  title: "Archimedean band of the gerbe extension",
  tags: ["archimedean", "gerbe", "yekutieli"],
  uses: ["ex:c-quantum-observable-universe"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "The vanishing on a closed surface is proved in the text and in Lean, in place of the exponential sequence, Dolbeault's theorem and Leray's comparison (Hartshorne, Ch. III, Ex. 4.11). Owner, 2026-12-24, card \"Merge all proof-for-citation text changes without separate cards?\": \"Yes, for all such changes\". Lean: `QOU.Transcendental.LiftingDescent.CechBand.holomorphic_cechClass_eq_one` (compact complex curve, every open covering, trivial in the colimit over all coverings), from `MathlibExt.SurfaceCover.exists_refinement_with_logs`, `MathlibExt.SurfaceCover.exists_shrinking_order_three` (covering dimension at most two, by the brick tiling) and `MathlibExt.Dbar.exists_dbar_eq` (the inhomogeneous Cauchy-Riemann equation with compact support)." },
    { kind: "status", date: "2026-12-23", body: "Owner, 2026-12-23, card \"Restate the lifting proposition so that every part is proved?\": \"Split it into two theorems\". The paragraph on closed surfaces comes from `prop:yekutieli-lifting`, where it was a cited part of the statement." },
  ],
});
