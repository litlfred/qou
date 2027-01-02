import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-universal-frame",
  title: "$\\mathcal{O}_q(\\mathrm{SU}(2))$ is the aether of its comodules",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.Transmutation.strand_facts",
    validation: "leanok",
  },
  uses: ["def:universal-frame", "prop:strands-determine-aether", "thm:comodule-universe", "prop:haar-pairing-time", "def:categorical-time", "prop:haar-integral-facts", "def:quantum-universe", "def:quantum-observable-universe"],
  cites: ["majid1995", "lyubashenko1995"],
  proofs: ["prf:oq-su2-universal-frame"],
  tags: ["frame", "coend", "quantum-group", "transmutation", "time-operator"],
  authorNotes: [
    { kind: "note", date: "2026-12-29", body: "The quantum universe of thm:comodule-universe is determined by the braided category of comodules alone. Lean: CompactQuantumMetrics/OqSU2UniversalFrame.lean (bS_injective, bS_surjective, rightUniversal, frame_universal, frame_tensor) and OqSU2StrandUniverse.lean (coact_shift, time_moves, strandUniverse, strand_facts); every commutative ring, every unit s, standard axioms only." },
  ],
});
