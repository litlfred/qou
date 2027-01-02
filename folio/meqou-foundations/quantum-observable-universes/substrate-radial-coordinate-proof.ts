import { proof } from "../../schema/builders";

export default proof({
  label: "prf:aether-radial-coordinate",
  renamedFrom: ["prf:substrate-radial-coordinate"],
  title: "Proof of Aether deformation parameter as the radial coordinate",
  uses: ["prop:aether-radial-coordinate"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The Lean theorem `QOU.AetherRadial.aether_radial_coordinate` checks the three parts in this order, over any normed field for the coordinate and over the reals for $q$: `affineCoord_eq_zero_iff` is the first geometric fact; `norm_affineCoord_tendsto_atTop` and `affineCoord_tendsto_zero` are the bounds $|Z| \\geq c/|\\iota_\\xi\\alpha|$ and $|Z| \\leq |\\alpha_H|/c$ turned into limits, and `aether_radial_limits` applies them to the two ends $q \\to \\infty$ and $q \\to 1$ ($q \\neq 1$); `rotation_stops_at_classical_boundary` takes the rotation law as a hypothesis, with $J$ a continuous real-linear map, and derives that the generator tends to zero because $\\hbar_q \\to 0$.»" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"This is what the [chart-swap conjecture](#conj:reeb-u1-chart-swap) predicts, and it\" (forward link; conj:reeb-u1-chart-swap now links back.)" },
  ],
});
