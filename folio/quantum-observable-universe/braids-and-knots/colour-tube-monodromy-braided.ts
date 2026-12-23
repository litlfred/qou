import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:colour-tube-monodromy-braided",
  title: "Colour-tube monodromy commutes with the colour braiding",
  cites: ["toledano-laredo2000", "lusztig1993", "kohno1987", "drinfeld1990"],
  tags: ["colour", "quantum-group", "brings-surface", "monodromy"],
  uses: ["def:color-tube-fibers", "def:colour-tube-casimir-monodromy", "prop:colour-tube-monodromy-quantum-weyl", "prop:colour-braid-commuting-singlet", "prop:quantum-weyl-colour-swap", "prop:quantum-weyl-colour-swap-is-lusztig"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The specialisation to a number $q$ that is not a root of unity is proved, together with the theorem over $\\mathbb{C}[[h]]$ (`KZHolonomy.quantumWeyl_monodromy`, bean qou-t3cm). What remains is the strand compatibility of the intertwiner (bean qou-et5f)." },
    { kind: "status", date: "2026-12-15", body: "The monodromy is now defined (def:colour-tube-casimir-monodromy, owner card tap 17:28:49Z 2026-12-15, option \"Casimir connection definition\", thread \"Define and report the T3 braid conjectures\", issue #14939). Up to equivalence over C[[h]] it is a quantum Weyl operator, by Toledano Laredo 2002 (prop:colour-tube-monodromy-quantum-weyl). The remaining content is narrower: the strand compatibility of the intertwiner, the specialisation to the aether q, and the Lusztig identification. Tracked in beans qou-et5f and qou-t3cm." },
    { kind: "status", date: "2026-12-08", body: "Tracked in bean qou-et5f (the geometric half: tube branch-point monodromy equals the quantum Weyl element)." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: UNFORMALIZABLE-NOW. The monodromy needs a flat connection on the colour cubic that is not constructed; as a predicate on a free map it would be vacuous. Commutant of Ř₁₂, Ř₂₃ on (K³)^⊗3 is the image of U_q(gl₃) (q-Schur–Weyl), so a quantum-Weyl-group element is the right shape; reasonable.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
