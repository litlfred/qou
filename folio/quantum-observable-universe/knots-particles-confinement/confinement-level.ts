import { definition } from "../../schema/builders";

export default definition({
  label: "def:confinement-level",
  defines: ["confinement-level"],
  title: "Confinement level via shadow-price filtration",
  lean: { ref: "qou:QOU.BraidsAndKnots.ConfinementLevel",
    validation: "not_checked",
  },
  uses: ["def:hecke-normal-form"],
  cites: [],
  tags: [
    "confinement",
    "filtration",
    "shadow-price",
    "subalgebra",
    "knot-operator",
  ],
});
