import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strange-and-fine-identities-root-of-unity",
  title: "Two finite identities for squared q-Pochhammer sums at a root of unity",
  lean: { ref: "qou:QOU.Knot.StrangeFine.fine_root_of_unity",
    validation: "not_checked",
  },
  cites: ["bryson-ono-pitman-rhoades2012", "zagier2001strange"],
  proofs: ["prf:strange-and-fine-identities-root-of-unity"],
  tags: ["strange-function", "root-of-unity", "q-pochhammer", "newton-interpolation", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.BraidsAndKnots Lean module with no block (bean qou-bun3, epic qou-qm2d). Module: lean/QOU/BraidsAndKnots/StrangeFineRootOfUnity.lean (namespace QOU.Knot.StrangeFine), no sorry and no axiom; it imports Mathlib only. Item 2 is the lean.ref `fine_root_of_unity`; item 1 is `bopr_root_of_unity`. Both go through `value_at_one`, `Dfun_shift`, `nodal_zero_of_le` and `telescope_value`; item 2 also uses `newton_inv`. The module docstring calls item 2 new; no novelty is claimed here, and no literature check of that claim has been done." },
    { kind: "note", date: "2026-12-26", body: "Item 2 is the finite sum that enters the 5₂ horn-law reduction (QOU/Transcendental/MassTheory/FiveTwoHorn), where the growth of the square-strange sum is the named conjecture SquareStrangePolyGrowth (bean qou-sq52); this block does not address that conjecture." },
  ],
});
