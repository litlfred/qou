import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cup-algebra-hilbert-series-koszul",
  title: "The Hilbert series of the cup algebra, and exactness of its Koszul complex",
  lean: { ref: "qou:QOU.BraidsAndKnots.CupChangeOfGenerators.cupHilbert_hilb",
    validation: "not_checked",
  },
  uses: ["def:quantum-observable-universe"],
  cites: ["zhang1998"],
  proofs: ["prf:cup-algebra-hilbert-series-koszul"],
  tags: ["cup-algebra", "vacuum-algebra", "hilbert-series", "koszul-complex", "rewriting-system", "regular-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.BraidsAndKnots Lean module with no block (bean qou-bun3, epic qou-qm2d). Modules: lean/QOU/BraidsAndKnots/CupChangeOfGenerators.lean, CupKoszul.lean, CupAlgebraHilbertInstance.lean, CupCongruence.lean, CupOneRelationBasis.lean, CupNormalWordCount.lean, CupNormalWordEnum.lean, and lean/MathlibExt/CupKoszulAbstract.lean; no sorry and no axiom in the import tree. Item 1 is `CupChangeOfGenerators.cupHilbert_hilb` ([Field k] [IsAlgClosed k], `B.SeparatingLeft`, n = m + 2), through `hilb_congr`, `exists_normal`, `finrank_degPart_eq_hilb` and `CupAlgebraHilbertInstance.cupHilbert` (`CupNormalWordCount.cnt_cupHilbert`, `CupNormalWordEnum.card_normalWords`, `CupOneRelationBasis.normalFormBasis_one`). Item 2 is `CupKoszul.koszul_isotropic` (any nontrivial commutative ring), from `CupKoszul.koszul` and the field-free `CupAlgebra.Koszul.koszul`; the quantum plane is `CupKoszul.koszul_quantumPlane`. `CupNormalWordCard.lean` repeats `CupNormalWordEnum` and has no importer." },
    { kind: "note", date: "2026-12-26", body: "Open PR #20177 adds `cupHilbert_hilb_field` (every field). When it merges, item 1 can drop algebraic closure and the lean.ref can move to it. The Lean does not wire `VacuumRingCupHilbert` to item 1; that is a separate Lean follow-up." },
  ],
});
