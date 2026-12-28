import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-gl-torus-line",
  proofs: ["prf:q-gl-torus-line"],
  title: "Tori of any rank on the projective line",
  lean: {
    ref: "qou:MathlibExt.QMellin.Torus.torus_correspondence",
    validation: "leanok",
  },
  uses: ["prop:q-gl-rank-one"],
  cites: ["laumon1996"],
  tags: ["geometric-langlands", "mellin-transform", "torus"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean cj1f2. Lean: `lean/MathlibExt/QMellin/Torus.lean`. A module over the algebra of q-difference operators is given there by its operators (`QDiffMod`). Item 2 is `lineHom`, item 3 is `mellin_pull_x`. The last paragraph is not in Lean." },
  ],
});
