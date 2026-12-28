import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wz-eps-laplacian-vanishes",
  title: "The second-order Wess–Zumino Laplacian vanishes on the quantum plane",
  lean: { ref: "qou:QOU.QuantumGroup.QuantumPlaneWZ.wz_eps_every_item",
    validation: "not_checked",
  },
  uses: ["def:wess-zumino-derivatives", "def:covariant-q-laplacian"],
  proofs: ["prf:wz-eps-laplacian-vanishes"],
  tags: ["quantum-plane", "differential-calculus", "laplacian", "ring-first"],
  cites: ["wess-zumino1991"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QuantumGroup.QuantumPlaneWZ.wz_eps_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21256." },
    { kind: "status", date: "2026-12-18", body: "Lean: `BraidKnotOctonion/QuantumPlaneWZCalculusEnd.lean` (`dv_du`, `epsLaplacian_eq_zero`), any commutative ring, $q q^{-1} = 1$, no sorry; axioms propext, Classical.choice, Quot.sound. Owner card 2026-12-18." },
  ],
});
