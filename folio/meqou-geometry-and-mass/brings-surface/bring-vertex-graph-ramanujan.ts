import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-vertex-graph-ramanujan",
  title: "The Bring vertex graph is Ramanujan",
  lean: { ref: "qou:QOU.Brings.GraphRamanujan.ramanujan" },
  cites: ["lubotzky-phillips-sarnak1988", "ihara1966", "bass1992"],
  tags: ["brings-surface", "regular-map", "ramanujan-graph", "ihara-zeta", "graph-spectrum"],
  uses: ["prop:ihara-bass-formula"],
  proofs: ["prf:bring-vertex-graph-ramanujan"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-25",
      body: "KG backfill, bean `qou-6hun`. Lean, sorry-free, no axiom beyond Lean's standard three: `QOU/BringsSurface/BringGraphRamanujan.lean` (`adj_annihilator`, `key`, `eigen_mean_zero`, `eigen_four_const`, `ramanujan`, `ihara_factor_rh`, `ihara_rh`). The Ihara–Bass determinant formula, which turns the factors into the Ihara zeta function, is now `prop:ihara-bass-formula` (2026-12-26, `MathlibExt/IharaBass/Basic.lean`); the walk counts `walk_one`–`walk_five` agree with it up to length 5.",
    },
  ],
});
