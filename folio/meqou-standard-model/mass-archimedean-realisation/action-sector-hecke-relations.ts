import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:action-sector-hecke-relations",
  proofs: ["prf:action-sector-hecke-relations"],
  title: "Hecke relations on the $n$-body sector of the action",
  lean: { ref: "qou:QOU.MassTheory.BridgeATensorPowerSector.sector", validation: "not_checked" },
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "def:bridge-a-factorizable-action",
    "meqou-foundations:thm:crossing-from-loop-value",
  ],
  tags: ["hecke-quadratic", "monodromy", "braiding"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New: the part of conj:bridge-a-factorizable-action that is a theorem. The example with loop value -2 is QOU.MassTheory.BridgeAFactorizableDischarge.qou_bridge_a_irreducible_obstructions. (owner card tap 2027-01-02 15:48:21Z, \"Yes, all four and the pull request\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM5aHWVJ8GyTSqefnXKmRzDP; verdicts in docs/audits/2027-01-02-six-open-archimedean-conjectures.md). No number changed." },
  ],
});
