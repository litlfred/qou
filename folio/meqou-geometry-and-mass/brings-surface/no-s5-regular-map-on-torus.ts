import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:no-s5-regular-map-on-torus",
  title: "No regular map with automorphism group S5 lies on the torus",
  lean: { ref: "qou:QOU.BringsSurface.S5RegularMapTorus.no_S5_regular_map_on_torus" },
  uses: ["lem:s5-no-euclidean-generating-vector"],
  cites: ["farkas-kra1992"],
  tags: ["brings-surface", "regular-map", "symmetric-group", "torus", "euler-characteristic"],
  proofs: ["prf:no-s5-regular-map-on-torus"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-25",
      body: "KG backfill, bean `qou-6hun`. Lean, sorry-free, no axiom beyond Lean's standard three: `QOU/BringsSurface/S5RegularMapTorus.lean` (`no_S5_regular_map_on_torus`, with `regular_map_euler_zero_cases`). This is the one-dart-orbit case; the case of any number of dart orbits is [the least-genus bound](#prop:s5-free-hypermap-least-genus-four), which goes through voltage hypermaps instead of the coset model.",
    },
  ],
});
