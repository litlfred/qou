import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-points-jump-at-one",
  title: "The points of the quantum gauge group jump at q = 1",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.points_jump_at_one" },
  uses: ["def:quantum-gauge-group", "prop:quantum-gauge-group-maximal-torus"],
  cites: ["woronowicz1987-twisted-su2", "klimyk-schmudgen1997"],
  tags: ["quantum-su2", "characters", "covariant-calculus", "ring-first"],
  proofs: ["prf:oq-su2-points-jump-at-one"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-gr5j`. Lean, sorry-free, over any commutative ring: `CompactQuantumMetrics/OqSU2TwistedDerivations.lean` (`points_jump_at_one`), from `char_offdiag_zero` and `exists_nondiag_char_at_one` in `OqSU2Characters.lean`.",
    },
  ],
});
