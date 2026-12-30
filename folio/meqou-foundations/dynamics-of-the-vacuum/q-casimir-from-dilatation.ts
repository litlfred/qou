import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-casimir-from-dilatation",
  title: "The $q$-Laplacian of the quantum plane is determined by the dilatation",
  lean: { ref: "qou:QOU.QuantumGroup.QuantumPlaneWZ.casimir_dilatation_every_item",
    validation: "not_checked",
  },
  uses: [
    "def:wess-zumino-derivatives",
    "def:covariant-q-laplacian",
    "prop:q-laplacian-diagonal-by-degree",
  ],
  proofs: ["prf:q-casimir-from-dilatation"],
  tags: ["quantum-plane", "differential-calculus", "laplacian", "casimir", "ring-first"],
  cites: ["wess-zumino1991"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QuantumGroup.QuantumPlaneWZ.casimir_dilatation_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21257." },
    { kind: "status", date: "2026-12-18", body: "Lean: `BraidKnotOctonion/QuantumPlaneWZCalculusEnd.lean` (`dilat_eq`, `grade_mono`, `casimir_sq`), any commutative ring, $q q^{-1} = 1$, no sorry; axioms propext, Classical.choice, Quot.sound. Owner card 2026-12-18." },
  ],
});
