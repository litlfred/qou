import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pure-braids-and-independent-labels",
  title: "With at least two strand labels, a braid fixes every labelling exactly when it is pure, so independent constituent labels force one strand per constituent",
  lean: { ref: "qou:QOU.StandardModel.PureBraidConjugacyClass.fixedCount_eq_card_pow_iff" },
  uses: ["conj:gauge-hecke-realization"],
  tags: ["pure-braid", "strand-labels", "named-choice-n26"],
  proofs: ["prf:pure-braids-and-independent-labels"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers PureBraidConjugacyClass. Finite label set with at least two elements; the q = 1 shadow of the label action. The three-strand conjugacy facts are decided on words. Sorry-free, no measured value." },
  ],
});
