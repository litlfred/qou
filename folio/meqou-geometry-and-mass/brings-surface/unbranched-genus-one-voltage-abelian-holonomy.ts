import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:unbranched-genus-one-voltage-abelian-holonomy",
  title: "An unbranched voltage hypermap over a base of genus at most one has abelian holonomy",
  lean: { ref: "qou:VoltageGraph.Sys.isComm_hol_of_genusLe_one" },
  cites: ["gross-tucker1987", "hatcher2002", "farkas-kra1992"],
  tags: ["brings-surface", "hypermap", "voltage-graph", "holonomy", "torus"],
  proofs: ["prf:unbranched-genus-one-voltage-abelian-holonomy"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-25",
      body: "KG backfill, bean `qou-6hun`. Lean, sorry-free, no axiom beyond Lean's standard three: `MathlibExt/VoltageTorus.lean` (`VoltageGraph.Sys.isComm_hol_of_genusLe_one`, with `isComm_step`, `isComm_handle`, `isComm_join`). It discharges the class `TorusHolonomyAbelian` of `QOU/BringsSurface/S5TorusConditional.lean`; the instance is in `S5TorusUnconditional.lean`. This is the torus half of the genus-one exclusion in [the least-genus bound](#prop:s5-free-hypermap-least-genus-four).",
    },
  ],
});
