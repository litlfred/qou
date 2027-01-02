import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tl-loop-weight-cocycle",
  of: "prop:tl-loop-weight-cocycle",
  title: "Proof that the loop-weight cochain is a cocycle, and not a coboundary on nonsemisimple blocks",
  uses: ["prop:tl-loop-weight-cocycle"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLLoopWeightBlocks.loop_weight_class" },
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Item 2 is Lean too, sorry-free: `loop_weight_class`; the steps are `scalar_eq_of_primitive`, `eq_zero_of_nil`, `exists_primitive_of_corner`, `derivative_central`, `derivative_scalar`, `tw_mod_thr`, `family_scalars`, `red_mem_thr`, `not_isPrimitiveOn`." },
    { kind: "status", date: "2026-12-25", body: "Item 1 Lean, sorry-free: phi_cocycle (dual numbers, loop weight delta + epsilon, epsilon-part of associativity). Item 2 cited, not formalised." },
  ],
});
