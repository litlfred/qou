import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nearly-kahler-local-to-global",
  title: "From infinitesimal automorphisms to a finite covering",
  lean: { ref: "qou:QOU.Eightfold.ButruilleNK.isFiniteQuotientOf_of_algebra" },
  proofs: ["prf:nearly-kahler-local-to-global"],
  uses: ["prop:nearly-kahler-pairs-of-dimension-six", "prop:four-homogeneous-nearly-kahler-models"],
  cites: ["singer1960", "butruille2010"],
  tags: ["nearly-kahler", "homogeneous-space", "six-sphere", "lie-algebra", "g2", "covering-space"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 13). Lean: item 1 exists_algebra with FrameSystem.exists_lie (the image is the whole algebra of the frame; the bracket is structureFn, and its formula with the curvature is derived on paper); item 2 IsAlgebraMap.exists_pair; item 3 isFiniteQuotientOf_of_algebra; item 4 isFiniteQuotientOf_of_finrank_eq. In items 3 and 4 the Lean has an injective representation of the Lie algebra in an associative algebra of finite dimension as a hypothesis; the page supplies it by Ado's theorem, which is cited and not in this Lean. A subalgebra of the algebra of a frame is an injective map j with IsAlgebraMap." },
  ],
});
