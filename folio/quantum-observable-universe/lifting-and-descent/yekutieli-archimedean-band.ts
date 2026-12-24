import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:yekutieli-lifting-condition",
  label: "rem:yekutieli-archimedean-band",
  title: "Archimedean band of the gerbe extension",
  tags: ["archimedean", "gerbe", "yekutieli"],
  uses: ["ex:c-quantum-observable-universe"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "The vanishing on a closed surface is proved in the text and in Lean, in place of the exponential sequence, Dolbeault's theorem and Leray's comparison (Hartshorne, Ch. III, Ex. 4.11). Owner, 2026-12-24, card \"Merge all proof-for-citation text changes without separate cards?\": \"Yes, for all such changes\". Lean: `QOU.Transcendental.LiftingDescent.CechBand.holomorphic_pull_class_eq_one` (complex curve, cover of dimension two by sets inside charts, continuous logarithms on triple intersections, class trivial after shrinking), `holomorphic_cechClass_eq_one` (compact curve, trivial in the colimit over all covers), and `MathlibExt.Dbar.exists_dbar_eq` (the inhomogeneous Cauchy-Riemann equation with compact support). For the covering by open stars, the conditions on the intersections and the logarithms are proved in `star_band_unobstructed`. Not in Lean: that a closed surface has a triangulation with every open star in a chart." },
    { kind: "status", date: "2026-12-23", body: "Owner, 2026-12-23, card \"Restate the lifting proposition so that every part is proved?\": \"Split it into two theorems\". The paragraph on closed surfaces comes from `prop:yekutieli-lifting`, where it was a cited part of the statement." },
  ],
});
