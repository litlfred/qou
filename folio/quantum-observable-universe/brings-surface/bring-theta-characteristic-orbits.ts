import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-theta-characteristic-orbits",
  title: "The odd and even theta characteristics of Bring's curve under S5",
  lean: { ref: "qou:QOU.EightfoldWay.GaugeHeckeGroupoidRgScaleAndBringTritangents.bring_odd_tritangent_orbits_bdh" },
  proofs: ["prf:bring-theta-characteristic-orbits"],
  uses: ["prop:bring-h1-theta-model"],
  cites: ["braden-disney-hogg-2022"],
  tags: ["brings-surface", "theta-characteristics", "spin-structures", "symmetric-group", "orbits"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Section 3 of GaugeHeckeGroupoidRgScaleAndBringTritangents. BringTritangentThreeBodyPremise has no instance. Sorry-free; finite check by decide." },
  ],
});
