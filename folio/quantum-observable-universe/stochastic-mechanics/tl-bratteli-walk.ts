import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tl-bratteli-walk",
  lean: { ref: "qou:QOU.Core.QStepIdentities.p_down_rate" },
  title: "The Temperley–Lieb Bratteli walk: weights, the Markov trace at the first step, and recurrent reversals",
  uses: ["prop:q-step-identities"],
  proofs: ["prf:tl-bratteli-walk"],
  tags: ["temperley-lieb", "bratteli", "markov-trace", "random-walk"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Claim register rows P17 (holds) and P18 (refuted: the claim that a typical path makes only finitely many down steps). Lean, sorry-free, standard axioms: `QOU/Core/QStepIdentities.lean` (`bal`, `walk_sum`, `walk_one`, `bal_closed`, `p_down_rate`, `tl3_dim`). Far commutation, cited: `HeckeTemperleyLieb/TemperleyLiebAlgebra.lean` (`e_farCommute`), `HeckeTemperleyLieb/SeminormalRep.lean` (`genMat_far_comm`). The almost-sure statement in item 4 is the standard consequence of a uniform lower bound on the down probability; only the bound is formalised.",
    },
  ],
});
