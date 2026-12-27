import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-haar-positive",
  title: "Positivity of the Haar functional of O_q(SU(2)) over an ordered field",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.haarState_star_mul_self_nonneg" },
  uses: ["prop:oq-su2-haar-functional"],
  cites: ["woronowicz1987", "klimyk-schmudgen1997"],
  tags: ["quantum-su2", "haar-state", "positivity", "sum-of-squares", "pick-kernel"],
  proofs: ["prf:oq-su2-haar-positive"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-gr5j`. Lean, sorry-free, over any linearly ordered field: `CompactQuantumMetrics/OqSU2HaarPositivity.lean` (`monoMap_cyclic`, `star_mono_mul_mono`, `haarState_star_mono_mul_ne`, `haarState_normSq`, `gram_isWSOS`, `haarState_star_mul_self_nonneg_of_lt_one`, `isOqSU2Quadruple_inv`, `invHom_compactStar`, `haarMoment_inv`, `haarState_invHom`, `haarState_star_mul_self_nonneg`), with the moment kernels of `HaarMomentKernel.lean` (`GV_closed`, `GW_closed`, `isWSOS_qPick`) and the star of `OqSU2Star.lean`. Not established: faithfulness (`h(x^*x) = 0 ⇒ x = 0`, which needs PBW independence) and the case `q = 1`.",
    },
  ],
});
