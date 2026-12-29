import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pure-gauge-pairing-zero-modes",
  title: "Pure-gauge variations of a pairing are zero modes of the contraction action",
  lean: { ref: "qou:QOU.Variational.pure_gauge_zero_modes",
    validation: "not_checked",
  },
  proofs: ["prf:pure-gauge-pairing-zero-modes"],
  uses: ["lem:quadratic-action-pairings", "def:frobenius-pairing", "def:snake-identity"],
  cites: [],
  tags: ["variational-derivative", "quadratic-action", "gauge", "pairing", "duality"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Variational.pure_gauge_zero_modes. Axioms propext, Classical.choice, Quot.sound at most. Issue #21134." },
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/PairingGaugeFluctuation.lean." },
    { kind: "status", date: "2026-12-25", body: "Part 1 is isInvariantAlong_iff and invariantSubmodule; part 3 is coevaluation_comp_mateGenerator and coevaluation_contractionAction_massless; part 4 is braidedCoevaluation_comp_leftMateGenerator and nondegenerate_braided_massless, all in the same module; lean.ref names part 2. The Lean ExactPairing d.dual d.obj of part 3 is the pairing (ev, eta) of the statement in Mathlib's opposite naming of the two duals." },
  ],
});
