import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ugb-adic-topological-basis",
  of: "lem:ugb-adic-topological-basis",
  title: "Proof of the lifting lemma",
  uses: ["lem:ugb-adic-topological-basis"],
  lean: { ref: "ugb:AdicCompletion.map_bijective_of_forall", validation: "leanok" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "The human version of `UGB/UnitalGroebner/Adic/TopologicalBasis.lean`: `of_bijective`, `map_bijective_of_forall`, `exists_pow_smul_of_surjective`, `of_mem_range_map_of_surjective`, `forall_bijective_of_principal`.",
    },
  ],
});
