import { proof } from "../../schema/builders";

export default proof({
  label: "prf:brane-tower-q-laplacian-decay",
  title: "Proof of the brane-tower convergence bound",
  of: "prop:brane-tower-q-laplacian-decay",
  uses: ["prop:brane-tower-q-laplacian-decay", "meqou-foundations:def:q-resolvent"],
  lean: { ref: "qou:QOU.Observations.BraneTowerResolvent.resolventMode_sub_le" },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"The formal check is `QOU.Observations.BraneTowerResolvent.brane_tower_q_laplacian_decay`, which proves items 1 and 2 in the coordinates $c_k$ (as inequalities between sums of squares) and item 3 mode by mode. $\\square$\"" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): QOU.Observations.BraneTowerResolvent: resolventMode_lt_one, resolventMode_sub_le, alternatingTower_hasSum, plusTower_not_summable" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`QOU.Observations.BraneTowerResolvent`)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): A bounded sequence of powers has $\\lambda_1 \\leq 1$ (Lean `QOU.QBeta.lam_le_one_of_pow_bounded`)." },
  ],
});
