import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-relations-from-braiding",
  title: "A Hecke self-braiding gives the relations of $H_3(q)$, with $q$ in a quadratic extension of the vacuum ring",
  lean: { ref: "qou:QOU.StandardModel.HeckeRelationsFromBraiding.hecke_relations_from_braiding" },
  uses: ["cor:vacuum-ring", "ex:universal-temperley-lieb-vacuum-ring", "def:aether-parameter"],
  cites: ["kassel2008"],
  tags: ["hecke-algebra", "braided-monoidal", "vacuum-ring", "photon"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.HeckeRelationsFromBraiding.hecke_relations_from_braiding. Axioms propext, Classical.choice, Quot.sound at most. Issue #21094." },
    { kind: "note", date: "2026-12-27", body: "The Temperley–Lieb image of H_3 for the fundamental representation links to prop:tilting-modules-tensor-powers, item 4, instead of citing Turaev 1994." },
    {
      kind: "status",
      date: "2026-12-14",
      body: "Owner card 2026-12-14 (\"All six, including Lean closure\", issue #14247, item 1). Owner, verbatim: \"q is (point in) in quadratic extension of vacuum ring\", then \"I meant x² − δx+1\". Lean: `QOU.StandardModel.HeckeRelationsFromBraiding.heckeH3Rel_of_braiding` (the relations, via Mathlib `BraidedCategory.yang_baxter`), `qRoot_mul_inv` and `h_sq` (the parameter); sorry-free, lean-direct exit 0, axioms propext, Classical.choice, Quot.sound.",
    },
  ],
});
