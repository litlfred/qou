import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:casimir-connection-flat",
  title: "The Casimir connection of a semisimple Lie algebra is flat",
  lean: { ref: "qou:CasimirRoots.casimir_connection_flat",
    validation: "not_checked",
  },
  uses: ["def:colour-tube-casimir-monodromy"],
  cites: ["toledano-laredo2000", "kohno1987"],
  proofs: ["prf:casimir-connection-flat"],
  tags: ["casimir-connection", "flat-connection", "root-system", "kohno-lemma", "monodromy"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/CasimirRoots/SemisimpleConnection.lean (on CasimirRoots/RootConnection.lean, RootVectors.lean, KohnoLemma.lean, SemisimpleRootVectors.lean and MathlibExt/CartanCriterion.lean), no sorry and no axiom. CasimirRoots.casimir_connection_flat is the statement; the ring-level engine (second paragraph) is CasimirRoots.nabla_commute with RootVectors and IsPositive, Kohno's lemma is commute_sums, root vectors exist by exists_rootVectors, the derivations by exists_partial, other rings of functions are casimirOp_commute. The type-A sentence is QOU.BraidsAndKnots.CasimirFlatness.nabla_commute (lean/QOU/BraidsAndKnots/CasimirConnectionFlat.lean), which has no block of its own (braids shard 1 W2, merged here). The sl_3 normalisation remark is not in the Lean." },
  ],
});
