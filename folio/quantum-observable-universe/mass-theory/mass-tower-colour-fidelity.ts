import { definition } from "../../schema/builders";

export default definition({
  label: "def:mass-tower-colour-fidelity",
  title: "The mass tower in the colour--fidelity chart",
  lean: { ref: "qou:QOU.MTower.ColourFidelity.towerMass", validation: "validated" },
  uses: ["prop:mtower-radial-trace-log", "conj:mtower-verma-origin", "def:mtower-slot-ratio"],
  tags: ["mass-tower", "q-dilogarithm", "colour-tower", "definition"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "Owner, 2026-11-30 (~22:35Z), relayed by the M_tower lead: \"i thought polylog work would update mass tower defintion so not jsut the two terms...\". This block writes the derived definition into the paper. PRODUCTION COMPUTE IS UNCHANGED: production still evaluates conj:mass-endomorphism-tower. Lean `QOU/MassTheory/MTower/ColourFidelity.lean` (namespace `QOU.MTower.ColourFidelity`): `towerMass`, `towerMassSubtracted`, `colourWeight`, `slotF`, `colourWeight_hasSum` (Σ w_k = [2]², ported from F11c `trace_measure_hasSum`), `colourWeight_pos`, `slotF_nonneg`, `slotF_le_self` (ported from F11 `verma_le_self`), `inv_ratio_mem`, `towerMass_summable`, `towerMass_nonneg`, `towerMass_le`. lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. Statuses: f DERIVED conditional on P (prop:mtower-radial-trace-log; conj:mtower-verma-origin). Orientation FORCED by Cauchy–Schwarz, given a positive normalised Markov state; the base-ring property is from F8 (PR #10534, block base-ring-normalisation-constraint, not yet merged) and F10e/F10h (PR #10529, `computations/probes/mtower/f10h_fidelity_chart_probe.out.txt`). Weights w_k a NAMED CHOICE (the only tested candidate meeting finiteness, bar invariance and base-ring membership; F11c, `computations/probes/mtower/f11_consistency_audit.lean`). Vacuum subtraction OPEN (F vs S/D; F10i, PR #10532, `f10i_defect_sign_probe.out.txt`). No number from this form is adopted as a prediction." },
  ],
});
