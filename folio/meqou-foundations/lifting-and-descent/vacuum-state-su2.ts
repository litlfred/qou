import { example } from "../../schema/builders";

export default example({
  interprets: "prop:vacuum-state",
  label: "ex:vacuum-state-su2",
  lean: { ref: "qou:QOU.BraidKnot.SU2Vacuum.vacuum_state_every_item" },
  title: "Vacuum state for $\\mathrm{SU}(2)$: evaluation at the identity element",
  tags: ["su2", "vacuum-state", "counit", "haar-integral"],
  uses: ["prop:vacuum-state", "ex:recursive-brane-tower-su2", "ex:direct-limit-algebra-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxx. Lean: QOU/Transcendental/BraidKnotOctonion/VacuumStateSU2.lean for the Haar measure; BraidKnotOctonion/SL2VacuumFunctional.lean, SL2HaarIntegral.lean and SU2VacuumOperators.lean; MathlibExt/VacuumFunctional.lean and MatrixCoefficientOperators.lean for the general statements." },
  ],
});
