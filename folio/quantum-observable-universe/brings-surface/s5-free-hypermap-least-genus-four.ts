import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:s5-free-hypermap-least-genus-four",
  title: "A connected free S5-hypermap has genus at least four",
  lean: { ref: "qou:QOU.BringsSurface.S5MapLeastGenus.s5_free_hypermap_least_genus_four" },
  cites: ["farkas-kra1992", "broughton1991"],
  tags: ["brings-surface", "hypermap", "riemann-hurwitz", "symmetric-group", "least-genus"],
  proofs: ["prf:s5-free-hypermap-least-genus-four"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-25",
      body: "KG backfill, bean `qou-6hun`. Lean, sorry-free, no axiom beyond Lean's standard three: `QOU/BringsSurface/S5MapLeastGenus.lean` (`s5_free_hypermap_least_genus_four`), resting on `S5TorusUnconditional.s5_voltage_least_genus_four_unconditional`, `S5HypermapGenus.egv_of_planar_genus_one`, `S5EuclideanSignatures` and `BraidKnotOctonion/S5StrongSymmetricGenus.lean`. Step 5 of the $\\chi = -6$ chain uses this bound. The passage from a Riemann surface with an $S_5$-action to a hypermap is not part of the statement.",
    },
  ],
});
