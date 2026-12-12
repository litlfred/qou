import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:colour-tube-monodromy-braided",
  title: "Colour-tube monodromy commutes with the colour braiding",
  tags: ["colour", "quantum-group", "brings-surface", "monodromy"],
  uses: ["def:color-tube-fibers", "prop:colour-braid-commuting-singlet", "prop:quantum-weyl-colour-swap", "conj:quantum-weyl-colour-swap-is-lusztig"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Tracked in bean qou-et5f (the geometric half: tube branch-point monodromy equals the quantum Weyl element)." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: UNFORMALIZABLE-NOW. The monodromy needs a flat connection on the colour cubic that is not constructed; as a predicate on a free map it would be vacuous. Commutant of Ř₁₂, Ř₂₃ on (K³)^⊗3 is the image of U_q(gl₃) (q-Schur–Weyl), so a quantum-Weyl-group element is the right shape; reasonable.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
