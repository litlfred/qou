import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:stern-brocot-located-cuts",
  renamedFrom: ["prop:stern-brocot-lawvere-cuts"],
  title: "Stern--Brocot $q$-braid matrices and located continued-fraction Lawvere cuts",
  lean: { ref: "qou:QOU.AppendixSurreals.SternBrocotLawvereCuts.stern_brocot_every_item", validation: "leanok" },
  proofs: ["prf:stern-brocot-located-cuts"],
  uses: [],
  cites: ["conway1976", "lawvere1973"],
  tags: ["lawvere-cuts", "continued-fractions", "stern-brocot", "braid-group", "commutative-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.AppendixSurreals.SternBrocotLawvereCuts.stern_brocot_every_item (QOU/Observations/SternBrocotWordsEveryItem.lean); before, it named stern_brocot_lawvere_cuts only. The words, the mediants and the specialisation q = 1 are proved for words of every length. Axioms propext, Classical.choice, Quot.sound at most. Issue #21345." },
  ],
});
