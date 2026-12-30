import { example } from "../../schema/builders";

export default example({
  interprets: "def:aether-parameter",
  label: "ex:p-adic-realisation",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.PAdicUniverse.p_adic_every_item" },
  title: "$\\mathbb{Q}_\\pp$ realisation",
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxp. Lean: CompactQuantumMetrics/PAdicUniverse.lean; the existence criterion for the Haar integral is over every commutative ring. Corrected: the model is the category of comodules over the p-adic numbers, not the category of F-isocrystals, and the Haar form is an algebraic functional that does not come from a p-adic Haar measure." },
    { kind: "note", date: "2026-11-24", body: "Bean qou-ffkf: verified on origin/main that the stale `-- Ref: [freed2010]` miscitation on `QOU.Glossary.FIsocrystal` was retired in `QOU/Glossary.lean` (pointing to Mathlib `WittVector.Isocrystal`), while this $p$-adic $F$-isocrystal block sources crystal/connection integrability to `andre-baldassarri2002` and `freed2010` is anchored at `rem:tqft-context`." },
    { kind: "refined-framing", date: "2026-11-21", body: "The bullet on Frobenius integrability said a $p$-adic instanton connection is integrable if and only if its $F$-crystal is unit-root. No source in the corpus or library states this, and it conflicts with the standard picture: every crystal's connection is integrable, while unit-root is the stronger condition matching $\\mathbb{Z}_p$-representations (André, *Period mappings and differential equations*, the section on crystals and connections, library `arxiv-math-0203194v1`). Rewritten to that." },
  ],
  cites: ["andre-baldassarri2002"],
  uses: [
    "ex:c-quantum-universe",
    "thm:comodule-universe",
    "rem:haar-integral-hypotheses",
  ],
});
