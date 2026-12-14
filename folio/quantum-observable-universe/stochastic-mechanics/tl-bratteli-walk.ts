import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tl-bratteli-walk",
  lean: { ref: "qou:QOU.Core.QStepIdentities.tl_bratteli_walk" },
  title: "The Temperley–Lieb Bratteli walk: weights, the Markov trace at the first step, and recurrent reversals",
  uses: ["prop:q-step-identities"],
  proofs: ["prf:tl-bratteli-walk"],
  cites: ["mathlib2020"],
  tags: ["temperley-lieb", "bratteli", "markov-trace", "random-walk"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (standing rule 2026-12-11). Items 1-3 and the uniform bound behind item 4 are in tl_bratteli_walk. Item 4's almost-sure reversal applies Levy's conditional Borel-Cantelli lemma (cited, mathlib2020) to that bound; Lean-formalisation bean qou-lkpr covers building the walk as a process and the almost-sure statement. Rule 3: old item 5 (three-strand block count; Lean only 1^2 + 2^2 = catalan 3) moved to new rem:tl-bratteli-walk-three-strands. The tl3_dim conjunct of the bundle now goes beyond the statement." },
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Claim register rows P17 (holds) and P18 (refuted: the claim that a typical path makes only finitely many down steps). Lean, sorry-free, standard axioms: `QOU/Core/QStepIdentities.lean` (`bal`, `walk_sum`, `walk_one`, `bal_closed`, `p_down_rate`, `p_down_ge`, `tl3_dim`, bundled as `tl_bratteli_walk`). Far commutation, cited: `HeckeTemperleyLieb/TemperleyLiebAlgebra.lean` (`e_farCommute`), `HeckeTemperleyLieb/SeminormalRep.lean` (`genMat_far_comm`). The almost-sure statement in item 4 is Lévy's conditional second Borel–Cantelli lemma (Mathlib `MeasureTheory.ae_mem_limsup_atTop_iff`) applied to the uniform lower bound `p_down_ge`; the bound is formalised, the walk as a stochastic process is not.",
    },
  ],
});
