import { definition } from "../../schema/builders";

export default definition({
  label: "def:knot-operator-energy",
  defines: ["knot-operator-energy"],
  title: "Knot operator energy (LP-dual shadow price)",
  lean: { ref: "qou:QOU.BraidKnot.KnotOperatorEnergy",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:def:categorical-hamiltonian", "meqou-standard-model:def:stable-atom"],
  cites: [],
  tags: [
    "knot-operator",
    "shadow-price",
    "lp-dual",
    "energy-functional",
  ],
});
