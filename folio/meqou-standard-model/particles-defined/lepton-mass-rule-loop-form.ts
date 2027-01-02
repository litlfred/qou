import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-mass-rule-loop-form",
  title: "The lepton mass rule in the vacuum ring: $\\hbar^2$ is the loop's departure from 2",
  lean: { ref: "qou:QOU.MassTheory.MuonRelation.lepton_mass_rule_loop_form", validation: "leanok" },
  uses: [
    "meqou-foundations:cor:vacuum-ring",
    "meqou-foundations:prop:loop-parameter-lift",
    "prop:muon-lepton-relation-pre-archimedean",
    "prop:muon-cone-bloch-mass",
  ],
  tags: ["muon", "vacuum-ring", "cup-cap", "bloch-group", "pre-archimedean", "ring-first"],
  proofs: ["prf:lepton-mass-rule-loop-form"],
  authorNotes: [
    { kind: "note", date: "2026-12-18", body: "Loop-value convention changed to d = q + q^{-1} (owner tap 2026-12-18 23:21Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMYYFwCFxy5F6XQAvLppCdJa, \"Yes, all four, one PR each\"): the quadratic is now t^2 - d t + 1 and the classical branch point is d = 2. Earlier notes use the old Kauffman sign d = -(q + q^{-1})." },
    {
      kind: "status",
      date: "2026-12-15",
      body: "Owner asked 2026-12-15 \"can we write that rule in terms of cap/cup/vacuum ring?\" and \"lean prove all you can\" (thread \"Restate the muon premise pre-archimedean\"). Lean `QOU/MassTheory/MassRuleVacuumLoop.lean`: lean-direct exit 0, sorry-free, axioms propext, Classical.choice, Quot.sound. A restatement only: the identification of the muon mass with the cone-sum Bloch mass stays the hypothesis of conj:muon-lepton-relation.",
    },
  ],
});
