import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ns-obstruction-computation",
  renamedFrom: ["prop:ns-obstruction-computation", "conj:ns-obstruction-computation"],
  title: "Local Euler-index and jet-divergence data at a collision locus",
  // rem:body-asymptotics-catalog dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // not cited in the statement or proof. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  uses: [
    "rem:ns-obstruction-tower",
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
  cites: ["hartshorne-1977"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 (relayed by swarm manager #2), verbatim option \"A Yes, one rule (Recommended)\" (\"The workers apply it. I check each text and land it on a green check, then show you a list of what changed.\"), approving milestone b9cj option 1 for this block: conjecture to remark. The formal equivalences 1-2 restated the four directional hypotheses and are removed; the vanishing of H^2 on a curve is cited (hartshorne-1977). The former Lean ref (MathlibContrib NsObstructionComputationContext) took the equivalences as class fields and is dropped. Pre-edit text in fsh-guts retired-text/b9cj-obstruction-remarks-helicity-2027-01-01." },
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body:
        "Re-scoped 2026-11-15 (owner decision, PR #7747, bean qou-lx8f): the previous text read: \"(governed by the perpetual obstruction mechanism, [QU-to-QOU](#thm:qu-to-qou) item 3).\"",
    },
  ],
});
