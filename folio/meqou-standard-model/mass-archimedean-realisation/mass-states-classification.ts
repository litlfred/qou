import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mass-states-classification",
  title: "States on the $K_0$-valued mass, classified by their forcing axiom",
  lean: { ref: "qou:QOU.BraidKnot.MassStates.mass_states_every_item", validation: "validated" },
  uses: [],
  tags: ["mass-tower", "quantum-group", "markov-trace", "hecke-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states all five items: QOU.BraidKnot.MassStates.mass_states_every_item (BraidKnotOctonion/MassStatesEveryItem.lean); before, it named item 1 only. New: every item over commutative rings; the Markov weight respects V_1 x V_1 exactly when [3]_q = 0; on H_2 the characterisation holds for every linear functional; on every H_n the symmetrising trace is a trace (tau_mul_comm) and sends the symmetric idempotent to 1/P (tau_e). The Lean generators are sigma_i = q T_i in IwahoriHecke R (q^2). Axioms propext, Classical.choice, Quot.sound at most. Issue #21304." },
    { kind: "status", date: "2026-12-01", body: "(Superseded 2026-12-28.) Status unchanged. Removed `def:mass-tower-su-q2-valued` from uses: all five items are proved sorry-free from the Clebsch-Gordan recurrence and the H_2 trace (Lean `QOU/MassTheory/MTower/SuqStates.lean`) and use no property of the K_0-valued mass tower; the definition, which rests on `prop:mtower-verma-origin` through `def:mass-tower-colour-fidelity`, is cited for context and the prose link is kept (owner: propagation runs both ways)." },
    { kind: "status", date: "2026-12-01", body: "(Superseded 2026-12-28.) F12l (epic qou-mfx2). Lean `QOU/MassTheory/MTower/SuqStates.lean`, lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound: (1) `multiplicative_state_forced`; (2) `qdim_bridge`, `markovState_eq_qdim`, `markovState_zero`, `markovState_not_multiplicative`; (3) `classical_dim`; (4) `frobenius_h2_iff` (n = 2); (5) `q_one_states_differ`. Item 4 for n ≥ 3: F12h (PR #10587, probe Lean `computations/probes/mtower/f12h_trace_h2.lean`) and F12i (PR #10592, `f12i_molien_onerow.lean`, `molien_onerow_three`; the identity Molien = τ₀ Plancherel checked exactly over ℚ(q) for n ≤ 7, 59 partitions, `f12i_molien_plancherel_probe.py`). The general-n identity is not formalised. Memos: `docs/audits/2026-12-01-mtower-f12h-idempotent-normalisation.md`, `...-f12i-frobenius-is-molien.md`, `...-f12k-k0-states.md`." },
  ],
});
