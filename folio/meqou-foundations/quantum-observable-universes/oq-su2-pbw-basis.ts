import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-pbw-basis",
  title: "PBW basis of O_q(SU(2)) over any commutative ring",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.pbw_basis_statement" },
  uses: ["def:quantum-gauge-group"],
  cites: ["klimyk-schmudgen1997", "woronowicz1987-twisted-su2"],
  tags: ["quantum-su2", "pbw-basis", "ring-first"],
  proofs: ["prf:oq-su2-pbw-basis"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-gr5j`. Lean, sorry-free, over any commutative ring and any unit q: `CompactQuantumMetrics/OqSU2PBW.lean` (`alpha_mul_delta_pow_succ`, `delta_mul_alpha_pow_succ`, `mul_mem_monoSpan_of`, `pbwMono_span`, `monoRep_pbwMono`, `pbwMono_linearIndependent`, `pbwBasis`, `monoRep_faithful`), with the model representation of `OqSU2HaarState.lean`; bundled as `pbw_basis_statement` in `OqSU2StructureStatements.lean`.",
    },
  ],
});
