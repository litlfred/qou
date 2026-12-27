import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:uniform-ball-against-separated-charges",
  title: "A uniformly charged ball against separated point charges",
  lean: { ref: "qou:QOU.Nuclear.UniformSphereVersusSites.sphere_gt_sites" },
  proofs: ["prf:uniform-ball-against-separated-charges"],
  uses: ["conj:uniform-sphere-fcc-charge"],
  tags: ["coulomb", "fcc-lattice", "nuclear-radius"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, FCC cluster). Lean, sorry-free: `UniformSphereVersusSites.sphere_gt_sites` (a) and `sites_gt_sphere_of_eleven` (b), over any linearly ordered commutative ring, with p in place of pi and the bounds 157/50 < p in (a) and 0 < p < 63/20 in (b), and s in place of the square root of 2. In Lean the left side of (a) is the sum over ordered pairs and the inverse distances enter as numbers V with r V <= 1; the radius bounds are `radius_lt` and `lt_radius`, the estimate of the sum is `sites_le`." },
  ],
});
