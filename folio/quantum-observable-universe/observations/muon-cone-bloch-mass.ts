import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:muon-cone-bloch-mass",
  title: "The cone-sum Bloch mass satisfies the pre-archimedean lepton relation",
  lean: { ref: "qou:QOU.MassTheory.MuonRelation.coneBlochMass_relation" },
  uses: [
    "prop:muon-lepton-relation-pre-archimedean",
    "rem:hbar-square-cone-jackson",
    "rem:vol41-from-connector",
  ],
  tags: ["muon", "cal-q", "bloch-group", "pre-archimedean", "ring-first", "punctured-torus-bundle"],
  proofs: ["prf:muon-cone-bloch-mass"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "Owner card 2026-12-15, \"Cone-sum Bloch mass, as a theorem\" (thread \"Restate the muon premise pre-archimedean\"). Lean `QOU/MassTheory/MuonConeBlochMass.lean`: lean-direct exit 0, sorry-free, axioms propext, Classical.choice, Quot.sound. The identification of the muon mass with the cone-sum Bloch mass stays the hypothesis (conj:muon-lepton-relation); the muon row stays Conditional. Bean qou-sd9s.",
    },
  ],
});
