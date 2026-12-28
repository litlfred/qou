import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-plane-pbw-basis",
  title: "The ordered monomials are a basis of the quantum plane",
  lean: { ref: "qou:QuantumPlane.mono_linearIndependent",
    validation: "not_checked",
  },
  uses: ["ex:vacuum-algebra-quantum-plane"],
  cites: ["manin1988", "kassel1995", "bergman1978"],
  proofs: ["prf:quantum-plane-pbw-basis"],
  tags: ["quantum-plane", "pbw-basis", "diamond-lemma", "vacuum-algebra", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/QuantumPlanePBW.lean, no sorry and no axiom. Linear independence is QuantumPlane.mono_linearIndependent (the lean.ref), spanning is QuantumPlane.mono_span, and the basis itself is the def QuantumPlane.basis; the degree-k rank k + 1 is QuantumPlane.finrank_deg (R nontrivial), with deg_eq_span. q is any element of R. The companion QuantumPlaneOpposite.opEquiv (opposite algebra at a unit q is the quantum plane at q^{-1}) is a def and is not stated here." },
  ],
});
