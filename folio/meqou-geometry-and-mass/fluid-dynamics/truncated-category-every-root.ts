import { proposition } from "../../schema/builders";

/** Simple objects, semisimplicity, duals and fusion rules of the truncated category when q^2 has order N. */
export default proposition({
  label: "prop:truncated-category-every-root",
  title: "The truncated category has the same simple objects and fusion rules whenever $q^2$ has order $N$",
  proofs: ["prf:truncated-category-every-root"],
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.TLGluedBraided.truncated_category_every_root",
    validation: "leanok",
  },
  uses: ["def:observable-mtc", "prop:observable-mtc-modular"],
  cites: ["andersen1992", "turaev1994"],
  tags: ["fusion-category", "root-of-unity", "temperley-lieb", "jones-wenzl", "fusion-rules"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-frbn. lean.ref now names one theorem that states every item, in lean/HeckeTemperleyLieb/TruncatedRootStatement.lean; no sorry, standard axioms only." },
    {
      kind: "status",
      date: "2026-12-23",
      body: "Issue #18506. Lean, HeckeTemperleyLieb/TLGluedFusionRoot.lean, with $k = N - 2$ and $q = -A^2$ (the quantum integers of $A^2 = -q$ differ from those of $q$ by signs). Item 1: `end_obj`, `free_hom_obj`, `hom_obj_eq_zero_root`, `id_obj_last`. Item 2: `exists_isSumOf_root` over a local ring, `nonempty_dual_root`. Item 3: `isSumOf_obj_tensor_root`, `free_hom_obj_tensor`. Conditions: `qint_of_sq_order`, `qint_of_isPrimitiveRoot_sq`, `qint_of_sq_eq_one`. Ribbon structure: `ribbonCategory`. The hypothesis of a Markov trace is met over a field by `spinMarkovTower` and over every commutative ring by `aetherMarkovTower`.",
    },
  ],
});
