import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-operator-energy-exists",
  title: "Existence of the knot operator energy",
  lean: { ref: "qou:QOU.BraidKnot.KnotOperatorEnergy.energy_exists",
    validation: "not_checked",
  },
  uses: ["def:knot-operator-energy"],
  tags: ["existence", "knot-operator", "shadow-price", "lp-dual"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration KnotOperatorEnergy.exists proves that the energy structure is inhabited for any value function on partitions; the shadow-price formula $u_\\lambda = w_\\lambda/d_\\lambda - 1/[k]_q!$, the generic locus and the absolute-value image are not formalised." },
    { kind: "note", date: "2026-12-11", body: "Superseding the 2026-11-29 caveat: the Lean ref is now `KnotOperatorEnergy.energy_exists`, which formalises the closed form over any commutative ring with $q$ a unit: on the generic locus (`[k]_q!` a unit) every hook $q$-integer divides `[k]_q!` and is a unit, so $d_\\lambda = [k]_q!/c_\\lambda$ is a unit, $u_\\lambda = (d_\\lambda - 1)/[k]_q!$, and $E = |u_\\lambda|$ lies in the absolute-value image. Lean uses the geometric $q$-integers $[n]_Q$ (Poincaré normalisation), which differ from the balanced ones by a unit power of $q$; the old `KnotOperatorEnergy.exists` (inhabitation of the dual-value record) is kept." },
  ],
});
