import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Lean: `model R G` is now a UniverseModel whose base is `strandUniverse R G`; the statement also gives the invariant integral with ∫1 = 1." },
    { kind: "status", date: "2026-12-29", body: "The example is now the G-graded modules, G abelian, with aether R[G]: `QOU.QuantumUniverse.exists_strand_universe`, from `CompactQuantumMetrics/GradedModulesQuantumUniverse.lean`. It replaces the group algebra on ungraded modules, whose frame x ↦ 1 ⊗ x is not universal (the universal frame of R-Mod is R). That model still satisfies the conditions of a quantum universe with a chosen frame: `QOU.QuantumUniverse.exists_three_axioms`." },
    { kind: "status", date: "2026-12-29", body: "Lean now proves the three axioms for the group algebra and identifies the pair (C, A) with that of the QUModel: `QOU.QuantumUniverse.exists_three_axioms`, from `QOU/Core/QuantumUniverseThreeAxioms.lean`." },
    { kind: "status", date: "2026-12-22", body: "A non-trivial witness is proved (bean qou-tbas): `QOU.QuantumUniverse.exists_with_nontrivial` adds the group algebra $R[G]$ as aether object, against the full model structure `QUModel` with its Hopf, Haar, frame and causal axioms (`QOU/Core/GroupAlgebraQuantumUniverse.lean`). The scope sentence and the narrower title of the same day are no longer needed." },
  ],
  label: "prop:quantum-universe-exists",
  title: "Existence of quantum universes",
  lean: { ref: "qou:QOU.QuantumUniverse.exists_strand_universe",
    validation: "not_checked",
  },
  uses: [
    "def:quantum-universe", "def:universal-frame", "def:quantum-universe-model",
  ],
  proofs: ["prf:quantum-universe-exists"],
  foreshadows: ["prop:oq-su2-universal-frame"],
  tags: ["existence", "quantum-universe"],
});
