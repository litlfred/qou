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
    ref: "qou:QOU.Core.OntologicalTranscriptionAndCountingTower.ontological_transcription_counting_ring",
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
  uses: ["prop:vacuum-monoid", 
    "def:quantum-universe", "def:quantum-universe-model",
    "def:quantum-observable-universe",
    "def:aether-parameter",
    "rem:q-generic-ground-ring",
  ],
  proofs: ["prf:ontological-transcription-counting-ring"],
  cites: ["lusztig1993", "lawvere1973", "habiro2008"],
  authorNotes: [
    { kind: "note", date: "2026-12-08", body: "The Lean reference ontological_transcription_counting_ring is a conjunction with one conjunct per item: item 1 (naturality, the base-change surjection of quotient models, vacuum faithfulness), item 2 (dyadic and jet blindness), item 3 (monotone contraction, permanent separation, surjectivity, functoriality and non-injectivity of the coarse-graining maps, strict refinement of the dyadic and jet towers) and item 4 (width monotonicity, benchmark exclusion, bracket disjointness and distinct classes)." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Bean `qou-ontr`: formalizes the ontological bridge from an opaque physical aether `A` into undetermined commutative counting rings `R` via `QOU.Core.OntologicalTranscriptionAndCountingTower` (`AetherProcess`, `transcribe`, `transcription_naturality`, `quantumUniverseVacuum_faithful`, `IndistinguishableIn`, `PhysicalModelIn`, `dyadic_blind_at_k_resolved_at_succ`, `jet_blind_at_N_resolved_at_succ`, `habiro_unknot_and_fourOne_jet_thresholds`, `ConstructiveCountingTower.indistinguishable_antitone`, `ConstructiveCountingTower.distinguishable_mono`, `excludesBenchmark_mono`, and `ObservableAccuracyTower.distinguishable_of_intervalsSeparatedAt`).",
    },
  ],
});
