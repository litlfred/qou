import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-tube-monodromy-braided",
  title: "Colour-tube monodromy commutes with the colour braiding",
  cites: ["toledano-laredo2000", "lusztig1993", "kohno1987", "drinfeld1990"],
  tags: ["colour", "quantum-group", "brings-surface", "monodromy"],
  uses: ["def:colour-tube-casimir-monodromy", "prop:drinfeld-kohno-theorem", "prop:colour-tube-monodromy-quantum-weyl", "meqou-foundations:prop:colour-braid-commuting-singlet", "meqou-foundations:prop:quantum-weyl-colour-swap", "meqou-foundations:prop:quantum-weyl-colour-swap-is-lusztig"],
  lean: {
    ref: "qou:KZHolonomy.colour_tube_monodromy",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Proved in Lean (bean qou-et5f): `KZHolonomy.colour_tube_monodromy` for numbers $h$ and `KZHolonomy.colour_tube_monodromy_formal` over $\\mathbb{C}[[h]]$, both in `QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/`. The joint intertwiner is proved for $n$ strands and $k$ colours (`tensor_monodromy_rev`, `tensor_formal`). The Lean sums run over ordered pairs, so `casimirRep hx (h/2)` and `kzBraidRep permRepN h 0` are the monodromies for the couplings of the statement, and the Lean formal variable is $h/2$. The sheet map and the loop around a simple zero are not formalised: Lean covers every element of $B_3$ that is conjugate to the standard half-turn. Axioms: propext, Classical.choice, Quot.sound. This replaces conj:colour-tube-monodromy-braided." },
    { kind: "status", date: "2026-12-15", body: "The monodromy is defined in def:colour-tube-casimir-monodromy (owner card tap 17:28:49Z 2026-12-15, option \"Casimir connection definition\", thread \"Define and report the T3 braid conjectures\", issue #14939)." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md): not formalisable then, because the connection was not defined.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
