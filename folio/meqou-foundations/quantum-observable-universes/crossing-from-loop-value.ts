import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:crossing-from-loop-value",
  title: "The loop value forces the crossing",
  proofs: ["prf:crossing-from-loop-value"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.crossing_from_loop_value",
    validation: "not_checked",
  },
  uses: [
    "def:snake-identity",
    "def:quantum-observable-universe",
    "prop:transcription-fibre-rank-two",
    "thm:kauffman-crossing",
    "thm:kauffman-fusion",
  ],
  cites: ["kauffman1987"],
  tags: ["fundamental-object", "braiding", "temperley-lieb", "loop-value"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Proved over any commutative ring. Lean: item 1 is crossing_from_loop_value (MathlibExt/RankTwoCrossing.lean, MathlibExt/QuantumSL2/CrossingFromLoop.lean), item 2 is crossing_of_quantumObservableUniverse, and the example is crossing_from_loop_value_needed (QOU/Core/QFaithfulObservableUniverseWitness.lean); there the grading group is the weight lattice, and V_0 has the weights (1, 0) and (-1, 0). The Lean structure of a quantum observable universe does not carry two-strand chirality, so it is a hypothesis there. The relation to a Hecke relation on the crossing is QOU.MassTheory.BridgeALoopValue.heckeCrossing_iff_loopScalar.",
    },
  ],
});
