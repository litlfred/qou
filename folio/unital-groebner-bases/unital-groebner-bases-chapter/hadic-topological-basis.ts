import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:ugb-adic-topological-basis",
  title: "Lemma (lifting a basis to a topological basis)",
  lean: { ref: "ugb:AdicCompletion.map_bijective_of_forall", validation: "leanok" },
  tags: ["h-adic", "completion", "topological-basis"],
  meta: {
    formalStatus: "proved",
  },
  uses: [],
  proofs: ["prf:ugb-adic-topological-basis"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "Not part of the source paper. Step 1 of the h-adic extension (owner's card of 2026-12-23, \"Approve all four steps\"; bean qou-mcgr). Lean: `UGB/UnitalGroebner/Adic/TopologicalBasis.lean`. Part (1) is `AdicCompletion.equivOfForallBijective` with `of_bijective` and `map_bijective_of_forall`; part (2) is `AdicCompletion.of_mem_range_map_of_surjective`; part (3) is `UGB.Adic.forall_bijective_of_principal` and `equivOfPrincipal`. Axioms: propext, Classical.choice, Quot.sound.",
    },
  ],
});
