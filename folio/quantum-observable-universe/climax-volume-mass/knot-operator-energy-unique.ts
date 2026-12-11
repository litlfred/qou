import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-operator-energy-unique",
  title: "Uniqueness of the knot operator energy",
  lean: { ref: "qou:QOU.BraidKnot.KnotOperatorEnergy.energy_unique",
    validation: "not_checked",
  },
  uses: ["prop:knot-operator-energy-exists"],
  tags: ["uniqueness", "knot-operator", "shadow-price"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration KnotOperatorEnergy.shadowPrice_unique proves that two KnotOperatorEnergy structures with the same partition, $q$ and dual-value function have the same shadow price; the energy $|u_\\lambda(q)|$ and its invariance under equivalent absolute values are not formalised." },
    { kind: "note", date: "2026-12-11", body: "Superseding the 2026-11-29 caveat: the Lean ref is now `KnotOperatorEnergy.energy_unique`, which works with the closed form $u_\\lambda = w_\\lambda/d_\\lambda - 1/[k]_q!$ over any commutative ring with $q$ a unit: on the generic locus $u_\\lambda$ is the unique solution of $u\\,[k]_q! = d_\\lambda - 1$, so $E = |u_\\lambda|_v$ is determined by $\\lambda$, $q$ and $|\\cdot|_v$, and $|\\cdot|_{v'} = |\\cdot|_v^{s}$ gives $E_{v'} = E_v^{s}$. The old `shadowPrice_unique` is kept." },
  ],
});
