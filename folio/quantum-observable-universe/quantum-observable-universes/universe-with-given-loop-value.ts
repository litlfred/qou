import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:universe-with-given-loop-value",
  title: "A quantum observable universe with the loop value of any unit",
  proofs: ["prf:universe-with-given-loop-value"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.model_with_given_loop_value",
    validation: "not_checked",
  },
  uses: [
    "def:quantum-observable-universe",
    "def:quantum-universe-model",
    "prop:quantum-observable-universe-exists",
    "prop:temperley-lieb-comodule-maps",
    "thm:crossing-from-loop-value",
    "thm:maps-between-strands-basis",
  ],
  cites: ["kauffman1987", "joyal1993"],
  tags: ["existence", "quantum-observable-universe", "temperley-lieb", "loop-value", "fundamental-object"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names QOU.QuantumObservableUniverses.model_with_given_loop_value (bean qou-lv7q). It states every item for QOU.Core.FunctorialModels.AchiralQOUModel: the full structure of def:quantum-observable-universe with an invariant Haar integral, without the two-strand chirality, which is item 3 (QOUModel extends it by that one field). The example is rational_model and starts from the model of prop:quantum-observable-universe-exists (exists_qouModel over the rational numbers with twist 2). The general construction is QOU/Core/StrandModel.lean. Axioms propext, Classical.choice, Quot.sound. Until 2026-12-28 the Lean theorem was universe_with_given_loop_value_items, about QOU.QuantumObservableUniverse, the structure for universes of finite rank with a Frobenius form; it stays in the file. Measurability is not a field of the Lean structure." },
    {
      kind: "status",
      date: "2026-12-26",
      body: "About the former theorem, for universes of finite rank: proved over any nonzero commutative ring. Lean: the model of item 1 is universeOfUnit, items 2, 3 and 4 are universe_with_given_loop_value, item 5 is old_objects, and the example is rational_example. The general construction is QOU/Core/StrandUniverse.lean, for any strand category (MathlibExt/StrandCategory.lean) in place of the Temperley-Lieb category (HeckeTemperleyLieb/TLRectStrandCategory.lean). The tensor product of two linear categories is MathlibExt/LinearTensorCategory.lean, LinearTensorFibre.lean and LinearTensorUnit.lean, the Noetherian condition is MathlibExt/VacuumSnake.lean, and the balancing twist, the duals and the independence for coefficients in every module are HeckeTemperleyLieb/TLRectBalanced.lean and TLRectFibreIndependent.lean. The Lean structure of a quantum observable universe carries neither measurability nor two-strand chirality; item 3 proves the latter for a^2 different from 1.",
    },
  ],
});
