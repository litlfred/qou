import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:uniform-ball-against-separated-charges",
  title: "A uniformly charged ball against separated point charges",
  lean: { ref: "qou:QOU.Nuclear.UniformSphereVersusSites.uniform_ball_every_item" },
  proofs: ["prf:uniform-ball-against-separated-charges"],
  uses: ["conj:uniform-sphere-fcc-charge"],
  tags: ["coulomb", "fcc-lattice", "nuclear-radius"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.UniformSphereVersusSites.uniform_ball_every_item (QOU/Nuclear/UniformSphereEveryItem.lean); before, it named sphere_gt_sites only. Of the circle constant the theorem uses only that it lies between 3.14 and 3.15; the pair sum is taken over ordered pairs, which doubles both sides. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, FCC cluster). Lean, sorry-free: `UniformSphereVersusSites.sphere_gt_sites` (a) and `sites_gt_sphere_of_eleven` (b), over any linearly ordered commutative ring, with p in place of pi and the bounds 157/50 < p in (a) and 0 < p < 63/20 in (b), and s in place of the square root of 2. In Lean the left side of (a) is the sum over ordered pairs and the inverse distances enter as numbers V with r V <= 1; the radius bounds are `radius_lt` and `lt_radius`, the estimate of the sum is `sites_le`." },
  ],
});
