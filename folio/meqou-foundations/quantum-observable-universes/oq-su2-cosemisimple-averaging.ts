import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-cosemisimple-averaging",
  title: "Averaging with an invariant functional: every finite free corepresentation of O_q(SU(2)) is a summand of tensor powers",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.exists_tpowSum_summand" },
  uses: ["prop:oq-su2-haar-functional"],
  cites: ["larson-sweedler1969", "sweedler1969", "klimyk-schmudgen1997"],
  tags: ["quantum-su2", "haar-state", "cosemisimple", "corepresentation", "ring-first"],
  proofs: ["prf:oq-su2-cosemisimple-averaging"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-gr5j`. Lean, sorry-free, over any commutative ring: `CompactQuantumMetrics/OqSU2HaarBiinvariant.lean` (`antipodeOp`, `antipode`, `sL_coprod`, `sR_coprod`, `IsCorep.antipode_mul`, `IsCorep.mul_antipode`, `avg`, `avg_isCoMap`, `avg_comp`, `avg_id`, `mem_span_words`, `proj0_avgArr`, `exists_tpowSum_summand`); the Haar instance is `exists_tpowSum_summand_haar` with `haarState_biinvariant`. Not proved: comodules that are not finite free, uniqueness of the decomposition, identification of the summands with the V_n.",
    },
  ],
});
