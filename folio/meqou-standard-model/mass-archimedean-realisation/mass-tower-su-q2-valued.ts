import { definition } from "../../schema/builders";

export default definition({
  label: "def:mass-tower-su-q2-valued",
  title: "The binding cost as an element of $K_0(\\mathrm{Rep}\\,U_q(\\mathfrak{sl}_2))$",
  lean: { ref: "qou:QOU.MTower.SuqStates.massK0", validation: "validated" },
  uses: ["def:mass-tower-colour-fidelity"],
  tags: ["mass-tower", "quantum-group", "grothendieck-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "F12l (epic qou-mfx2). Owner, 2026-12-01: \"can we fornaluize in paper in useful way? ulti-dimensional mass functional th. w/ the suq2 or so\". Research memo `docs/audits/2026-12-01-mtower-f12k-k0-states.md` (PR #10616). Lean `QOU/MassTheory/MTower/SuqStates.lean`: `massK0`, `stateApply`, `markovState`, `slotMapS`, `massK0_eq_slotMapS`, `massK0_vacuum`, `scalar_specialisation`, `towerMassS_eq_markov_slotMapS` (the restatement M = φ_Markov ∘ S on Σ_k [V_k] ⊗ x_k equals `towerMassS`, definitional; no change of value); lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. No new choice: the scalar mass is the existing colour-fidelity form under vacuum form S." },
  ],
});
