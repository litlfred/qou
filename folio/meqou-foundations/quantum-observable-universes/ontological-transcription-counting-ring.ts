import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:ontological-transcription-counting-ring",
  title:
    "Aether transcription into counting rings: base-change naturality and counting towers",
  tags: [
    "aether",
    "transcription-functor",
    "ground-ring",
    "constructive-mathematics",
    "observational-accuracy",
    "lawvere-cuts",
  ],
  lean: {
    ref: "qou:QOU.Core.OntologicalTranscriptionAndCountingTower.ontological_transcription_naturality_and_towers",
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
    "ex:dyadic-and-jet-blindness",
  ],
  proofs: ["prf:ontological-transcription-counting-ring"],
  cites: ["lusztig1993", "lawvere1973", "habiro2008"],
  authorNotes: [
    { kind: "note", date: "2026-12-29", body: "Split under the owner card of 2026-12-29 (\"All 8, one PR, record reviews\"; RT-3 rank 3, bean qou-da6d). This label keeps old items 1 (base-change naturality) and 3 (counting towers); `lean.ref` moved to `ontological_transcription_naturality_and_towers` (lean-direct exit 0, standard axioms). Old item 2 is `ex:dyadic-and-jet-blindness`; the bracket-disjointness clause of old item 4 is `cor:accuracy-brackets-separate-classes`; width monotonicity and benchmark exclusion are one sentence in that corollary; vacuum faithfulness is `rem:quantum-universe-vacuum-transcription-faithful`. The bundled `ontological_transcription_counting_ring` stays in the library." },
    { kind: "note", date: "2026-12-08", body: "The Lean reference ontological_transcription_counting_ring is a conjunction with one conjunct per item: item 1 (naturality, the base-change surjection of quotient models, vacuum faithfulness), item 2 (dyadic and jet blindness), item 3 (monotone contraction, permanent separation, surjectivity, functoriality and non-injectivity of the coarse-graining maps, strict refinement of the dyadic and jet towers) and item 4 (width monotonicity, benchmark exclusion, bracket disjointness and distinct classes)." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Bean `qou-ontr`: formalizes the ontological bridge from an opaque physical aether `A` into undetermined commutative counting rings `R` via `QOU.Core.OntologicalTranscriptionAndCountingTower` (`AetherProcess`, `transcribe`, `transcription_naturality`, `quantumUniverseVacuum_faithful`, `IndistinguishableIn`, `PhysicalModelIn`, `dyadic_blind_at_k_resolved_at_succ`, `jet_blind_at_N_resolved_at_succ`, `habiro_unknot_and_fourOne_jet_thresholds`, `ConstructiveCountingTower.indistinguishable_antitone`, `ConstructiveCountingTower.distinguishable_mono`, `excludesBenchmark_mono`, and `ObservableAccuracyTower.distinguishable_of_intervalsSeparatedAt`).",
    },
  ],
});
