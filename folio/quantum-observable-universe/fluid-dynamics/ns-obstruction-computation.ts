import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:ns-obstruction-computation",
  renamedFrom: ["prop:ns-obstruction-computation"],
  lean: { ref: "qou:QOU.FluidDynamics.ns_obstruction_computation", validation: "not_checked" },
  title:
    "Conditional decomposition of local Euler-index and jet-divergence terms at a collision locus",
  // rem:body-asymptotics-catalog dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // not cited in the statement or proof. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  uses: [
    "conj:ns-obstruction-tower",
    // conj:levi-degeneracy removed (2026-06-08 §3b): the Euler-class / jet-divergence
    // computation is unconditional; Levi-degeneracy is the scenario it illustrates.
  ],
  tags: [
    "computation",
    "obstruction",
    "descartes",
    "euler-characteristic",
    "brings-surface",
  ],
  authorNotes: [
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body:
        "Re-scoped 2026-11-15 (owner decision, PR #7747, bean qou-lx8f): the previous text read: \"(governed by the perpetual obstruction mechanism, [QU-to-QOU](#thm:qu-to-qou) item 3).\"",
    },
  ],
});
