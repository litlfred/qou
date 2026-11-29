import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-operator-energy-exists",
  title: "Existence of the knot operator energy",
  lean: { ref: "qou:QOU.BraidsAndKnots.BraidKnot.KnotOperatorEnergy.exists",
    validation: "not_checked",
  },
  uses: ["def:knot-operator-energy"],
  tags: ["existence", "knot-operator", "shadow-price", "lp-dual"],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration KnotOperatorEnergy.exists proves that the energy structure is inhabited for any value function on partitions; the shadow-price formula $u_\\lambda = w_\\lambda/d_\\lambda - 1/[k]_q!$, the generic locus and the absolute-value image are not formalised.",
    },
    { kind: "note", date: "2026-11-24", body: "Relocated from the block prose by the reading-order drain (qou-d4kh): by [mass-coefficient-shadow-price](#prop:mass-coefficient-shadow-price)" },
  ],
});
