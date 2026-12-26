import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-weierstrass-point-orbits",
  title: "The sixty points of Bring's curve fixed by a transposition, and their orbits",
  lean: { ref: "qou:QOU.EightfoldWay.StateSumLatticeGaugeFrobeniusAndBringWeierstrass.bring_weierstrass_60_constructive_subgroup_orbits" },
  proofs: ["prf:bring-weierstrass-point-orbits"],
  uses: ["rem:brings-curve"],
  cites: ["edge1978"],
  tags: ["brings-surface", "weierstrass-points", "symmetric-group", "orbits"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Section 3 of StateSumLatticeGaugeFrobeniusAndBringWeierstrass. BringWeierstrassFermionOrbitPremise has no declared instance. Sorry-free; the orbit counts are by decide." },
  ],
});
