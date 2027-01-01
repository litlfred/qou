import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:universe-with-given-loop-value",
  title: "A universe with a chosen frame and the loop value of any unit",
  proofs: ["prf:universe-with-given-loop-value"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.universe_with_given_loop_value_full",
    validation: "not_checked",
  },
  uses: [
    "def:quantum-observable-universe",
    "prop:weight-model",
    "prop:temperley-lieb-comodule-maps",
    "thm:crossing-from-loop-value",
    "thm:maps-between-strands-basis",
  ],
  cites: ["kauffman1987", "joyal1993"],
  tags: ["existence", "quantum-observable-universe", "temperley-lieb", "loop-value", "fundamental-object"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The statement on N1 (it holds exactly if the loop value is not a zero divisor) follows the N1 of 2026-12-29, about each fundamental strand. It is proved in Lean with N0 and N2, as noether_axioms and in universe_with_given_loop_value_full (CompactQuantumMetrics/StrandUniverseNoether.lean), after the owner card tap 18:37:41Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMWV9ZfUDJHbxMfV2XuX3VNX), \"Finish the Lean first\". The Lean structure QOU.QuantumObservableUniverse has the older adjoint fields, so the axioms on the strand stand beside it in the statement." },
    { kind: "caveat", date: "2026-12-29", body: "What Lean does not state. The Lean structure QOU.QuantumObservableUniverse has duals for every object, a perfect Frobenius form, and no frame. Its aether is a Frobenius object: the coproduct satisfies the Frobenius relation, and Lean does not ask that Δ and ε be multiplicative or that S be a convolution inverse. That (0, A) is a Hopf object is proved in Step 6. The frame, the invariant integral, W1, duals only for objects with finitely generated projective fibre, the time of antiparticles and causal chirality descent for Q_a are proved on the page, in Steps 3 and 6. Items 2 to 5 do not use the aether beyond its being an object." },
    { kind: "status", date: "2026-12-29", body: "W0 now also says that an antiparticle keeps the time of its particle. For the new universe this is argued in Step 3 of the proof and is not stated in Lean. Q is assumed to have an R-linear category that is its own transcribed category, as in Lean." },
    { kind: "status", date: "2026-12-29", body: "Statement now says \"with a chosen frame\", after the universal frame became part of def:quantum-universe (card cmsg_01CLiYvjTLE97k3bqmy2GDQMRh9EuXcigY4j4TRsEvuGeR). The mathematics is unchanged; the Lean structure has no frame." },
    { kind: "caveat", date: "2026-12-28", body: "The Lean theorem and its example are about QOU.QuantumObservableUniverse, the structure for universes of finite rank with a Frobenius form. In Lean the example starts from the matrix model `QFaithfulWitness.qFaithfulQOU`; the page starts from the model of prop:weight-model, whose Hopf–Haar object has an invariant integral. The loop value depends only on a. The transfer of the invariant integral to the new universe is argued in Step 6 and is not stated in Lean." },
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QuantumObservableUniverses.universe_with_given_loop_value_items. Axioms propext, Classical.choice, Quot.sound at most. Issue #21160." },
    {
      kind: "status",
      date: "2026-12-26",
      body: "Proved over any nonzero commutative ring. Lean: the model of item 1 is universeOfUnit, items 2, 3 and 4 are universe_with_given_loop_value, item 5 is old_objects, and the example is rational_example. The general construction is QOU/Core/StrandUniverse.lean, for any strand category (MathlibExt/StrandCategory.lean) in place of the Temperley-Lieb category (HeckeTemperleyLieb/TLRectStrandCategory.lean). The tensor product of two linear categories is MathlibExt/LinearTensorCategory.lean, LinearTensorFibre.lean and LinearTensorUnit.lean, the Noetherian condition is MathlibExt/VacuumSnake.lean, and the balancing twist, the duals and the independence for coefficients in every module are HeckeTemperleyLieb/TLRectBalanced.lean and TLRectFibreIndependent.lean. The Lean structure of a quantum observable universe carries neither measurability nor two-strand chirality; item 3 proves the latter for a^2 different from 1.",
    },
  ],
});
