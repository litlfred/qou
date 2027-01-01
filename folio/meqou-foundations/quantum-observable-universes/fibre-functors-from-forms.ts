import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fibre-functors-from-forms",
  title: "Fibre functors of every rank",
  proofs: ["prf:fibre-functors-from-forms"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.FormFibre.fibre_functors_from_forms_every_item",
    validation: "not_checked",
  },
  uses: ["prop:temperley-lieb-comodule-maps", "def:snake-identity"],
  cites: ["bichon2003"],
  tags: ["fibre-functor", "temperley-lieb", "loop-value"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.HeckeTemperleyLieb.FormFibre.fibre_functors_from_forms_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21205." },
    {
      kind: "status",
      date: "2026-12-27",
      body: "Proved over any commutative ring, with no condition on the loop value (bean qou-ffrm). Lean, all in HeckeTemperleyLieb/FormFibre: item 1 is formFunctor with its instances Additive, Linear and Monoidal (Functor.lean, Monoidal.lean) and formFunctor_cap_cup; item 2 is exists_fibre_three_le; item 3 is exists_fibre_of_root, exists_fibre, exists_fibre_complex and exists_fibre_real, where the Lean number n is the rank minus two; item 4 is card_sq_le_normSq_loop. Bichon's classification, in the last sentence, is prior art and is not proved here.",
    },
  ],
});
