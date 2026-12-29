import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-gl-rank-one",
  proofs: ["prf:q-gl-rank-one"],
  title: "The rank one correspondence for every unit $q$",
  lean: {
    ref: "qou:MathlibExt.QMellin.rank_one_correspondence",
    validation: "leanok",
  },
  uses: [],
  cites: ["laumon1996"],
  tags: ["geometric-langlands", "mellin-transform", "q-difference-equations", "classical-limit"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Beans qou-skf0, cj1f2. Lean: `lean/MathlibExt/QMellin/Basic.lean`; items 1 to 4 are `rank_one_correspondence`, item 5 is `map_x` and `map_polyHom`, the relation at q = 1 is `D_mul_x_one`. Lean defines the tensor product with O(b) as multiplication of x by b (`twist`), and `line_x_smul_x` is the reason. Module categories, not derived categories. The two paragraphs after the items (value at q = 1, relation to line bundles on the projective line) explain the statement and are not in Lean." },
  ],
});
