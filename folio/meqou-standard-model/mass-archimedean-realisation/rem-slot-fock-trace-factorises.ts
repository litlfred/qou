import { remark } from "../../schema/builders";

export default remark({
  label: "rem:slot-fock-trace-factorises",
  title: "The slot levels are tensor factors of the slot's state space",
  interprets: "rem:mtower-assumed-principles",
  uses: ["rem:mtower-assumed-principles", "meqou-foundations:def:fundamental-object"],
  tags: ["mass-tower", "extensivity", "exclusion", "vacuum-algebra"],
  lean: {
    ref: "qou:SlotFockTrace.cost_eq_sum",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Owner card tap 20:25Z 2026-12-18, \"Lean PR only, keep row\", on \"Restate N18 as one clause: cost additive over tensor factors?\". N18 and N63 rows unchanged. Lean MathlibExt/SlotFockTrace.lean: fockTrace_eq_prod, fockTrace_union, cost_union, cost_eq_sum, det_one_add_prodMap, conv_succ_eq_choose (any commutative ring; no sorry).",
    },
  ],
});
