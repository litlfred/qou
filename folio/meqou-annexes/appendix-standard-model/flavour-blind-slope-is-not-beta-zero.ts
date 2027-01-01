import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:flavour-blind-slope-is-not-beta-zero",
  title: "A slope that does not see the number of flavours is not the one-loop beta coefficient",
  lean: { ref: "qou:QOU.EightfoldWay.GaugeHeckeGroupoidRgScaleAndBringTritangents.not_renormalisationScaleVariablePremise_of_nf_blind" },
  proofs: ["prf:flavour-blind-slope-is-not-beta-zero"],
  uses: ["meqou-geometry-and-mass:prop:parameter-blind-linear-slope-no-go", "prop:exact-two-loop-qcd-upward-compression"],
  cites: ["gross-wilczek1973", "politzer1973"],
  tags: ["standard-model", "renormalisation-group", "beta-function", "jucys-murphy", "no-go"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Section 2 of GaugeHeckeGroupoidRgScaleAndBringTritangents. RenormalisationScaleVariablePremise has no instance. Sorry-free; CommRing, strictly ordered where a sign is claimed." },
  ],
});
