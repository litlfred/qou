import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:aether-classical-limit-canonical-ring",
  renamedFrom: ["conj:aether-classical-limit-canonical-ring"],
  title: "The canonical ring of Bring's curve is a cubic section of the classical quantum-matrix cone",
  tags: ["classical-limit", "bring-curve", "canonical-ring", "gorenstein", "serre-duality", "quantum-matrices"],
  uses: ["prop:quantum-volume-form", "def:quantum-gauge-group"],
  cites: ["edge1978", "hartshorne-1977", "goto-watanabe-1978"],
  lean: {
    ref: "qou:QOU.BringCanonicalRing.classical_limit_canonical_ring",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Issue #18654: that $R$ is the canonical ring $\\bigoplus H^0(\\omega^{\\otimes k})$ of the curve is now proved in prop:bring-canonical-ring-serre-duality." },
    { kind: "status", date: "2026-12-23", body: "Replaces conj:aether-classical-limit-canonical-ring (bean qou-3fxj), which expected $\\mathcal{L}(A_q) \\cong R$ for the aether algebra $A_q$. Item 3 shows that this is false over every non-zero commutative ring: for $A_q = \\mathcal{O}_q(\\mathrm{SL}_2)$ no surjection onto $R$ exists, and for $A_q$ self-dual in the sense of def:frobenius-hopf-aether the fibre is finite over $k$ and $R$ is not. Items 2 and 4 are what survives. Lean: `CompactQuantumMetrics/BringCanonicalRing/`, `CompactQuantumMetrics/QuantumDeterminantFamily.lean`, over a commutative ring. Axioms: propext, Classical.choice, Quot.sound. Cited, not proved in Lean: that $R$ is the canonical ring $\\bigoplus H^0(\\omega^{\\otimes k})$ of the curve (edge1978, hartshorne-1977), and the definition of $\\omega_R$ (goto-watanabe-1978)." },
    { kind: "note", date: "2026-12-22", body: "Tracked by work item qou-3fxj." },
    { kind: "status", date: "2026-12-22", body: "Filed as a conjecture on the owner's card \"How should the last two cited items, classical limit and Garoufalidis–Lê, close?\" (tap 17:28:37Z, option \"Conjecture + start q-holonomic layer\", thread \"Define and report the T3 braid conjectures\")." },
  ],
});
