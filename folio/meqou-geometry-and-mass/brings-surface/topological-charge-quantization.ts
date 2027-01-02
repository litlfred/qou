import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:topological-charge-quantization",
  title: "Quantization of topological charge",
  lean: {
    ref: "qou:MathlibExt.ReebResidue.chargeQuantisation",
    validation: "leanok",
  },
  uses: [
    "def:reeb-residue",
    "def:unit-particle-state",
    "meqou-foundations:def:categorical-reeb-derivation",
  ],
  proofs: ["prf:topological-charge-quantization"],
  tags: [
    "topological-charge",
    "residue",
    "quantization",
    "algebraic-residue",
  ],
  cites: ["yekutieli2015"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean qou-88vm. Was conj:topological-charge-quantization, whose Lean stub (`QOU.AlgebraicSubstrate.topological_charge_quantization`) held with Res the identity; old wording in the fsh-guts Recycle Bin (retired-blocks/brings-surface/topological-charge-quantization-2026-12-27). Lean: `res_unique`, `id_ne_res`, `observerTrace_eq`, `chargeQuantisation` in `lean/MathlibExt/ReebResidue.lean`. Not covered: the charge step of finite order, where the residue is not unique. Owner card 2026-12-27: \"Open it, merge when checks pass\".",
    },
  ],
});
