import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vertex-sum-is-weighted-character-sum",
  title: "On three strands the vertex-model sum, the weighted character sum and the Markov trace agree",
  lean: { ref: "qou:HeckeTemperleyLieb.ThreeStrandCharacters.vertex_sum_is_weighted_character_sum", validation: "leanok" },
  proofs: ["prf:vertex-sum-is-weighted-character-sum"],
  uses: ["meqou-foundations:prop:three-strand-vertex-character-markov", "meqou-foundations:def:hecke-normal-form", "prop:three-parameters-wedderburn"],
  cites: ["jones1987"],
  tags: ["hecke-algebra", "markov-trace", "vertex-model", "character", "schur-weyl"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-frbn. lean.ref now names one theorem that states every item, in lean/HeckeTemperleyLieb/ThreeStrandStatement.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Section 2 of StateSumLatticeGaugeFrobeniusAndBringWeierstrass (bean qou-3ffh). Sorry-free; CommRing." },
    { kind: "status", date: "2026-12-27", body: "Bean qou-vsch: the characters are now traces of representations and the action is the Jimbo representation, for every N and all weights k. Module lean/HeckeTemperleyLieb/ThreeStrandCharacters.lean, no sorry; axioms propext, Classical.choice, Quot.sound. Item 1: ocneanu_frobenius_markov_H3_universal in StateSumLatticeGaugeFrobeniusAndBringWeierstrass, whose three functions of six coefficients are the characters by characters_word. Item 2: wtrace_eq_characters (wtrace_eq_trace and tr2_eq_trace: the diagonal sums are traces; schur3, schur21, schur111). Item 3: wtrace_two and wtrace_three for the first equalities; partition_unification_H3_sl2_eight_state and partition_unification_H3_sl3_twentyseven_state for the second." },
  ],
});
