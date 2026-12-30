import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-theta-characteristic-orbits",
  title: "The odd and even theta characteristics of Bring's curve under S5",
  lean: { ref: "qou:QOU.BringsSurface.ThetaOrbits.theta_orbits_every_item" },
  proofs: ["prf:bring-theta-characteristic-orbits"],
  uses: ["prop:bring-h1-theta-model"],
  cites: ["braden-disney-hogg-2022"],
  tags: ["brings-surface", "theta-characteristics", "spin-structures", "symmetric-group", "orbits"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BringsSurface.ThetaOrbits.theta_orbits_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21249." },
    { kind: "status", date: "2026-12-27", body: "On the Riemann surface itself: `RiemannSurfaceField.bring_theta_orbits` (fourteen orbits, their sizes, and the dimensions 0 and 1) and `RiemannSurfaceField.bring_theta_count` (120 odd, 136 even). Not formalised: the correspondence between the elements of H and the theta characteristics." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Section 3 of GaugeHeckeGroupoidRgScaleAndBringTritangents. BringTritangentThreeBodyPremise has no instance. Sorry-free; finite check by decide." },
  ],
});
