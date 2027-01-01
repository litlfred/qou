import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-cartan-functional-unique",
  title: "The Cartan functional of O_q(SU(2)) is unique up to scale",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.twistedDerivation_cartan_unique" },
  uses: ["def:quantum-gauge-group", "prop:quantum-gauge-group-maximal-torus"],
  cites: ["woronowicz1987-twisted-su2", "klimyk-schmudgen1997"],
  tags: ["quantum-su2", "characters", "covariant-calculus", "ring-first"],
  proofs: ["prf:oq-su2-cartan-functional-unique"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-gr5j`. Lean, sorry-free, over any commutative ring: `CompactQuantumMetrics/OqSU2TwistedDerivations.lean` (`twistedDerivation_rels`, `epsSubChar_twisted`, `twistedDerivation_ext`, `twistedDerivation_cartan_unique`; at the pivotal twist `epsSubChar_pivotal_alpha`).",
    },
  ],
});
