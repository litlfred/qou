import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reeb-clifford-weitzenbock",
  title: "The Lichnerowicz identity holds when the Reeb term carries a Clifford factor",
  lean: {
    ref: "qou:QOU.Lichnerowicz.BergerSphere.reeb_clifford_weitzenbock",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:def:categorical-dirac-operator", "meqou-foundations:def:categorical-q-ext-deriv"],
  cites: ["lichnerowicz1963", "lawson-michelsohn1989"],
  tags: ["lichnerowicz", "weitzenbock", "categorical-dirac", "spinor-curvature", "q-deformation"],
});
