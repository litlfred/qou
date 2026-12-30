import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:stern-brocot-lawvere-cuts",
  title: "Continued fractions as Stern–Brocot words and their located Lawvere cuts",
  tags: ["surreals", "lawvere-cuts", "continued-fractions", "stern-brocot", "braid-group"],
  lean: {
    ref: "qou:QOU.AppendixSurreals.SternBrocotLawvereCuts.stern_brocot_every_item",
    validation: "leanok",
  },
  uses: ["thm:staged-surreal-lawvere-cuts"],
  proofs: ["prf:stern-brocot-lawvere-cuts"],
  cites: ["conway1976", "lawvere1973"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.AppendixSurreals.SternBrocotLawvereCuts.stern_brocot_every_item (QOU/Observations/SternBrocotWordsEveryItem.lean); before, it named stern_brocot_lawvere_cuts only. The words, the mediants and the specialisation q = 1 are proved for words of every length. Axioms propext, Classical.choice, Quot.sound at most. Issue #21345." },
    {
      kind: "note",
      date: "2026-12-02",
      body: "(Superseded 2026-12-28.) Formalised in QOU.Core.SternBrocotCut (issue #10849): braid_relation, matR_mul_matL_ne, matJ_conj_matL, q_braid_relation, burau_at_neg_q, sternBrocot_genetic_sum_counterexample, stagedCut_width, limitCut_located. Sorry-free; standard axioms only. Not formalised: the Stern–Brocot bijection with the positive rationals, and Morier-Genoud–Ovsienko stabilisation for irrationals.",
    },
    { kind: "note", date: "2026-12-14", body: "(Superseded 2026-12-28.) Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «are not formalised here.»" },
  ],
});
