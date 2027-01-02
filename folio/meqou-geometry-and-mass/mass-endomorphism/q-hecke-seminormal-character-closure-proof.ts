import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-hecke-seminormal-character-closure",
  title: "Proof of the partition-sum Wedderburn decomposition of the Markov trace",
  uses: [
    "prop:q-hecke-seminormal-character-closure",
    "prop:markov-trace-recursive-reducer",
    "meqou-foundations:thm:jones-markov-trace",
    "meqou-foundations:prop:quantum-schur-weyl-duality",
    "meqou-foundations:prop:hoefsmit-seminormal-form",
  ],
  cites: ["hoefsmit1974", "wenzl1988", "jones1987"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Lean (sorry-free): `QOU.BraidKnot.character_closure` (any Markov trace family at z_D equals the " +
        "Ocneanu-weighted sum of seminormal characters, via `eq_wtrace_of_markov`) and `character_closure_wenzl` " +
        "(the same with weight schurPrincipal 2 (q^2) λ / (q^2+1)^n). The proof establishes the identity exactly " +
        "for every element at generic q; the statement records only numerical agreement at q_0.",
    },
  ],
});
