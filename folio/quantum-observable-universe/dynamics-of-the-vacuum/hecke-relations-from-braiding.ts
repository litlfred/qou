import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-relations-from-braiding",
  title: "A Hecke self-braiding gives the relations of $H_3(q)$, with $q$ in a quadratic extension of the vacuum ring",
  lean: { ref: "qou:QOU.StandardModel.HeckeRelationsFromBraiding.heckeH3Rel_of_braiding" },
  uses: ["cor:vacuum-ring", "ex:universal-temperley-lieb-vacuum-ring", "def:aether-parameter"],
  cites: ["kassel2008", "turaev1994"],
  tags: ["hecke-algebra", "braided-monoidal", "vacuum-ring", "photon"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Owner card 2026-12-14 (\"All six, including Lean closure\", issue #14247, item 1). Owner, verbatim: \"q is (point in) in quadratic extension of vacuum ring\", then \"I meant x² − δx+1\". Lean: `QOU.StandardModel.HeckeRelationsFromBraiding.heckeH3Rel_of_braiding` (the relations, via Mathlib `BraidedCategory.yang_baxter`), `qRoot_mul_inv` and `h_sq` (the parameter); sorry-free, lean-direct exit 0, axioms propext, Classical.choice, Quot.sound.",
    },
  ],
});
