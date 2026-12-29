import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-star-bialgebra",
  title: "The real-form star makes O_q(SU(2)) a *-bialgebra",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.star_bialgebra_statement" },
  uses: ["def:quantum-gauge-group"],
  cites: ["woronowicz1987-twisted-su2", "klimyk-schmudgen1997"],
  tags: ["quantum-su2", "star-structure", "bialgebra", "ring-first"],
  proofs: ["prf:oq-su2-star-bialgebra"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-gr5j`. Lean, sorry-free, over any commutative ring and any unit q: `CompactQuantumMetrics/OqSU2ModularNakayama.lean` (`compactStar`, `compactStar_mul`, `compactStar_involutive`), `OqSU2Star.lean` (`compactStar_alpha`–`_delta`, `induction_gen`, `starTensor_mul`, `coprod_compactStar`, `diagChar_compactStar`, `counit_compactStar`); bundled as `star_bialgebra_statement` in `OqSU2StructureStatements.lean`. The star is R-linear (the real form); a conjugate-linear star over ℂ is not built.",
    },
  ],
});
