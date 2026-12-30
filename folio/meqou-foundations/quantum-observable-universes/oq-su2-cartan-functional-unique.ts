import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-cartan-functional-unique",
  title: "The Cartan functional of O_q(SU(2)) is unique up to scale",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.cartan_every_item" },
  uses: ["def:quantum-gauge-group", "prop:quantum-gauge-group-maximal-torus"],
  cites: ["woronowicz1987-twisted-su2", "klimyk-schmudgen1997"],
  tags: ["quantum-su2", "characters", "covariant-calculus", "ring-first"],
  proofs: ["prf:oq-su2-cartan-functional-unique"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.AlgebraicSubstrate.OqSU2.cartan_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21247." },
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-gr5j`. Lean, sorry-free, over any commutative ring: `CompactQuantumMetrics/OqSU2TwistedDerivations.lean` (`twistedDerivation_rels`, `epsSubChar_twisted`, `twistedDerivation_ext`, `twistedDerivation_cartan_unique`; at the pivotal twist `epsSubChar_pivotal_alpha`).",
    },
  ],
});
