import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-operator-energy-unique",
  title: "Uniqueness of the knot operator energy",
  lean: { ref: "qou:QOU.BraidKnot.knotOperatorEnergy_unique",
    validation: "not_checked",
  },
  uses: ["prop:knot-operator-energy-exists"],
  tags: ["uniqueness", "knot-operator", "shadow-price"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "The Lean declaration `knotOperatorEnergy_unique` proves the statement ring-first: over a commutative ring with $[k]_q!$ a unit, two elements $u, v$ with $[k]_q!\\,u = d_\\lambda - 1 = [k]_q!\\,v$ are equal, so the energy $|u|$ is one value for each absolute value; and for a second absolute value that is a function $f$ of the first, the energies are related by $f$ (equivalent absolute values: $f(y) = y^s$). The older `KnotOperatorEnergy.shadowPrice_unique` stays in the file and is no longer the linked declaration." },
  ],
});
