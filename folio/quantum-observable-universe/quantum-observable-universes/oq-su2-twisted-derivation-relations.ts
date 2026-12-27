import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:oq-su2-twisted-derivation-relations",
  title: "Relations of a twisted derivation of O_q(SU(2))",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.twistedDerivation_rels" },
  uses: ["def:quantum-gauge-group", "prop:quantum-gauge-group-maximal-torus"],
  cites: ["woronowicz1987-twisted-su2", "klimyk-schmudgen1997"],
  tags: ["quantum-su2", "characters", "covariant-calculus", "ring-first"],
  proofs: ["prf:oq-su2-twisted-derivation-relations"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-gr5j`. Lean, sorry-free, over any commutative ring: `CompactQuantumMetrics/OqSU2TwistedDerivations.lean` (`twistedDerivation_rels`). Consequences in the same file: over a field a twisted derivation non-zero on β or γ has u = q⁻¹ (`twistedDerivation_offDiag_forces`), and twisted derivations agreeing on the generators are equal (`twistedDerivation_ext`).",
    },
  ],
});
