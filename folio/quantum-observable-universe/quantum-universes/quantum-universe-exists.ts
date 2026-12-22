import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-universe-exists",
  title: "Existence of quantum universes (trivial witness)",
  lean: { ref: "qou:QOU.QuantumUniverse.exists_instance",
    validation: "not_checked",
  },
  uses: [
    "def:quantum-universe", "def:quantum-universe-model",
    "ex:rigid-monoidal-vect",
  ],
  proofs: ["prf:quantum-universe-exists"],
  tags: ["existence", "quantum-universe"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (issue #17303). Former wording: The Lean witness is" },
  ],
});
