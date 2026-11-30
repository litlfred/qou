import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mtower-network-reading",
  title: "The slot ratios as an electrical network",
  interprets: "prop:mtower-pairing-telescope",
  lean: { ref: "qou:MathlibExt.Electrical.Ladder.q_fixed_point", validation: "validated" },
  uses: ["prop:mtower-pairing-telescope", "rem:colour-tower-ladder"],
  tags: ["mass-tower", "electrical-network", "kron-reduction"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489); owner 2026-11-30 \"make sure written up in apper what is proeved/conjecrueded\"; claim table `computations/probes/mtower/f9_claim_table.md`. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. The identity for $1 - 1/R_k$ and the rank-one transfer are computed exactly (`computations/probes/mtower/f8_tower_network_probe.out.txt`); Lean is ruled (owner, 2026-11-30, \"Chain + C1 Lean\") and not yet done. The unknot fixed point is proved (`MathlibExt/Electrical/LadderContinuedFraction.lean`, `q_fixed_point`). The ⁴He numbers are a diagnostic against measured binding, not an input." },
  ],
});
