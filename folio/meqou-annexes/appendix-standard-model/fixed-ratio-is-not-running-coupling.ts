import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fixed-ratio-is-not-running-coupling",
  title: "A number without a scale cannot equal a running coupling; the scale Λ can be a single number",
  lean: { ref: "qou:QOU.EightfoldWay.QuarkMassExtractionGatesAndStrongCouplingScaleReframing.static_trace_ratio_cannot_equal_running_alpha_s" },
  proofs: ["prf:fixed-ratio-is-not-running-coupling"],
  uses: ["meqou-geometry-and-mass:prop:affine-scale-invariance-no-go", "prose:sm-params-strong-coupling"],
  cites: ["gross-wilczek1973", "politzer1973"],
  tags: ["standard-model", "strong-coupling", "renormalisation-group", "lambda-qcd"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 9). Covers Section 3 of QuarkMassExtractionGatesAndStrongCouplingScaleReframing. Su3ConfinementScaleExtractionPremise has no instance. The two three-strand partition identities of that section are the x = 1 case of the weighted character sums in prop:vertex-sum-is-weighted-character-sum (cluster 8). Sorry-free." },
  ],
});
