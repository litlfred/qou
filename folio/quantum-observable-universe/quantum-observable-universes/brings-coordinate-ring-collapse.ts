import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:brings-coordinate-ring-collapse",
  title: "The non-commutative coordinate ring of Bring's curve collapses when $q$, $1 - q$ and $1 + q$ are invertible",
  lean: { ref: "qou:QOU.QuantumPowerSum.oqBring_collapse", validation: "leanok" },
  uses: ["def:brings-coordinate-ring"],
  proofs: ["prf:brings-coordinate-ring-collapse"],
  tags: ["brings-curve", "coordinate-ring", "quantum-plane", "nilpotent"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "Owner card 2026-12-27 04:22Z, option \"Proofs and page corrections\". Lean over any commutative ring, no `sorry`: `CompactQuantumMetrics/BringCanonicalRing/QuantumPowerSumCollapse.lean` (`Rel.partial_sums`, `Rel.mul_mul_eq_zero`, `Rel.finite_of_adjoin`, `oqBring_collapse`). Axioms: propext, Classical.choice, Quot.sound. Bean qou-geod.",
    },
  ],
});
