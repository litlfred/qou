import { remark } from "../../schema/builders";

export default remark({
  label: "rem:causal-writhe-and-tarski-decidability",
  title: "Causal writhe well-foundedness, homogeneous Lawvere cuts, and finite-birthday Tarski decidability",
  lean: {
    ref: "qou:QOU.Core.NoClosedCausalChains",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Rung 0 foundation wiring QOU.Core.NoClosedCausalChains (not_closedChainAt_of_wellFounded, not_closedChainAt_tick, braid_no_closedChainAt vs closedChainAt_of_sq_eq_one; bean qou-4nlc), QOU.Core.TarskiSign (bean qou-rc4t), QOU.Core.StagedSurrealLawvereCut (no_hom_w0_to_w2), and QOU.Core.HomogeneousLawvereEudoxusSurreal (HomogeneousCut, WithinScale, ContainsRatio separating x from x + eps prior to Eudoxus O(1) quotient).",
    },
  ],
  uses: [
    "quantum-observable-universe:rem:no-goedel-closed-chains",
    "quantum-observable-universe:prop:tarski-sign-decision-depth",
    "quantum-observable-universe:thm:staged-surreal-lawvere-cuts",
  ],
  cites: ["conway1976", "gonshor1986", "tarski1951"],
  tags: ["causal-order", "writhe", "tarski-decidability", "lawvere-cuts", "surreal-birthday", "rung-0"],
});
