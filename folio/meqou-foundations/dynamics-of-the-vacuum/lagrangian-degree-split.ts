import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lagrangian-degree-split",
  title: "Degree split of the Lagrangian and the velocity Legendre transform",
  lean: { ref: "qou:QOU.Core.CategoricalHamiltonianLegendre.categoricalHamiltonianVel_eq" },
  uses: ["def:categorical-lagrangian", "def:categorical-dirac-operator", "def:quantum-planck-constant"],
  tags: ["lagrangian", "legendre-transform", "degree-split", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Lean, already on main: QOU.Core.CategoricalHamiltonianLegendre.lagrangian_reeb_degree_decomposition (the split) and categoricalHamiltonianVel_eq (H_vel = L2 − L0), over any commutative ring, no commutativity between ∇ and the contraction. This block states the operator level of def:categorical-hamiltonian before τ; the clock polynomial and canonical Hamiltonian stay with that definition (they use an action trace and a field). Vol I plan item 'degree split and operator Legendre transform as ring identities'." },
  ],
});
