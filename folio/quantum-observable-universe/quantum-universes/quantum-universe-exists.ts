import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Lean now proves the three axioms for the group algebra and identifies the pair (C, A) with that of the QUModel: `QOU.QuantumUniverse.exists_three_axioms`, from `QOU/Core/QuantumUniverseThreeAxioms.lean`." },
    { kind: "status", date: "2026-12-22", body: "A non-trivial witness is proved (bean qou-tbas): `QOU.QuantumUniverse.exists_with_nontrivial` adds the group algebra $R[G]$ as aether object, against the full model structure `QUModel` with its Hopf, Haar, frame and causal axioms (`QOU/Core/GroupAlgebraQuantumUniverse.lean`). The scope sentence and the narrower title of the same day are no longer needed." },
  ],
  label: "prop:quantum-universe-exists",
  title: "Existence of quantum universes",
  lean: { ref: "qou:QOU.QuantumUniverse.exists_three_axioms",
    validation: "not_checked",
  },
  uses: [
    "def:quantum-universe", "def:quantum-universe-model",
    "ex:rigid-monoidal-vect",
  ],
  proofs: ["prf:quantum-universe-exists"],
  foreshadows: ["prop:haar-pairing-time"],
  tags: ["existence", "quantum-universe"],
});
