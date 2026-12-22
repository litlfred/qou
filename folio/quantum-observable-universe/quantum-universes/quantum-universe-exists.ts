import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "A non-trivial witness is proved (bean qou-tbas): `QOU.QuantumUniverse.exists_with_nontrivial` adds the group algebra $R[G]$ as aether object, against the full model structure `QUModel` with its Hopf, Haar, frame and causal axioms (`QOU/Core/GroupAlgebraQuantumUniverse.lean`). The scope sentence and the narrower title of the same day are no longer needed." },
  ],
  label: "prop:quantum-universe-exists",
  title: "Existence of quantum universes",
  lean: { ref: "qou:QOU.QuantumUniverse.exists_with_nontrivial",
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
