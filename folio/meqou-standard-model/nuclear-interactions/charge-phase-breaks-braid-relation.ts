import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:charge-phase-breaks-braid-relation",
  title: "A charge phase on the strands breaks the braid relation",
  lean: { ref: "qou:QOU.QBeta.ChargePhaseYangBaxterObstruction.ybe_forces" },
  proofs: ["prf:charge-phase-breaks-braid-relation"],
  uses: ["meqou-foundations:prop:jimbo-braiding-commutes-with-coproducts"],
  cites: ["jimbo1986"],
  tags: ["coulomb", "yang-baxter", "braiding", "quark-charge"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-v1a8, braids and chains cluster). Lean, sorry-free, in `ChargePhaseYangBaxterObstruction`: `ybe_entry` (the entry, over any commutative ring), `ybe_forces` (the statement), `charge_phase_trivial` (the reading for real t > 0 and q > 1). The case |t| = 1, the condition on c and the converse are not in Lean; the converse was checked with computer algebra on all 64 entries." },
  ],
});
