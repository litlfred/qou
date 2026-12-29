import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-haar-functional",
  title: "The Haar functional of O_q(SU(2)) over a ring: moments, torus invariance and modularity",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.haar_functional_statement" },
  uses: ["prop:haar-modular-automorphism-pivotal"],
  cites: ["woronowicz1987", "koornwinder1989", "klimyk-schmudgen1997"],
  tags: ["quantum-su2", "haar-state", "modular-automorphism", "ring-first"],
  proofs: ["prf:oq-su2-haar-functional"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-gr5j`. Lean, sorry-free, over any commutative ring: `CompactQuantumMetrics/OqSU2HaarState.lean` (`mA`–`mG`, `monoQuad`, `monoRep`, `torusDiag`, `monoRep_torus`, `zeroWeightFunctional`, `zeroWeightFunctional_torus`, `rA`–`rG`, `modular_of_gen`, `zeroWeightFunctional_modular`, `haarMomentUnits_modular`), `HaarMomentKernel.lean` (`haarMoment`, `haarState`, `haarState_modular`), `OqSU2HaarPositivity.lean` (`haarState_zeta_pow`), bundled as `haar_functional_statement` in `OqSU2HaarStatements.lean`. Invariance under the full coproduct is a separate result (`haarState_biinvariant`, from `QOU/FluidDynamics/q_ns_haar_coproduct_invariance.lean`) and is not part of this statement. The PBW theorem is not used.",
    },
  ],
});
