import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-weierstrass-point-orbits",
  title: "The sixty points of Bring's curve fixed by a transposition, and their orbits",
  lean: { ref: "qou:QOU.EightfoldWay.StateSumLatticeGaugeFrobeniusAndBringWeierstrass.bring_weierstrass_60_constructive_subgroup_orbits" },
  proofs: ["prf:bring-weierstrass-point-orbits"],
  uses: ["rem:brings-curve", "prop:bring-holomorphic-differentials"],
  cites: ["edge1978", "reyescarocca2022"],
  tags: ["brings-surface", "weierstrass-points", "symmetric-group", "orbits"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "On the Riemann surface itself: `RiemannSurfaceField.bring_weierstrass` (the Weierstrass points are the sixty permutations of (1, 1, a, b, c), and the biholomorphic maps permute them transitively). That every weight is 1 is part of `CompactSurface.reyesCaroccaThm2`; the total weight is `RiemannRoch.exists_weierstrass_finset`. The action of a transposition on the holomorphic differentials is part of `RiemannSurfaceField.bring_forms_representation`." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Section 3 of StateSumLatticeGaugeFrobeniusAndBringWeierstrass. BringWeierstrassFermionOrbitPremise has no declared instance. Sorry-free; the orbit counts are by decide." },
  ],
});
