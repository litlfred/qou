import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ugb-hadic-groebner",
  of: "thm:ugb-hadic-groebner",
  title: "Proof of the h-adic theorem",
  uses: [
    "thm:ugb-hadic-groebner",
    "lem:ugb-adic-topological-basis",
    "thm:buchberger",
    "def:division-algorithm",
  ],
  lean: { ref: "ugb:UGB.Adic.hAdic_groebner_basis_theorem", validation: "leanok" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "The human version of `UGB/UnitalGroebner/Adic/NormalWords.lean` (`normalMap_surjective_mod`, `normalMap_injective_mod`, `normalEquiv`, `adicCompletion_free_noTorsion`) and `Adic/Buchberger.lean` (`linearCombination_mem_smul`, the descent; `mem_smul_of_mem_closedIdeal`, the closure; `hAdicSPolysReduce_of_noTorsion`, the converse).",
    },
  ],
});
