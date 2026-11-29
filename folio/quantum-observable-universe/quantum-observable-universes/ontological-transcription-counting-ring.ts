import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:ontological-transcription-counting-ring",
  title:
    "Aether transcription into counting rings and monotonic observational refinement",
  tags: [
    "aether",
    "transcription-functor",
    "ground-ring",
    "constructive-mathematics",
    "observational-accuracy",
    "lawvere-cuts",
  ],
  lean: {
    ref: "qou:QOU.Core.OntologicalTranscriptionAndCountingTower.ConstructiveCountingTower.distinguishable_mono",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    script:
      "computations/probes/ontological_transcription_counting_tower_probe.py",
    witness:
      "computations/probes/ontological-transcription-counting-tower-probe.witness.json",
    status: "verified",
  },
  uses: [
    "def:quantum-universe",
    "def:quantum-observable-universe",
    "def:aether-parameter",
    "rem:q-generic-ground-ring",
  ],
  proofs: ["prf:ontological-transcription-counting-ring"],
  cites: ["lusztig1993", "lawvere1973", "habiro2008"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration ConstructiveCountingTower.distinguishable_mono proves that distinguishability at stage $M$ persists at every stage $N \\ge M$; this is one clause of item 3, and items 1, 2 and 4 together with the remaining clauses of item 3 are not reached from this reference." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Bean `qou-ontr`: formalizes the ontological bridge from an opaque physical aether `A` into undetermined commutative counting rings `R` via `QOU.Core.OntologicalTranscriptionAndCountingTower` (`AetherProcess`, `transcribe`, `transcription_naturality`, `quantumUniverseVacuum_faithful`, `IndistinguishableIn`, `PhysicalModelIn`, `dyadic_blind_at_k_resolved_at_succ`, `jet_blind_at_N_resolved_at_succ`, `habiro_unknot_and_fourOne_jet_thresholds`, `ConstructiveCountingTower.indistinguishable_antitone`, `ConstructiveCountingTower.distinguishable_mono`, `excludesBenchmark_mono`, and `ObservableAccuracyTower.distinguishable_of_intervalsSeparatedAt`).",
    },
  ],
});
