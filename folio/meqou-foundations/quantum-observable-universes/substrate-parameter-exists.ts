import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:aether-parameter-exists",
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Core.ParameterOrdered.parameter_exists_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21263." },
    { kind: "note", date: "2026-12-08", body: "The Lean reference aether_parameter_exists_statement bundles aether_parameter_exists (Hecke relation, q² ≠ 1, Hecke relation of the inverse braiding) with aether_parameter_exists_archimedean, transported along an injective ring map into an ordered field. The quadratic relation of the braiding (Step 1, from simplicity of S²V and Λ²V ≅ 1) is a hypothesis; the statement was narrowed to say so, with the derivation moved to a remark." },
  ],
  renamedFrom: ["thm:substrate-parameter-exists"],
  title: "Existence of the aether deformation parameter",
  lean: { ref: "qou:QOU.Core.ParameterOrdered.parameter_exists_every_item",
    validation: "not_checked",
  },
  uses: ["def:aether-parameter"],
  proofs: ["prf:aether-parameter-exists"],
  tags: ["existence", "substrate", "deformation"],
});
